# Review of KhovanovHomology (pull request #7229 at 6596a41)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1109 changed lines since `992c940`. Accepted, with no findings. Both findings of the previous review are repaired: Layers 1 and 8, §§4.3, 5.10 and 7.1–7.4 and the planar move relation of §4.2 are back under their ids, each with a statement that agrees with the LinkDiagrams section it cites, and the units that are wholly Tau Ceti's name their declarations; the two Dependencies paragraphs now repeat the roadmap's name, and the repository's citation reader keeps all 162 citations. The rewritten statements of §§1.3, 1.5 and 4.2 agree with the pinned Tau Ceti, every LinkDiagrams citation of the changed sections exists and states what is used, and the sampled locators and Checks recompute. There are two small corrections and one format note, none blocking. One question is left for the human reviewers: the Checks and Examples of the cross-reference units now stand only in LinkDiagrams.

## C01 — The description says each cross-reference unit keeps its statement as on `main`, but nine of them also drop clauses that are targets, not routes

A reader of the description expects to find in §7.1 or §8.3 everything those sections stated on `main`, less the proofs. The description has "Each keeps its heading and id … and its statement as on main" and "Routes, Checks and Examples are replaced by 'Owned by LinkDiagrams §X.Y.'". Set beside the merge base, these units lose more than routes:
- §7.1 loses the forgetful comparison with plain embedded surfaces.
- §7.3 loses the claim that a compact surface-isotopy trace avoiding the infinity cylinder admits an affine ambient witness.
- §8.1 loses relative polygonalization and smoothing; §8.2 the ear triangulations of polygonal regions.
- §8.3 loses the comparison movies for a change of the outer region or of the nesting.
- §8.6 loses the local normal forms and the finite event subdivision.
- §8.7 loses the single-component comparison with GeometricTopology's knot presentation.
- §8.8 loses positivity of the derivative and the smooth inverse; §7.2 the collar-straightening estimates and the flow construction.

All of these are stated in LinkDiagrams §§3.1, 3.3, 2.1–2.3 and 2.6–2.8 and 3.2, so nothing is lost from the tree, and what the units still say agrees with their owners word for word. The description would be right as: "Each keeps its heading and id and an abridged statement; the full statement, with its routes, Checks and Examples, is the LinkDiagrams section it cites." Alternatively the dropped target clauses can go back into the nine units.

## C02 — Untouched text: §5.3 and the Tau Ceti supplier list name `TauCeti.koszulBraiding`, which the pin does not declare

The name appears in §5.3 (lines 1249 and 1258) and in the homological-algebra entry of "From Tau Ceti" (line 2149). A search of the pinned Tau Ceti finds no such declaration. The signed interchange is `HomologicalComplex.tensorBraiding` (`TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`), installed as the braiding by `TauCeti.koszulBraidedCategory` and `TauCeti.koszulSymmetricCategory`, which the same lines name. Replace the name with `HomologicalComplex.tensorBraiding`. This pull request does not touch these lines, so the fix belongs in a separate one.

## N01 — §7.2's abridged text refers to a diffeotopy it no longer constructs

After the cut, §7.2 (line 1764) reads "Prove that the resulting `TauCeti.Diffeotopy` realizes the original isotopy", with no sentence before it that produces one. "Prove that the ambient `TauCeti.Diffeotopy` of LinkDiagrams §3.2 realizes …" would read correctly.

## Previous findings

- R01 (Layers 1 and 8, §§4.3, 5.10, 7.1–7.4 and the planar move relation of §4.2 deleted) — repaired. The head has all eight layers and every `###` heading of the merge base except the two "Examples" headings of Layers 1 and 8; the anchors are the same set. Each unit keeps a statement and ends "Owned by LinkDiagrams §X.Y." with "*Needs:* LinkDiagrams §X.Y."; §§1.1–1.3, 1.5 and 4.2 carry "*In Tau Ceti:*" lines. The Checks and Examples of these units are in LinkDiagrams only (see the question for the human reviewers), and some statements are abridged (C01).
- R02 (mixed lists in two Dependencies paragraphs) — repaired: "LinkDiagrams Layer 1 and LinkDiagrams §§2.6, 2.8–2.9" (Layer 4), "LinkDiagrams Layer 1 and LinkDiagrams §§2.2, 2.10" (Layer 5), "LinkDiagrams §§2.4–2.6 and LinkDiagrams Layer 3" (Layer 7). The reader drops none of the 162 citations.
- C01 (anchor of the plane-geometry layer above Layer 4) — repaired: the anchor is directly above "Layer 8" again (lines 829–831).
- C02 (description silent on the two dropped suppliers) — repaired: "drops its contracts with DifferentialGeometry and ConformalMapping, which it now reaches only through LinkDiagrams Layer 2".
- C03 (no order against pull request #7143) — repaired: the description's last paragraph states it.
- C04 (`TauCeti.koszulBraiding`) — not repaired; untouched text, C02 above.
- N01 (§§2.4 and 4.4 needs lines) — repaired: "*Needs:* §2.3; LinkDiagrams §§1.2, 1.5" and "… 4.1–4.2; LinkDiagrams §1.8".

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| Record: layers and section headings | merge base against head | base: Layers 1–8 / head: Layers 1–8; `###` headings differ only by 2 "Examples", 2 supplier headings out, 1 in; anchors identical | ids kept | none |
| Cross-reference units against their owners | 22 units word-diffed with LinkDiagrams §§1.1–1.8, 2.1–2.10, 3.1–3.4 | kept text identical up to renumbering (§8.k ↔ §2.k) / differences: cut clauses, needs lines, Checks | agree; abridged | C01 |
| §1.3 (rewritten): move data and words | pinned `ReidemeisterMove`; kink on a free circle; trefoil, Hopf | README: 8 generators, words = paths, `nil`/`comp`/`reverse` laws / pin: 8 constructors, `ReidemeisterPath`, the three lemmas; kink: components 1 → 1, free labels 1 → 0 | agrees | none |
| §1.5 (changed): saddle map needs one circle of `t` at `c` | trefoil all-`A` → one `B`; reverse edge; nonplanar one-crossing code | merge 2 → 1 onto; split 1 → 2 cannot be onto, excluded / pin: `ht : #(D.circlesAt t c) = 1`; nonplanar: 1 → 1 | correction right | none |
| §4.2 (changed): "starting at a planar code" | R1 on an arc; clasp across two graph components; clasp across two faces of one component | `Δ(V−E+F) = 1−2+1 = 0`; `2−4+0 = −2 = 2·Δ(components)`; third: `−2`, nonplanar / pin: clasp move carries face-or-component hypothesis, 8 planarity iff-lemmas | holds | none |
| §5.10 (reworded) | unknot `#` unknot; trefoil `#` trefoil | components `1+1−1 = 1`; `n₊ = 3+3 = 6`, `n₋ = 0` / LinkDiagrams §2.10: same counts | holds | none |
| §8.4 (reworded) | consumers of the floor | "§8.6 and §7.5" / LinkDiagrams §2.4: its §2.6, KnottedSurfaceMovies §4.2, KhovanovHomology §7.5 | consistent | none |
| §1.8 (sample) | four endpoints, two matchings | same matching outside: 2 circles; other: 1 / LinkDiagrams §1.8 Check: 2, 1 | holds | none |
| §2.1 (sample) | Kho99 §2.2 at `c = 0` | `Δ(1) = 1⊗X + X⊗1`, `Δ(X) = X⊗X`, `ε(1) = 0`, `ε(X) = 1` / Kho99 eqs (13)–(15) with `c = 0` | agrees | none |
| §§2.2, 2.7 (sample) | birth, saddle, sphere, torus; `r = 2` strips and saddle | `χ − r`: `1, −1, 2, 0`; `2−2 = 0`, `1−2 = −1` / degrees of `η`, `m`, `Δ`: `1, −1, −1` | holds | none |
| §3.2 Check (repointed) | trefoil `σ₁³` | ranks `1·4, 3·2, 3·4, 1·8`; `4−6+12−8 = 2` / `2^c`, `c = 1` | holds | none |
| §3.5 (sample) | trefoil; positive Hopf | `(q+q⁻¹)(q²+q⁶−q⁸) = q+q³+q⁵−q⁹`; `(q+q⁻¹)(q+q⁵) = 1+q²+q⁴+q⁶` / Kho99 Props 9, 27 | holds | none |
| §4.5 headline | positive kink; unknot | ranks `4, 2` / `2 + Cone(id)`; homology `ℤ` at `(0, ±1)` both | holds | none |
| §5.5 (sample) | positive Hopf, `l = 1`; Kho99 (45), (134) | bidegrees minus `(2, 6)`: `(−2,−6),(−2,−4),(0,−2),(0,0)` / mirror of Hopf: same; `H̄^{i+x−2l, j+2x−y−6l}` | holds; source error | none |
| §5.6 headline (sample) | unknot, Hopf, trefoil | `E = 2`; `4−2−2+4 = 4`; `4−6+12−8 = 2` / `2^c`: `2, 4, 2`; Prop 30: `j ≡ c` mod 2 | holds | none |
| §5.11 (sample, repointed) | unknot `#` unknot | `(A ⊗_W A)⟨−1⟩ = W⟨1⟩ = A` / `C(U)` | holds | none |
| §6.1 (sample) | `ℤ → ℤ`, multiplication by 2 | Smith form `(2)`: `H¹ = ℤ/2`, `H⁰ = 0` / torsion of `Hⁱ⁺¹` from `dⁱ` | holds | none |
| §6.4 headline | `m = 2`, `m = 3` | free `(0,0),(0,2),(2,4),(2,6)`; `(0,1),(0,3),(2,5),(3,9)`, torsion `(3,7)` / §6.3 and `χ(1) = 4, 2` | agrees | none |
| §6.5 headline (sample) | trefoil; one-crossing kink | all-`A` 2, all-`B` 3 circles: adequate, `n = 3` / kink not adequate, `1 ≤ 0` would fail | hypothesis needed | none |
| §7.5 needs (repointed) | id map | base `§§7.1–7.4, 8.4–8.6` / head `LinkDiagrams §§2.4–2.6, 3.1–3.4` | bijective | none |
| §7.3 (sample, abridged) | chart and inverse | `‖2y‖² + (‖y‖²−1)² = (1+‖y‖²)²`; south pole derivative `½·id` / LinkDiagrams §3.3 Check | holds | C01 |
| §7.6 Check | sphere, pants, torus | `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0` / `χ = 2, −1, 0` | holds | none |
| `Suggested.lean` docstring (changed) | pinned Tau Ceti | `TauCeti.KnotCobordism` only; no link-cobordism category / docstring claim | holds | none |
| `TauCeti.koszulBraiding` | pinned Tau Ceti | not declared / `HomologicalComplex.tensorBraiding` is | name absent | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | LinkDiagrams §1.1 | yes | yes: resolution circles, their count, the trefoil and kink Checks | owner |
| §1.2 | LinkDiagrams §1.2 | yes | yes: transports of circles | owner |
| §1.3 | LinkDiagrams §1.3 | yes | yes: components, move data, move words | owner |
| §1.4 | LinkDiagrams §1.4 | yes | yes: marks, based moves, the slide | owner |
| §1.5 | LinkDiagrams §1.5 | yes | yes: adjacent states, merge or split | owner |
| §1.6 | LinkDiagrams §1.6 | yes | yes: disc/band and open models | owner |
| §1.7 | LinkDiagrams §1.7 | yes | yes: partial and vertex resolution | owner |
| §1.8 | LinkDiagrams §1.8 | yes | yes: the local planar calculus | owner |
| Layer 1 Dependencies | LinkDiagrams Layer 1 | yes | yes | — |
| §2.4 | LinkDiagrams §§1.2, 1.5 | yes | yes: transports; merge or split along a cube edge | — |
| §2.5 | LinkDiagrams §1.8 | yes | yes: crossingless diagrams with cyclically ordered boundary | — |
| Layer 2 Dependencies | LinkDiagrams §§1.5 and 1.8 | yes | yes | — |
| §3.2 | LinkDiagrams §1.5 | yes | yes | Check uses §1.1's counts `2, 1, 2, 3` |
| §3.6 | LinkDiagrams §§1.6, 1.8 | yes | yes: open models; closed PL carrier | — |
| Layer 3 Dependencies | LinkDiagrams §§1.5, 1.6, 1.8 | yes | yes | — |
| §§8.1–8.8 | LinkDiagrams §§2.1–2.8, one each | yes | yes: each owner holds the unit's text and more | owners |
| Layer 8 Dependencies | LinkDiagrams Layer 2 | yes | yes | — |
| §4.1 | LinkDiagrams §§1.3, 1.8 | yes | yes: native moves; one-, two-, three-crossing configurations | — |
| §4.2 | LinkDiagrams §§1.3, 1.9 | yes | yes: planar relation, agreement with Reidemeister equivalence from a planar code | — |
| §4.3 | LinkDiagrams §2.9 | yes | yes: the dictionary of moves | owner |
| §4.4 | LinkDiagrams §1.8 | yes | yes: exterior closures | — |
| §4.5 | LinkDiagrams §1.3 | yes | yes: every equivalence is the image of a word | — |
| §4.6 | LinkDiagrams §§2.6, 2.8–2.9 | yes | yes | — |
| Layer 4 Dependencies | LinkDiagrams Layer 1 and LinkDiagrams §§2.6, 2.8–2.9 | yes | yes | read in full |
| §5.1 | LinkDiagrams §1.7 | yes | yes: vertex resolutions | — |
| §5.5 | LinkDiagrams §§1.3, 1.5, 2.2 | yes | yes: components; containing-region and nesting data | — |
| §5.6 | LinkDiagrams §§1.5, 1.7; GeometricTopology §§4.2, 4.5 | yes | yes; `V_L(1) = (−2)^(μ−1)` | — |
| §5.7 | LinkDiagrams §1.4 | yes | yes: a mark selects a circle in each state | — |
| §5.9 | LinkDiagrams §1.4 | yes | yes: based words, the slide | — |
| §5.10 | LinkDiagrams §2.10 | yes | yes: based connected sum of codes | owner |
| §5.11 | LinkDiagrams §2.10; DerivedModuleAlgebra §0.2; DGAInfinity Layers 1 and 5 | yes | yes: components minus one, `n±` additive; derived tensor; DG modules | last two unchanged |
| Layer 5 Dependencies | LinkDiagrams Layer 1 and LinkDiagrams §§2.2, 2.10 | yes | yes | read in full |
| §6.2 | LinkDiagrams §2.7 | yes | yes: geometric braid closures | — |
| §6.4 | LinkDiagrams §2.7; GeometricTopology §§4.2, 4.2.3 | yes | yes | — |
| §6.5 | LinkDiagrams §2.6; GeometricTopology §4.8.1 | yes | yes: regular projection and generic representatives; adequacy | — |
| Layer 6 Dependencies | LinkDiagrams §§2.6–2.7 | yes | yes | — |
| §§7.1–7.4 | LinkDiagrams §§3.1–3.4, one each | yes | yes | owners |
| §7.5 | LinkDiagrams §§2.4–2.6, 3.1–3.4 | yes | yes: floor, extension, one-parameter theorem, category, chart, movies | — |
| §7.6 | LinkDiagrams §3.4; AlgebraicTopology §§4.3, 7.1; GeometricTopology Layer 1 | yes | yes | — |
| §7.7 | LinkDiagrams §3.4 | yes | yes: local events | — |
| Layer 7 Dependencies | LinkDiagrams §§2.4–2.6 and LinkDiagrams Layer 3 | yes | yes | — |
| Supplier contracts | LinkDiagrams Layers 1, 3 and §§2.2, 2.4–2.10; GeometricTopology §§1.3, 4.2, 4.2.3, 4.5, 4.8.1 | yes | yes; LinkDiagrams' Tau Ceti list has each of the 32 names checked from the "*In Tau Ceti:*" lines | — |

Downstream use: Reidemeister invariance (§4.5), 6 clauses: planar oriented PD-codes → Tau Ceti `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`; Reidemeister equivalence → Tau Ceti `TauCeti.OrientedPDCode.ReidemeisterEquiv`; move words → Tau Ceti `TauCeti.OrientedPDCode.ReidemeisterPath` (LinkDiagrams §1.3); local maps and cancellation → §§4.1–4.4 with LinkDiagrams §§1.8–1.9; the complex → Tau Ceti `TauCeti.OrientedPDCode.khovanovComplex`; homotopy equivalence → Mathlib `HomotopyEquiv`.

Downstream use: functoriality (§7.8), 6 clauses: collared link cobordisms → LinkDiagrams §3.1; affine chart → LinkDiagrams §3.3; movies and their realization → LinkDiagrams §3.4; presentation and completeness → §7.5; event maps and relation homotopies → §7.7; bidegree `(0, χ(Σ))` and the sign quotient → §§2.7, 7.6 and Mathlib `HomotopyCategory`, `CategoryTheory.Quotient`.

- Source locators checked against the text: 11. Kho99 §2.2 eqs (13)–(15) (line 271), Proposition 9 (line 714), Propositions 27, 28, 30 (lines 1584–1602), eqs (45) and (134) (lines 697, 1303), Propositions 36–37 and Corollary 13 (lines 1784–1809); BarNatan05 §4.1.2 (line 554), Theorem 1 (line 590).
- Library declarations opened at the pin: `TauCeti.OrientedPDCode.ReidemeisterMove`, `ReidemeisterPath`, `reidemeisterEquiv_iff_nonempty_reidemeisterPath` (`TauCeti/KnotTheory/PDCode/Oriented/Reidemeister/Path.lean`); `ReidemeisterMove.componentEquiv`, `ReidemeisterPath.componentEquiv` with `_nil`, `_comp`, `_reverse` (`…/Reidemeister/Component.lean`); `TauCeti.PDCode.saddleResolvedCircleMap` (`…/ResolvedCircle/Saddle.lean`); the eight planarity lemmas of §4.2; no `koszulBraiding`.
- Cross-roadmap citations resolved: the rows above, against LinkDiagrams, GeometricTopology, AlgebraicTopology, DGAInfinity and DerivedModuleAlgebra at this head. Citations of the kept ids were read in GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, KhovanovArcAlgebras and AnnularKhovanovHomology at their open heads: each id resolves to a unit here.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 52 roadmaps, 184 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check rerun: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 57, 70, 81, 112, 143) and nothing else. Only the docstring changed, so the 8 elaborated types are as on `main` and agree with the README statements.
- Title and description against this head: every sentence checked; one is too strong (C01). The order against pull request #7143 is stated.
- Files outside the pull request's ten folders: none changed. The folder is the same at the pull request's current tip.

Overlap check: read LinkDiagrams, KnottedSurfaceMovies, EquivariantGlNLinkHomology and GeometricTopology at this head, and EquivariantKhovanovHomology, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality and KhovanovArcAlgebras at their open heads (OddKhovanovHomology's scope as read in the previous review).
- The diagram floor, the plane geometry, link cobordisms and movies: owner LinkDiagrams; the units here cite it and state nothing it does not.
- The movie theorem in `ℝ³ × [0, 1]`: owner §7.5 here; KnottedSurfaceMovies consumes it and owns the relative theorem in thickened surfaces. Pull request #7143 reverses this; the description states the order.
- Nothing has two owners.

Source independence: changed passages only. 6 passages compared with 2 sources (the overview and id-map paragraphs, the rewritten §1.3, the §4.2 ownership paragraph, the LinkDiagrams ownership bullet and supplier contract, set beside Kho99 and BarNatan05), none shared: they are bookkeeping with no counterpart in a source. Largest share: Kho99, 11 of 19 parenthetical source locators. The change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headlines are invariance, the integral `T(2, m)` computations and crossing minimality of Khovanov homology (Khovanov 2000, after Thistlethwaite), with its local invariance and projective functoriality (Bar-Natan 2005; Jacobsson 2004). These are basic inputs of knot-homology research. This line rests on the README's references and on the texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Khovanov, Duke Math. J. 101 (2000), as the README gives it; Bar-Natan, Algebr. Geom. Topol. 2 (2002) and Geom. Topol. 9 (2005); Jacobsson, Algebr. Geom. Topol. 4 (2004), the last three read from their cached first pages.

## Not verifiable

- Carter–Saito, J. Knot Theory Ramifications 2 (1993): paywalled and not in the manifest. §7.5's theorem is unchanged here and was checked earlier as Jacobsson restates it.
- Golubitsky–Guillemin §II.4, Theorem 4.13 (its reference entry is reworded by the change): the book is not in the manifest and was not opened.
- The venue of Khovanov's paper: the cached arXiv text does not print it, so it is taken from the README.

## Source issues

- **Error** in Kho99 at Proposition 22, eq. (135), p. 35, and Proposition 28, eq. (155), p. 41: the source says reversing one component shifts the bidegree by `(+2l, +2l)`; it should be `H^{i,j}(L₀) = H^{i−2l, j−6l}(L)`, as its eqs (45) and (134) give; affects a stated result.
- **Misprint** in Kho99 at §7.7, proof of Proposition 37, p. 46: the source says the complex of a diagram with `c(L)` crossings vanishes above degree `hl(L)`; it should be above degree `c(L)`, giving `hl(L) ≤ c(L)`; affects nothing.

## For the human reviewers

- The Checks and Examples of Layers 1 and 8, §§4.2 and 7.1–7.3 (those of the Tau Ceti-realized §§1.1–1.3 and 1.5 among them) now stand only in LinkDiagrams; the units here keep ids, statements and declaration names. Whether that keeps the record is yours to decide.
- Pull request #7143 moves the movie theorem the other way (KhovanovHomology §7.5 from KnottedSurfaceMovies); the two conflict in this README. The description states that the second to merge is rebased.
