# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 5a7b2ed)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the source line of 8.1) is repaired, and its four small corrections are applied without introducing a new problem; no statement of `Suggested.lean` changed, and the file elaborates with `sorry` as the only warning. There is one small correction (the identity quoted in the introduction of Layer 7 needs `a ≠ 0`) and no format note. The scope and licence questions for the human reviewers stand.

## C01 — The identity quoted in the introduction of Layer 7 is 2.1 only for `a ≠ 0`

The introduction of Layer 7 (README line 125) says "Layer 7 is the arithmetic consequence of 2.1, `tauStep t N = |a| / maxCurrent t a N`". Section 2.1 states `a / maxCurrent t a N = tauStep t N` for `0 < a` only, and the displayed identity fails at `a = 0`: with `t = 1`, `N = 4` the left side is `1 / φ = 0.618034` and the right side is `0 / 0` (`0` in Lean). It holds for every `a ≠ 0`, positive or negative, since `maxCurrent t a N = maxCurrent t |a| N` (checked at `a = −3`, `N = 5`: both sides `0.577350`). The statements 7.1 and 7.2 are unaffected, because `0 < v ≤ maxCurrent t a N` forces `a ≠ 0`. A wording that is right: "of 2.1 applied to `|a|`: for `a ≠ 0`, `tauStep t N = |a| / maxCurrent t a N`".

## Previous findings

- R01 — repaired: the source line of 8.1 now reads "for the adjacency matrix of a Cartesian product and for its eigenvectors: products of one eigenvector from each factor, the eigenvalues adding"; the locator §1.4.6, p. 10 is kept.
- C01 — repaired: 9.1 reads "Prove `cubeSublattice N * cubeSublattice N = 1` (sanity check of the definitions)", and the docstring carries the same mark; the statement still closes by one `simp`.
- C02 — repaired: "The model is closed by `TightBindingAlphaModel`, which consumes this roadmap and `HorizonThermodynamicsAndUnruh`"; both citations are in `TightBindingAlphaModel`'s README at its open head (its Summary and the *Needs:* lines of 1.1 and 1.2).
- C03 — repaired: the source line of 7.2 is "the computation of 2.1 (a check, no external source). For the many-body bound see Lieb–Robinson (1972)"; the unidentified repository is gone from the folder.
- C04 — repaired: Layer 7 is titled "Travel time on the lattice: the step bound" in the README, the summary and the Lean section comment, and its introduction calls it the arithmetic consequence of 2.1 and names physlib's speed limit. The repair introduced the slip of C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.1 `natCast_mul_tauStep_le` (statement unchanged; its introduction rewritten) | `(t,a,N,n,v/max)`: `(1,1,4,3,1)`, `(1,−2,4,3,½)`, `(0.3,7,10,5,¼)`, `(1,1,4,0,½)` | lhs/rhs: `1.854102/1.854102`; `1.854102/3.708204`; `8.685143/34.740571`; `0/0` | true | none |
| 7.2 `natCast_mul_tauStep_eq_iff` (unchanged; source line shortened) | `(−2,−½,2,1)`, `v = max = 1`; `(1,−2,4,3)`, `v = max/2`; `n = 0`, `v = max/2` | equal `0.5 = 0.5`; unequal `1.854102 ≠ 3.708204`; at `n = 0` both `0` with `v ≠ max`, so `1 ≤ n` is needed | true | none |
| Introduction of Layer 7: `tauStep t N = |a| / maxCurrent t a N` | `(t,a,N)`: `(1,1,4)`, `(1,−3,5)`, `(1,1,0)`, `(0,1,4)`, `(1,0,4)` | `0.618034 = 0.618034`; `0.577350 = 0.577350`; `−0.5 = −0.5`; `0 = 0` (Lean junk); `0.618034 ≠ 0` | false at `a = 0` only | C01 |
| 9.1 `cubeSublattice_mul_self` (docstring changed) | one-tactic probe on a copy | `simp [cubeSublattice, ← mul_pow]` closes it, no error | true; now marked a sanity check | none |
| 8.1 `openCubeAdj_mulVec_cubeSinVec` (source line changed) | source line against Brouwer–Haemers §1.4.6 | new line shares no run of the source's sentence beyond "Cartesian product(s)" and "eigenvector(s)"; statement untouched | independent wording | none |

The rows for the untouched statements stand as in the previous review, of `6ce4a58`.

- Source locators checked against the text: 1 new, physlib `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`, read at the repository: `TightBindingChain.abs_expectation_current_le` is there and bounds the absolute value of the current's expectation in a state by `maxCurrent`, under `t ≠ 0`; `maxCurrent` there is `2 * |a * t| * cos (π / (N + 1))`, as in the Conventions. Brouwer–Haemers §1.4.6 stands as read in the previous review.
- Seeded sample in the changed passages: 7.1, 7.2 (no external source; recomputed above), 8.1's neighbour 8.2 and 9.2 untouched.
- Cross-roadmap citations resolved: 2 at open heads (`TightBindingAlphaModel` consumes this roadmap and `HorizonThermodynamicsAndUnruh`; `HorizonThermodynamicsAndUnruh` names `TightBindingAlphaModel` as its consumer and does not cite this roadmap).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`: 43 `sorry` warnings and no other message; no `set_option`. The diff changes one section comment and one docstring and no signature, so the elaborated types are those compared in the previous review.
- Pull request text against the head: the bullet for Layer 7 says "Travel time", "the arithmetic consequence of 2.1" and names physlib's `Current/SpeedLimit.lean`; "Closing the model" agrees with the README; no sentence found that the head contradicts and no change left unstated.

Overlap check: read TightBindingAlphaModel, HorizonThermodynamicsAndUnruh, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; `CM` of TightBindingAlphaModel 1.1 is `massConstantSq` of 5.2, owned here; the horizon and bit objects are owned by the two other roadmaps and not restated; the diff adds no object; nothing else shared.

Source independence: changed passages only; 3 passages compared with 2 sources (the source line of 8.1 with Brouwer–Haemers §1.4.6; the introduction of Layer 7 and the source line of 7.2 with physlib's `Current/SpeedLimit.lean`), none shared; largest share physlib, 13 of 20 source locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared in the previous review: independent.

Research link: Layer 6 is the staggered-mass term of Kogut–Susskind 1975 (README; text not read). Layers 1.2 and 8 are the path and Cartesian-product spectra of Brouwer–Haemers 2012, §1.4.4 and §1.4.6, and Layer 9 its §1.3.6 (read). For `C_N(d)`, Layer 5 and Layer 7 no refereed source was found; the only prior statement read is the 2026 physlib formalisation.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975): paywalled, not in the sources cache; that it contains the staggered mass term it is cited for was not checked.
- Lieb–Robinson, Commun. Math. Phys. 28 (1972): not opened; it is cited as further reading for a bound the roadmap does not state.
- Ownership against open pull requests: the overlap lists, `TightBindingAlphaModel` and `HorizonThermodynamicsAndUnruh` were read; the other open roadmaps were not read in full.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the source line of 5.4 was read as a declaration this roadmap claims; it is a declaration of physlib, cited as the source.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 3 and 5 (`C_N(d)`, the "mass constant", the "unified lattice gap") cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/` in physlib (2026).
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), calls its framework new definitions with no external source. Layers 4, 6, 7, 8 and 9 are cited by no roadmap, this one included.
- **Scope.** The Conventions (README line 11) attach a physical reading, "for a Yukawa coupling `y` … `m = y * v`", that no statement uses.
- **Licence.** `maxCurrent` and `mandelstamTammRatio` carry the names of physlib's `Current/SpeedLimit.lean` and `Current/MandelstamTamm.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; the file headers read state Apache 2.0.
- **Duplication ahead of the pin.** Tau Ceti's main branch has `TauCeti.pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec` and `largestEigenvalue_pathGraph_four` (README 1.2 up to `-t`, and 1.3); the pinned Tau Ceti does not.
- **Not tested.** Kogut–Susskind 1975 could not be read; the wording of Layer 6 was not compared with it.
