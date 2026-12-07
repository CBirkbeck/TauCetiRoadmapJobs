# Review of ClassicalGroups (pull request #4172 at 1218a13)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `f141f54`. Checked: the restated *Needs* lines of §2.1 and §2.3, the rewritten Dependencies of Layer 2 and the sentence of the construction routes against SchurWeyl §8.1 (on main and at this head) and the pinned Tau Ceti declarations they now name; the section order they produce; the README at the merge base as the record; the dependency check and the elaboration of `Suggested.lean`. The new order ClassicalGroups §2.2 → SchurWeyl §8.1 → ClassicalGroups §2.3 is acyclic, every edge resolves, and the commutant statement of §2.1 is available natively at the pin, so there is no finding. Three small corrections: the supplier contracts do not yet record the new edges, the description does not say how the §2.1 edge was cut, and one untouched-text remark carried over from the previous review. No format notes. One licence question is left for the human reviewers.

## C01 — The supplier contracts still route the commutant statements through SchurWeyl Layer 8 and do not name §8.1, which §2.3 now consumes.

The changed *Needs* lines (§2.1, line 265; §2.3, line 284) and the new Dependencies (lines 300–302) take the commutation and the two centralizer equalities from Tau Ceti and the decomposition from SchurWeyl §8.1. The contracts were not brought along. Under *From TauCetiRoadmap.SchurWeyl* (line 1929) the text still reads "Layer 8 for the two action images and double-centralizer theorem" and does not mention §8.1's simultaneous decomposition. Under *From Tau Ceti* (lines 1823–1825) it says the symmetric-group and double-centralizer suppliers "are owned by SchurWeyl", so §2.1's new native inputs are named nowhere in this README. A reader of the contracts cannot find the SchurWeyl target §2.3 waits on, and cannot find the declarations behind "the native centralizer equalities". At the pin these are `TauCeti.commute_permTensorAction_tensorPowerRep` (`TauCeti/RepresentationTheory/ClassicalGroups/TensorPower.lean`), `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom` and `TauCeti.centralizer_range_permTensorAction_eq_range_tensorPowerRep_asAlgebraHom` (`TauCeti/RepresentationTheory/Symmetric/TensorAction/GeneralLinear.lean`).

The repair would change two sentences. In *From TauCetiRoadmap.SchurWeyl*, replace "Layer 8 for the two action images and double-centralizer theorem" with "§8.1's simultaneous decomposition for §2.3". In *From Tau Ceti*, add that §2.1 consumes the three declarations above directly.

## C02 — The description does not say that §2.1 now takes its commutant statement from Tau Ceti instead of SchurWeyl Layer 8.

The description's line "`ClassicalGroups`, `SchurWeyl`: the order is ClassicalGroups §2.2 → SchurWeyl §8.1 → ClassicalGroups §2.3" is accurate, but it does not say how the edge from §2.1 was cut. That edge was the one closing the cycle at the merge base: §2.1 needed SchurWeyl Layer 8, which needed ClassicalGroups Layer 2. Text that would be right: "`ClassicalGroups`, `SchurWeyl`: ClassicalGroups §2.1 takes the mutual-commutant statement from the Tau Ceti centralizer equalities instead of SchurWeyl Layer 8, and §2.3 cites SchurWeyl §8.1, so the order is ClassicalGroups §2.2 → SchurWeyl §8.1 → ClassicalGroups §2.3."

## C03 — Untouched text: README §4.2 and the *From Tau Ceti* contract name three character theorems that the pinned Tau Ceti does not have.

The *Needs* line of §4.2 (line 817) and the *From Tau Ceti* contract (lines 1849–1853) name `TauCeti.char_weylFDRepOfShape_diagramOf_diagonal_eq_sum_spechtChar`, `TauCeti.char_weylFDRepOfShape_diagonal_of_colLen_le_one` and `TauCeti.char_weylFDRepOfShape_diagonal_of_rowLen_le_one`. None of the three occurs in the pinned Tau Ceti. The pin has `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar` (`TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/SchurWeyl.lean`), which looks like the first under a new name, and `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal` and `TauCeti.char_weylFDRepOfShape_diagonal_eq_eval_diagramSchurPoly` (`.../WeylModule/Character.lean`). No one-row or one-column special case exists under any name. This pull request does not touch the text. A separate pull request could name the pinned declarations, or describe the one-row and one-column identities in prose if they are meant as targets.

## Previous findings

The previous review of this folder had no finding. Its C02 (the three stale Tau Ceti names) concerns text this head leaves unchanged; it is not repaired and stands as C03 above. Its C01 was about another pull request's description and does not apply here.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §2.1 commutants (changed *Needs*) | `(n,d) = (2,2), (1,2), (2,3)` | dim of the `ℂ[S_d]` image vs dim of `End_GL`: `2 = 1²+1²`; `1 = 1`; `5 = 1²+2²` (sign shape killed) | holds | none |
| §2.1, other direction | same | dim of the `ℂ[GLₙ]` image vs dim of `End_{S_d}`: `10 = 3²+1²`; `1 = 1²`; `20 = C(6,3) = 4²+2²` | holds | none |
| §2.1 native inputs over `ℂ` | scratch probe, all `n, d` | both centralizer equalities and the commutation elaborate; `NeZero (d ! : ℂ)` has to be supplied by hand (by `Nat.factorial_ne_zero`) | instantiates | none |
| §2.3 via SchurWeyl §8.1 | `(2,2)`, `(1,2)`, `(2,3)`, `(0,0)` | `4 = 3·1+1·1`; `1 = 1·1+0·1`; `8 = 4·1+2·2+0·1`; `1 = 1·1` | holds | none |
| §2.3 vs §8.1 indexing | `λ ⊢ d`, `ℓ(λ) > n` | §8.1 sums over `ℓ(μ) ≤ dim`; §2.3 over all `λ`; extra summands `0` by `weylModuleOfShape_eq_bot_iff`; letters `n, d` swapped, same statement | agree | none |
| §2.2 extremes and Check | `V = ℂ²`, `d = 2`; `V = ℂ` | `S^(2) = Sym²`, dim 3; `S^(1,1) = ⋀²`, dim 1; `b_t(e₁⊗e₂) = e₁⊗e₂ − e₂⊗e₁`, swap gives `−1`; `⋀²ℂ = 0` | holds | none |
| Section order (changed Dependencies, routes) | merge base vs head | base: CG §2.1 → SW Layer 8 → CG Layer 2 ∋ §2.1 (cycle); head: §2.1 → Tau Ceti; §2.2 → SW Layer 2; SW §8.1 → CG §2.2; CG §2.3 → SW §8.1 | acyclic | none |
| C01 contracts | lines 1823–1825, 1929 | name SchurWeyl Layer 8 and no Tau Ceti centralizer declaration; §§2.1/2.3 now use Tau Ceti and SW §8.1 | out of step | C01 |
| C03 names | pinned Tau Ceti | three names: 0 occurrences; pin: `…ofPartition_diagonal_eq_sum_spechtChar`, `…ofPartition_diagonal`, `…diagonal_eq_eval_diagramSchurPoly` | stale | C03 |

- Source locators: the changed passages carry none, and the README flags none as unverified. Of the 15 sample targets, 2.1–2.3 fall in changed or affected text and carry no locator; their mathematics is checked in the table. The other 12 lie in untouched, unaffected text.
- Library declarations opened at the pins (Tau Ceti `2fd255d`): `TauCeti.permTensorAction` and `TauCeti.permTensorActionAlgHom` (`Symmetric/TensorAction/Basic.lean:142,161`); `TauCeti.commute_permTensorAction_tensorPowerRep` (`ClassicalGroups/TensorPower.lean:72`); the two centralizer equalities (`Symmetric/TensorAction/GeneralLinear.lean:113,125`, over an infinite field with `d !` nonzero); `TauCeti.finrank_spechtModuleℂ` (`Symmetric/Specht/Complex.lean:116`). `schurWeylDecomposition` is not at the pin; it is the SchurWeyl §8.1 target.
- Cross-roadmap citations resolved: SchurWeyl §8.1 on main (line 815) and at this head, and SchurWeyl Layer 2. At this head, SchurWeyl's Layer 8 intro, §8.1, §8.3 and Dependencies cite ClassicalGroups §2.2. The main roadmaps citing ClassicalGroups Layer 2 or §2.x (SchurWeyl, ClassicalGroupsPartII, AutomorphicBundles, AutomorphicLFunctionsAndLocalFactorsPartII, TensorInductionAndFiniteGroupInputs, TensorProductCombinatorics) cite ids that remain.
- Record: the merge base has 10 layers; none is removed or retitled, and no heading is removed or added. `Suggested.lean` is unchanged, and main's README equals the merge base's.
- Automatic checks: all passed. Dependency check output: `depcheck: 50 roadmaps, 251 edges, 0 problem(s)`. ClassicalGroups and SchurWeyl still cite each other at roadmap level, as on main, but no section-level cycle remains.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 11 `declaration uses sorry` warnings and nothing else. No declaration changed, so the one-tactic probe and the binder comparison had nothing new to test.
- Changes outside the folder: none beyond the folders and family indexes the brief names as this pull request's own. The `RepresentationTheory/` index files are unchanged.

Overlap check: read SchurWeyl (main and this head; #3027's head for its Layer 8), TensorProductCombinatorics and LieHighestWeight; nothing shared. SchurWeyl owns the double-centralizer theorem and the §8.1 decomposition, and ClassicalGroups owns the Schur image (§2.2) and its GL-only corollary (§2.3); the change moves no ownership. #3027 also changes ClassicalGroups, but only §§6.6a–6.6b; it conflicts with this pull request in SchurWeyl's README (Layer 8 citations), not in this folder.

Source independence: changed passages only. 4 passages compared (§2.1 *Needs*, §2.3 *Needs*, the Layer 2 Dependencies, the construction-routes sentence); they are dependency sentences naming roadmap sections and library declarations, with no source wording, so 0 sources were compared; largest share of the README's source citations in the layers: molev2002, 25 of 43; no layer added, removed or reordered, so contents not compared: independent.

Research link: Layers 2–5 are the Weyl construction, highest-weight classification and Schur-character theory of the classical groups (Weyl 1939; Fulton–Harris 1991). Layers 6 and 6B are the branching rules and Gelfand–Tsetlin bases of Molev's survey (2002) that automorphic and representation-theoretic consumers use. This rests on the README's References and molev2002.

## Not verifiable

- Fulton–Harris (1991) and Goodman–Wallach (2009): not in the sources cache. The changed passages cite neither, and the Schur–Weyl facts used were checked by computation and at the pinned Tau Ceti.

Automatic checks set aside as false positives: the citation resolver lists ten Layer 6A names (`DiagonalOvergroups.determinantEqual` and nine more) as found nowhere, but this roadmap's own `Suggested.lean` declares every one; the resolver does not read that file.

## Source issues

- none

## For the human reviewers

- README line 1965 (untouched) calls a copy of Macdonald's *Symmetric Functions and Hall Polynomials* "a legal institutional copy" and links to it on a Berkeley course page (`math.berkeley.edu/~corteel/MATH249/`). That is a third party's course page, not the author's or the publisher's.
