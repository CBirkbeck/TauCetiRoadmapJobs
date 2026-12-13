# Review of SporadicOrders (pull request #5319 at 6addf30)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `35182ab` (0 lines), so this round reads the pull request's title and description against the head. Every sentence of the description about SporadicOrders holds at this head, and its counts of files, new units and closed declarations agree with the change against `main`. There are no findings and no small corrections; the three format notes of the previous review are carried, none blocking. One fact is left for the human reviewers.

## N01 — §1.3 still does not list all of its inputs

Carried over, on untouched text. The *Needs:* line of §1.3 (lines 390–395) omits four Mathlib lemmas its route uses: `orderOf_dvd_natCard`, `orderOf_pow_orderOf_div`, `MulAction.stabilizer_smul_eq_stabilizer_map_conj` and `Subgroup.orderOf_coe`. The Layer 1 Dependencies and "From Tau Ceti" name neither `TauCeti.Sporadic.M24_def` nor `TauCeti.Sporadic.M24.isPretransitive`.

## N02 — The opening sentence of the module docstring still lists the twenty theorems the file no longer states

Carried over. In `Suggested.lean` (lines 6–11) the sentence "This file states the roadmap's headline theorems …: for each of the ten names …, the order of its permutation model (Layer 1) and a surjection onto that model" is followed, two sentences later, by "so they are not restated here". The docstring as a whole is right; the first sentence would read better as a list of the roadmap's headline theorems, followed by which of them the file states.

## N03 — Nine of the ten models in `Suggested.lean` serve no statement of the file

Carried over. Only `M24` occurs in a theorem; the other nine are kept, as the docstring says, as the carriers §1.1 names, and each is a second copy of the Tau Ceti carrier of the same name. Nothing need change. If a shorter file is wanted, the two theorems of §1.3 could be stated on `TauCeti.Sporadic.M24` directly, with §1.1 naming Tau Ceti's carriers.

## Previous findings

The previous review, of `35182ab`, had no findings and no small corrections; its format notes are accounted for here.

- N01 — not repaired: the *Needs:* line of §1.3 is unchanged; N01 above.
- N02 — not repaired: the docstring's opening sentence is unchanged; N02 above.
- N03 — not repaired (nothing was required): the ten models stand; N03 above.

## Verified sound

Head `6addf30`, merge base `66d1f26`. Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`. The diff changes no statement; the row below is for the statement the description's sentences on SporadicOrders cite.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.3, `card_stabilizer_M24`: the stabilizer of a letter in `M24` has order 10200960 | index 24 in `TauCeti.Sporadic.card_M24`; the factorisation of the docstring | 244823040 / 24 = 10200960, remainder 0; 2⁷·3²·5·7·11·23 = 10200960 | agree |
| §1.3, `card_fixedBy_stabilizer_M24`: the twelve pairs (order, fixed letters) | `24 / (n · ∏_{p ∣ n} (1 + 1/p))` for the twelve orders | 24, 8, 6, 4, 4, 2, 3, 2, 2, 1, 1, 1 for n = 1, 2, 3, 4, 5, 6, 7, 8, 11, 14, 15, 23; the file's pairs | agree |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `35182ab`.

- The folder since `35182ab`: 0 lines changed (`git diff --stat` empty for the folder); the branch gained a merge of `main` and one commit in another of the pull request's own folders.
- Against `main`: 14 files, all in the pull request's ten folders (ten README files and four `Suggested.lean` files); nothing changed outside them. No layer or heading of this roadmap removed; §1.3 the one heading added.
- Description against the head: "Ten README files" (10 found); the four `Suggested.lean` files named (SporadicOrders, BelyiMaps, K3SurfacesAndSymplecticBoundedness, QWittVectors: 4 found); the six new units present as headings (DerivedModuleAlgebra §1.10 between §1.9 and §1.11, DeformationAndDerivedPatchingAlgebraPartII §K0.8, DGAInfinity §8.5, QWittVectors §1.10, SporadicOrders §1.3, AbelianVarietiesOverFiniteFields §8.8); 9 closed + 3 with token + 1 open = 13, and 9 + 6 = 15 as the title says.
- Description on SporadicOrders: *In Tau Ceti:* lines at README lines 238, 250, 485; `MonoidHom.range_eq_map` and `MonoidHom.map_closure` in the route and *Needs:* of §2.2 and the Layer 2 Dependencies; §1.3 in the consumers and in Scope and ownership; `Suggested.lean` has ten `def`s and the two theorems of §1.3; FiniteTwoTransitiveGroups cites "SporadicOrders Layers 0 and 1" (its lines 1173, 1205, 1249, 1268, 1311); the K3SurfacesAndSymplecticBoundedness contract names the three Tau Ceti declarations and consumes §1.3 in its §§6.10–6.11.
- Library declarations opened at the pin: `TauCeti.Sporadic.M24`, `M24_def`, `M24.isPretransitive` (`TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean`), `card_M24` (`Order.lean` there).
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, two `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Automatic checks: all pass on this head.
- Seeded sample: all eight targets lie in untouched text, read by the earlier reviews; no passage changed, so none was re-read against a source. Overlaps: #5417 also changes this folder and merges cleanly; no id dropped or cited from an open revision.

Changed sections citing another roadmap: none (no section changed), so the citation table has no row.

Overlap check: read CFSGBasicProperties, FiniteTwoTransitiveGroups, CFSGStatement; nothing shared.

Source independence: changed passages only; 0 passages changed, so none compared; largest share [atlas]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–2 check that the sporadic presentations used for the classification of finite simple groups do not collapse (CFSGBasicProperties). §1.3 is the permutation character of M₂₃ on 24 letters that Mukai (1988) uses to bound symplectic automorphism groups of K3 surfaces. Basis: the README's overview and consumers, and the consumer's README.

## Not verifiable

- Mukai, Invent. Math. 94 (1988), (0.2), the consumer's source for the table of §1.3: not read; §1.3 cites no source and its table was verified by computation in an earlier review.
- Seress §4.1 and Dixon–Mortimer Theorem 1.4A (untouched passages): paywalled, not read.
- The description is quoted up to a cut inside its generated merge-order block; what follows the cut was not read.
- The description's sentence that two readers enumerated the 10,200,960 elements of the stabilizer reports work outside the repository; the table itself agrees with the computed values above.

## Source issues

- none

## For the human reviewers

- The generated `TauCetiRoadmap/SporadicOrders/STATUS.md` records Layers 0–2 as done, with all twenty end theorems in `TauCeti.Sporadic`. §1.3 is the roadmap's only open target, and its two `sorry` statements are the only theorems of `Suggested.lean`.
