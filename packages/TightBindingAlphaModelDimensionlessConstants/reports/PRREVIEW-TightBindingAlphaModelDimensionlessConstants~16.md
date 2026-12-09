# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 6ce4a58)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the source line of 8.1 reproduces the sentence of Brouwer–Haemers §1.4.6 that it cites, with one word exchanged and nine left out; one rewritten line repairs it. The mathematics of the three new layers is sound: the step bound of Layer 7, the product eigenvectors of the open cube and the bound `|m| ≤ |E|` for the staggered cube were recomputed on instances, and the file elaborates. There are four small corrections and no format note; the scope and licence questions for the human reviewers stand, with one added.

## R01 (P2) — The source line of 8.1 is the cited sentence of Brouwer–Haemers §1.4.6 with one word exchanged

A roadmap is published under the project's licence, so its sentences have to be its own; this one is the source's. The line under 8.1 (README line 145) reads "if `u` and `v` are eigenvectors of `Γ` and `Δ` with eigenvalues `θ` and `η`, then `w(x, y) = u_x v_y` is an eigenvector of `Γ □ Δ` with eigenvalue `θ + η`". Set beside §1.4.6 (p. 10; f003eb44 lines 772–774), it is that sentence in the same order and with the same letters `u`, `v`, `θ`, `η`, `w`: "of" stands for the source's "for", and "ordinary or Laplace" (twice), "respectively" and "the vector … defined by" are left out. The longest run of consecutive shared words is 8 ("is an eigenvector of `Γ □ Δ` with"), and every word of the README's sentence but one is the source's, in the source's order. The mathematics does not force this wording: 8.1 itself already states the fact differently, as the displayed equation and the identity `A_{Γ □ Δ} = A_Γ ⊗ I + I ⊗ A_Δ`.

The smallest change is to keep the locator and drop the paraphrase, for instance: "*Source:* Brouwer–Haemers (2012), §1.4.6 (*Cartesian products*, p. 10), for the adjacency matrix of a Cartesian product and for its eigenvectors: products of one eigenvector from each factor, the eigenvalues adding."

## C01 — `cubeSublattice_mul_self` holds by unfolding the definition

The first statement of 9.1, `cubeSublattice N * cubeSublattice N = 1`, closes with the single tactic `simp [cubeSublattice, ← mul_pow]` (tried on a copy of the file: no error), so as a target it asks an implementer for nothing. The other statements of this kind in the file are marked "(sanity check of the definitions)" in their docstrings, as 8.2 is; mark this one the same way, in the README line of 9.1 and in the docstring. The second statement of 9.1, the anticommutation, does not close this way and is a real target.

## C02 — "Closing the model" calls `HorizonThermodynamicsAndUnruh` a consumer of this roadmap, which it is not

The section opens (line 168) "The model is closed by roadmaps that consume this one". At its open head `HorizonThermodynamicsAndUnruh` cites this roadmap nowhere: its README names `TightBindingAlphaModel` as its own downstream consumer, and it is `TightBindingAlphaModel` that consumes both. A reader would look in vain for the dependency. A sentence that is right: "The model is closed by `TightBindingAlphaModel`, which consumes this roadmap and `HorizonThermodynamicsAndUnruh`; their objects are owned there and are not restated here."

## C03 — The source line of 7.2 points to a repository that the README does not identify

Line 134 says the operator version "is in the author's Proper-Time-General-Relativity repository (`elapsed_le_travelTime`)". The README names no author, the References do not list the repository, and no owner, address or file is given, so the pointer cannot be followed. Either give the repository's full name and the file in the References, as is done for physlib, or drop the clause; 7.1 and 7.2 do not depend on it.

## C04 — The prose of Layer 7 promises more than 7.1 and 7.2 state

The title speaks of "proper time", and the introduction (line 125) of "the causal structure" and "a single-particle speed limit of Lieb–Robinson type on lattice observables". The two statements contain no time evolution, no observable and no worldline: for `0 < v ≤ maxCurrent t a N` they are `tauStep t N = |a| / maxCurrent t a N` (2.1 with `|a|` for `a`) together with `|a| / maxCurrent ≤ |a| / v`, multiplied by `n`; the factor `n` enters only as a common factor, and 7.2 says that the two quotients agree exactly when the two speeds do. "Proper time" is defined nowhere in the roadmap. Would the author either say "travel time" and state plainly that Layer 7 is the arithmetic consequence of 2.1, or name where the bound `|⟨J⟩| ≤ maxCurrent` that makes `maxCurrent` a speed limit is proved (physlib's `Current/SpeedLimit.lean`, already cited in the Conventions)?

## Previous findings

- none — the previous report (of `8ffb4d2`) made no finding, small correction or format note of its own. The three repairs it recorded stand: the diff touches neither the docstring of 6.3 nor README 6.3, and the summary keeps "(4) as a linear-algebra prerequisite …".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.1 `natCast_mul_tauStep_le` | `(t,a,N,n,v/max)`: `(1,1,4,3,1)`, `(1,1,4,3,½)`, `(0.3,7,10,5,¼)`, `(1,2,4,0,½)` | lhs/rhs: `1.854102/1.854102`; `1.854102/3.708204`; `8.685143/34.740571`; `0/0` | true | none |
| 7.1, degenerate data | `t = 0`; `a = 0`; `N = 0`; `N = 1` | `maxCurrent = 0, 0, −2, 0`: `0 < v ≤ maxCurrent` is empty, statement vacuous, no junk division used | true | none |
| 7.2 `natCast_mul_tauStep_eq_iff` | `(1,1,4,3)`, `v = max` and `v = max/2`; `(−2,−½,2,1)`, `v = max = 1`; `n = 0`, `v = max/2` | equal `1.854102`; unequal `1.854102 ≠ 3.708204`; equal `0.5`; at `n = 0` both sides `0` with `v ≠ max`, so `1 ≤ n` is needed | true | none |
| 8.1 `openCubeAdj_mulVec_cubeSinVec` | `(N;i,j,k)`: `(1;1,1,1)`, `(2;1,2,1)`, `(3;1,2,3)`, `(4;1,1,1)`, `(3;0,1,2)`, `(4;5,6,2)`, `(3;7,1,4)` | eigenvalue `0, 1, 0, 4.854102`, residual `≤ 1e−15`; last three: vector is `0`, both sides `0` | true | R01 (source line only) |
| 8.2 `openCubeAdj_four_mulVec_cubeSinVec_one` | `N = 4`, `(1,1,1)` | `6 cos(π/5) = 4.854101966 = 3φ` | true; marked a sanity check | none |
| 9.1 `cubeSublattice_mul_self`, `cubeSublattice_mul_openCubeAdj` | `N = 1, 2, 3, 4` | `S² − 1 = 0`; `SA + AS = 0` entrywise (exact) | true; the first closes by one `simp` | C01 |
| 9.2 `abs_le_abs_of_staggeredCubeHamiltonian_mulVec` | `(N,t,m)`: `(1,1,1)`, `(2,1,1)`, `(3,1,1)`, `(3,2,−3)`, `(4,1.3,−0.7)`, `(2,0,1)`, `(3,1,0)` | `H² = m² + t²A²` exactly; `min|E| = 1, 1.414214, 1, 3, 0.858235, 1, 0` against `|m| = 1, 1, 1, 3, 0.7, 1, 0` | true; `N = 0` vacuous (`v ≠ 0` impossible) | none |

The rows for the untouched statements stand as in the previous review, of `8ffb4d2`.

- Source locators checked against the text: 3 of 3 new (Brouwer–Haemers §1.4.6 on p. 10, f003eb44 lines 767–774: Cartesian product, `A_{Γ□Δ} = A_Γ⊗I + I⊗A_Δ`, eigenvalue `θ + η`; §1.3.6 on p. 6, lines 606–625: symmetric spectrum of a bipartite graph; Proposition 3.4.1, lines 1950–1953: the converse). In the seeded sample 7.1, 7.2, 9.1 and 9.2 fall in changed passages; 7.1, 7.2 and 9.2 cite no external source.
- Library declarations opened at the pin: `SimpleGraph.boxProd` and `SimpleGraph.boxProd_adj` (`Mathlib/Combinatorics/SimpleGraph/Prod.lean`); Mathlib's `AdjMatrix.lean` and `LapMatrix.lean` have nothing on `boxProd`, and the pinned Tau Ceti has no adjacency matrix of a box product.
- Cross-roadmap citations resolved: 7 at the open heads (`HorizonThermodynamicsAndUnruh` Layers 2–3 with `bitArea`, `areaEntropy`, `horizonBitEnergy`, and 3.1; `TightBindingAlphaModel` 1.1–1.2 with `bitsAvailable`, and Layer 3 with `softCoupling`, `darkRingTransfer`); all exist. `bitsAvailable` is `0` unless `2 ≤ d ∧ 0 < CM d`, so it opens from `d = 4`, as the README says.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two roadmaps of "Closing the model" are named as consumers, not suppliers. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`: 43 `sorry` warnings (36 before, 7 new theorems) and no other message; no `set_option`. `#check @name` on the 7 new theorems: each elaborated type equals its README statement, no binder lost.
- One-tactic probe on the 7 new theorems (`simp`, `simp` with the definitions, `rfl`): none closes, except `cubeSublattice_mul_self` with `simp [cubeSublattice, ← mul_pow]` (C01).
- Pull request text read against the head: the bullets for Layers 7–9, "Closing the model" and "Scope" agree with the README; no sentence found that the head contradicts.

Overlap check: read TightBindingAlphaModel, HorizonThermodynamicsAndUnruh, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; GraphSpectra 2.6 uses `A(G □ H) = A(G) ⊗ I + I ⊗ A(H)` inside a proof sketch for Hamming graphs and states no spectrum of `P_N □ P_N □ P_N`, so the open cube and the staggered cube are owned here; `CM` of TightBindingAlphaModel 1.1 is `massConstantSq` of 5.2, owned here; the horizon and bit objects are owned by the two consumers and not restated; nothing else shared.

Source independence: changed passages only; 6 passages compared with 1 source (Brouwer–Haemers §1.3.6, §1.4.6, Proposition 3.4.1, against the source lines of 8.1 and 9.1, the statements of 8.1 and 9.1, the introduction of Layer 8 and two docstrings); one shared, the source line of 8.1 (R01); the source line of 9.1 shares only a statement of eight words. Largest share physlib, 12 of 19 source locators; the three new layers were set beside physlib's `TightBindingChain/` files and Brouwer–Haemers' contents: no layer corresponds to a physlib file, and Layers 8 and 9 use §1.4.6 and §1.3.6 in the opposite order: independent.

Research link: Layer 6 is the staggered-mass term of Kogut–Susskind 1975 (README; text not read). Layers 1.2 and 8 are the path and Cartesian-product spectra of Brouwer–Haemers 2012, §1.4.4 and §1.4.6, and Layer 9 its §1.3.6 (read). For `C_N(d)`, Layer 5 and Layer 7 no refereed source was found; the only prior statement read is the 2026 physlib formalisation.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975): paywalled, not in the sources cache; that it contains the staggered mass term it is cited for was not checked.
- Lieb–Robinson, Commun. Math. Phys. 28 (1972): not opened; it is cited as further reading for a bound the roadmap does not state.
- The "Proper-Time-General-Relativity repository" and its `elapsed_le_travelTime`: the README gives no owner or address, so it was not opened (C03).
- Ownership against open pull requests: the overlap lists, `TightBindingAlphaModel` and `HorizonThermodynamicsAndUnruh` were read, and the new cube objects were searched for by name across the open heads (found only here); the other open roadmaps were not read in full.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the source line of 5.4 was read as a declaration this roadmap claims; it is a declaration of physlib, cited as the source.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 3 and 5 (`C_N(d)`, the "mass constant", the "unified lattice gap") cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/` in physlib (2026).
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), calls its framework new definitions with no external source. Layers 4, 6, 7, 8 and 9 are cited by no roadmap, this one included.
- **Scope.** The Conventions (README line 11) attach a physical reading, "for a Yukawa coupling `y` … `m = y * v`", that no statement uses; Layer 7 (line 125) is titled "proper time" for an inequality between real numbers.
- **Scope.** README line 134 gives as a source for Layer 7 "the author's Proper-Time-General-Relativity repository", an unpublished repository the README does not identify.
- **Licence.** `maxCurrent` and `mandelstamTammRatio` carry the names of physlib's `Current/SpeedLimit.lean` and `Current/MandelstamTamm.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; the file headers read state Apache 2.0.
- **Duplication ahead of the pin.** Tau Ceti's main branch has `TauCeti.pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec` and `largestEigenvalue_pathGraph_four` (README 1.2 up to `-t`, and 1.3); the pinned Tau Ceti does not.
- **Not tested.** Kogut–Susskind 1975 could not be read; the wording of Layer 6 was not compared with it.
