# Review of KhovanovHomology (pull request #7229 at 16a3d48)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1264 changed lines since `992c940`. Changes are needed for two findings. First, this revision of a roadmap on `main` deletes Layers 1 and 8, §§4.3, 5.10 and 7.1–7.4, and the planar move relation of §4.2. That is 22 sections, many of them completed material naming Tau Ceti declarations, and five open roadmap pull requests cite them by these ids. Second, two Dependencies paragraphs cite LinkDiagrams in a mixed list that the repository's citation reader misreads; it already drops LinkDiagrams §2.8. Every LinkDiagrams citation of the changed sections exists at this head and states what is used, and the Checks, headlines and seeded locators the change touches recompute correctly. There are four small corrections and one format note, none blocking. One question is left for the human reviewers: whether a roadmap on `main` may hand its layers to a new roadmap.

## R01 (P1) — The revision deletes Layers 1 and 8, §§4.3, 5.10 and 7.1–7.4, and the planar move relation of §4.2, all of them units of a roadmap on `main` that five open roadmaps cite

The README on `main` is the record that the progress pages read by layer id. Deleting these units removes this roadmap's record of completed material: §§1.1, 1.2 and 1.5, and the planarity lemmas of §4.2, are wholly Tau Ceti's and name their declarations. It also breaks, at merge, every citation of these ids in the open roadmaps.

At the merge base the README has Layers 1–8. At this head it has Layers 2–7 (headings at lines 135–1285): Layer 7 opens at §7.5, Layer 5 skips §5.10 and Layer 4 skips §4.3. §4.2 is retitled "Local comparisons for the planar move relation" (line 624) and loses its first paragraph (the relation, with the eight Tau Ceti planarity lemmas) and its Check. The open heads cite these ids as follows:
- AnnularKhovanovHomology: §§1.3, 1.5, 1.6, 1.8, 8.1, 8.2, 8.4 and 8.7.
- EquivariantKhovanovHomology: §§1.2, 1.3, 1.5, 1.8, 7.3 and 8.2.
- GlNLinkHomologyFunctoriality: §§1.6, 7.1, 7.3 and 8.4.
- KhovanovArcAlgebras: §§1.1–1.5 and 1.8.
- OddKhovanovHomology: §§1.3, 1.5–1.8 and 8.2–8.3, and §4.2 for "the native move relation" (its §3.2).

The paragraph that maps the old ids to LinkDiagrams (lines 69–73) records where the text went, but it does not keep the units. A unit of the README on `main` keeps its id and its subject.

The repair is to restore Layers 1 and 8, the planar move relation of §4.2 with its Check, and §§4.3, 5.10 and 7.1–7.4 under their ids with their statements. Completed items name their Tau Ceti declarations, as at the merge base, and the changed sections cite them again. Moving this material to LinkDiagrams then needs a maintainers' decision (see the question for the human reviewers). Until then the material has one owner: this roadmap.

## R02 (P2) — Two Dependencies paragraphs cite LinkDiagrams in a mixed list that the repository's citation reader misreads

The merge order and the section checks build supplier edges from these lines. An id the reader drops loses its edge without any warning.

Layer 4's Dependencies (line 706) read "LinkDiagrams Layer 1 and §§2.6, 2.8–2.9". Layer 5's (line 1103) read "LinkDiagrams Layer 1 and §§2.2, 2.10". I ran the repository's reader on this README: `read_citations` and then `drop_ambiguous`, in `.github/scripts/gen_umbrella.py`, which `check_sections.py` uses. In both lines it takes the ids after "and" as a list implicit to the `Layer` opener. It drops 2.8 of line 706 now, because this roadmap has its own §2.8. It will drop 2.10 of line 1103 as soon as Layer 2 here gains a §2.10.

The repair is to write "LinkDiagrams Layer 1 and LinkDiagrams §§2.6, 2.8–2.9" and "LinkDiagrams Layer 1 and LinkDiagrams §§2.2, 2.10". Layer 7's "LinkDiagrams §§2.4–2.6 and Layer 3" (line 1444) is read correctly today; "LinkDiagrams §§2.4–2.6 and LinkDiagrams Layer 3" would keep it that way.

## C01 — The anchor of the former plane-geometry layer now sits above Layer 4

Line 603 keeps `<a id="g-plane-geometry-relative-extension-and-smooth-link-comparison"></a>`. On `main` this anchor sat directly above Layer 8; it now sits directly above "Layer 4: Reidemeister chain homotopies and link invariance". A link to the plane geometry (Foams and DiagrammaticCoherence had one on `main`) therefore lands on Reidemeister invariance. Restoring Layer 8 (R01) puts the anchor back above it. If the move to LinkDiagrams is allowed instead, the anchor goes with its unit, above LinkDiagrams Layer 2.

## C02 — The description does not say that KhovanovHomology stops consuming DifferentialGeometry and ConformalMapping

The supplier contracts lose "From TauCetiRoadmap.DifferentialGeometry" and "From TauCetiRoadmap.ConformalMapping", and no section of this README cites either roadmap any more. The description says what LinkDiagrams consumes, but not that this roadmap drops two suppliers. A sentence would do: "KhovanovHomology no longer cites DifferentialGeometry or ConformalMapping; it reaches them through LinkDiagrams Layer 2."

## C03 — The description states no order against pull request #7143, which changes the same sections the other way

Pull request #7143 also changes this folder. Its head conflicts with this one in `TauCetiRoadmap/KhovanovHomology/README.md`, `TauCetiRoadmap/KhovanovHomology/Suggested.lean`, `TauCetiRoadmap/KnottedSurfaceMovies/README.md` and `TauCetiRoadmap/SurfacesInFourManifolds/README.md`. The two also disagree in substance:
- At this head, §7.5 proves the movie theorem here, and KnottedSurfaceMovies consumes it.
- At #7143's head, §7.5 is derived from KnottedSurfaceMovies §4.5, and still cites §§7.1, 7.3–7.4 and 8.4–8.6 of this roadmap.

The description should say which pull request is rebased on the other. For example: "#7143 changes §7.5 and KnottedSurfaceMovies the other way. Whichever merges second is rebased on the first, and its citations of §§7.1–7.4 and 8.4–8.6 follow those sections."

## C04 — Untouched text: §5.3 and the Tau Ceti supplier list name `TauCeti.koszulBraiding`, which the pin does not declare

The name appears in §5.3 (lines 844 and 853) and in the homological-algebra entry of "From Tau Ceti" (line 1615). A search of the pinned Tau Ceti finds no such declaration. The signed interchange is `HomologicalComplex.tensorBraiding` (`TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`), installed as the braiding by `TauCeti.koszulBraidedCategory` and `TauCeti.koszulSymmetricCategory` (`TauCeti/Algebra/Homology/Monoidal/Braiding.lean`). Replace the name with `HomologicalComplex.tensorBraiding`. This pull request does not touch these lines, so the fix belongs in a separate one.

## N01 — §§2.4 and 4.4 name LinkDiagrams §1.2 and §1.8 in their text but not on their needs lines

§2.4 cites "the transports of LinkDiagrams §1.2" (line 236) and §4.4 cites "every admissible exterior closure of LinkDiagrams §1.8" (line 645). Neither section's *Needs:* line lists the section it names, as at the merge base with the bare ids. Each line could add it.

## Previous findings

The previous review of this folder read pull request #7143 at `a97f99c`, not this head. It raised no finding (P1 or P2), only four small corrections:
- Its C01 (the crossing variants missing from §7.5's list) does not arise here. This head's §7.5 keeps "the mirror and crossing variants".
- Its C02 (§7.6 pointing to movie normal forms that are no longer in the roadmap) does not arise here. This head's §7.5 still proves the codimension estimates, finite determinacy and normal forms.
- Its C03 (`TauCeti.koszulBraiding`) is not repaired. The text is untouched; it is C04 above.
- Its C04 (no stated order between #7143 and this pull request) is not repaired on this side either; it is C03 above.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| Record: layer and section ids | merge base `992c940` against this head | base: Layers 1–8, 62 sections / head: Layers 2–7, 40 sections; 22 gone, §4.2 split | ids removed | R01 |
| Record: citations of removed ids | five open heads, read | Annular, Equivariant, GlNFunctoriality, ArcAlgebras, Odd cite §§1.1–1.8, 4.2, 7.1, 7.3, 8.1–8.4, 8.7 / none resolve after merge | breaks | R01 |
| §4.2 (changed): planar relation now LinkDiagrams §1.9 | R1 on an arc; clasp across two graph components | `ΔV − ΔE + ΔF = 1 − 2 + 1 = 0`; `2 − 4 + 0 = −2 = 2·Δ(#components)` / §1.9's Check: same | holds; Check left this roadmap | R01 |
| §3.2 Check (repointed to LinkDiagrams §1.1) | trefoil `σ₁³`, `n₋ = 0` | ranks `1·4, 3·2, 3·4, 1·8 = 4, 6, 12, 8`; `4 − 6 + 12 − 8 = 2` / `2^c`, `c = 1` | holds | none |
| §4.5 headline (sample) | positive kink `σ₁`; unknot | ranks `4, 2` / `2 + Cone(id)`: `2+2, 2`; homology `ℤ` at `(0, ±1)` both | holds | none |
| §4.5 locators (sample) | Kho99 §4.2, §7.1; Bar-Natan 2005 §4.2 | Theorem 1 at Kho99 line 699, Theorem 2 at line 1549 / Bar-Natan Theorem 1 at line 590 | present as cited | none |
| §4.6 (sample, repointed) | LinkDiagrams §§2.6, 2.8, 2.9 | relative labelled Reidemeister, reparametrizing circles, dictionary of moves / base §§8.6, 8.8, 4.3 | one to one | none |
| §5.1 (repointed to LinkDiagrams §1.7) | trefoil cut at one crossing | `D₀` ranks `4, 4, 4` in degrees 0–2; `D₁` ranks `2, 8, 8` in 1–3 / sum `4, 6, 12, 8` | exact sequence ranks agree | none |
| §5.5 (repointed to LinkDiagrams §2.2) | positive Hopf link | mixed signs sum `2`, even; linking number `1` / face-chain parity claim | holds | none |
| §5.9 identities (repointed to LinkDiagrams §1.4) | `1 ⊗ 1` | `Δm(1⊗1) = 1⊗X + X⊗1 = (X⊗id + id⊗X)(1⊗1)`; `mΔ(1) = 2X` / as stated | holds | none |
| §5.11 (repointed to LinkDiagrams §2.10) | unknot `#` unknot | `A = W⟨1⟩`, `(A ⊗_W A)⟨−1⟩ = W⟨1⟩ = A` / `C(U)` | holds | none |
| §6.2 (sample, repointed to LinkDiagrams §2.7) | unknot; two-component unlink | `ℤ` at `(0, ±1)`; ranks `1, 2, 1` at `j = 2, 0, −2` / coefficients of `(q + q⁻¹)²` | holds | none |
| §6.4 headline (Lean sets) | `m = 2`, `m = 3` | m=2: free `(0,0),(0,2),(2,4),(2,6)`, χ=4; m=3: free `(0,1),(0,3),(2,5),(3,9)`, torsion `(3,7)`, χ=2 / §6.3, `2^c` | agrees | none |
| §6.5 headline (sample) | trefoil; one-crossing kink | trefoil all-A 2, all-B 3 circles: adequate, `n = 3` / kink: all-B card 1, not adequate; `1 ≤ 0` would fail | hypothesis needed, holds | none |
| §6.5 locators (sample) | Kho99 §7.7, p. 46 | Propositions 36–37, Corollary 13 at lines 1784–1815 / as cited, after Thistlethwaite | present; proof misprint noted | none |
| §7.5 needs (repointed) | id map | base `§§7.1–7.4, 8.4–8.6` / head `LinkDiagrams §§3.1–3.4, 2.4–2.6` | bijective | none |
| §7.6 Check (sample) | sphere, pants, torus | `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0` / χ: `2, −1, 0` | holds | none |
| §7.9 Check (sample, unaffected) | torus; sphere | `ε(m(Δ(1))) = ε(2X) = 2`; `ε(η(1)) = ε(1) = 0` / degrees `0`, `2` | holds | none |
| §5.4 (sample, untouched) | right trefoil over `ℚ` | `(0,1),(0,3),(2,5),(3,9)` / mirror: `(0,−1),(0,−3),(−2,−5),(−3,−9)` | consistent with Lean statement | none |
| §5.8 (sample, untouched) | trefoil over `𝔽₂` | reduced `(0,2),(2,6),(3,8)` times `q^{±1}` / §6.1 Check: unreduced adds `(2,7),(3,7)` | consistent | none |
| §§2.2–2.4, 2.6 (sample) | merge, split, saddle, birth | `m`: degree `2 → 1`; `Δ(1) = 1⊗X + X⊗1`: `1 → 0`; saddle χ `−1`, birth `+1` / quantum degree `−1` | holds | none |
| §§3.3, 3.7 (sample, untouched) | closed sphere, torus | evaluation `0`, `2` / §7.9 Check | consistent | none |
| Mixed Dependencies lists | repository reader on lines 706, 1103, 1444 | 706: 2.8 dropped (own §2.8); 1103: 2.10 implicit / 1444: Layer 3 explicit, kept | misread | R02 |
| Former Layer 8 anchor | line 603 | anchor directly above Layer 4 heading (line 605) / on main above Layer 8 | misplaced | C01 |
| `Suggested.lean` docstring (changed) | pinned Tau Ceti | `TauCeti.KnotCobordism` only (knots in spheres); no link-cobordism category, no movies / docstring claim | holds | none |
| Description: moved unchanged | base Layer 8 against LinkDiagrams Layer 2 | 124 changed lines: renumbering, reflow, three rewordings / claim | holds | none |
| `TauCeti.koszulBraiding` | pinned Tau Ceti | not declared / `HomologicalComplex.tensorBraiding` is | name absent | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.4 | LinkDiagrams §1.5 | yes | yes: merge or split along each cube edge of a planar code | text also names §1.2 (N01) |
| §2.5 | LinkDiagrams §1.8 | yes | yes: crossingless matchings and circles with cyclically ordered boundary | — |
| Layer 2 Dependencies | LinkDiagrams §§1.5, 1.8 | yes | yes | — |
| §3.2 | LinkDiagrams §1.5 | yes | yes | Check uses §1.1's trefoil counts `2, 1, 2, 3` |
| §3.6 | LinkDiagrams §§1.6, 1.8 | yes | yes: open models with ports, collars, crossing patches; empty-boundary PL carrier | — |
| Layer 3 Dependencies | LinkDiagrams §§1.5, 1.6, 1.8 | yes | yes | — |
| §4.1 | LinkDiagrams §§1.3, 1.8 | yes | yes: move data; one-, two-, three-crossing local configurations | — |
| §4.2 | LinkDiagrams §§1.3, 1.9 | yes | yes: planar relation, planarity of every generator both ways | — |
| §4.4 (text) | LinkDiagrams §1.8 | yes | yes: admissible exterior closures | not on its needs line (N01) |
| §4.5 | LinkDiagrams §1.3 | yes | yes: every Reidemeister equivalence is the image of a word | — |
| §4.6 | LinkDiagrams §§2.6, 2.8–2.9 | yes | yes | — |
| Layer 4 Dependencies | LinkDiagrams Layer 1 and §§2.6, 2.8–2.9 | yes | yes | §2.8 dropped by the reader (R02) |
| §5.1 | LinkDiagrams §1.7 | yes | yes: vertex resolutions with planarity and circle comparison | — |
| §5.5 | LinkDiagrams §§1.3, 1.5, 2.2 | yes | yes: components; containing-region and nesting data | — |
| §5.6 | LinkDiagrams §§1.5, 1.7 | yes | yes | — |
| §5.7 | LinkDiagrams §1.4 | yes | yes: a mark selects a resolution circle in each state | — |
| §5.9 | LinkDiagrams §1.4 | yes | yes: based words and the slide comparison | — |
| §5.11 | LinkDiagrams §2.10 | yes | yes: based connected sum, planarity, component count minus one, `n±` additive | — |
| Layer 5 Dependencies | LinkDiagrams Layer 1 and §§2.2, 2.10 | yes | yes | mixed form (R02) |
| §6.2 | LinkDiagrams §2.7 | yes | yes: geometric braid closures | — |
| §6.4 | LinkDiagrams §2.7 | yes | yes: labelled smooth closure with left closing arcs | — |
| §6.5 | LinkDiagrams §2.6 | yes | yes: generic presentation of smooth links | — |
| Layer 6 Dependencies | LinkDiagrams §§2.6–2.7 | yes | yes | — |
| §7.5 | LinkDiagrams §§2.4–2.6, 3.1–3.4 | yes | yes: collared cobordism category, affine chart, events and movies, floor, extension | — |
| §7.6 | LinkDiagrams §3.4 | yes | yes: births, saddles, deaths as local events | — |
| §7.7 | LinkDiagrams §3.4 | yes | yes | — |
| Layer 7 Dependencies | LinkDiagrams §§2.4–2.6 and Layer 3 | yes | yes | read correctly |
| §5.6 | GeometricTopology §§4.2, 4.5 | yes, unchanged on `main` | yes: Reidemeister's theorem; `V_L(1)` | — |
| §5.11 | DGAInfinity Layers 1 and 5 | yes, on `main`, not changed here | yes: DG algebras and modules over a commutative ring, the graded opposite (§1.1), DG modules (§1.3); semi-free modules, `D(R)` for degree-zero `R` (§5.1) | the adapter `Wᵒᵖ ≅ W` is built in §5.11 |
| §5.11 | DerivedModuleAlgebra §0.2 | yes, on `main`, not changed here | yes: derived tensor over a commutative ring, exact, symmetric monoidal; bounded-above flat `P` computes it | §0.2 names KhovanovHomology's use over `W = DualNumber R` |
| §6.4 | GeometricTopology §§4.2, 4.2.3 | yes, on `main`, not changed here | yes: realization of planar codes; realized closed braid has diagram `w.closure`; closure comparison through it | knot case: relabelling trivial (§4.2 bullet) |
| §6.5 | GeometricTopology §4.8.1 | yes | yes: adequate diagrams | — |
| §7.6 | GeometricTopology Layer 1; AlgebraicTopology §§4.3, 7.1 | yes | yes: gluing (§1.3); cellular comparison and Euler characteristic | — |
| Supplier contracts | LinkDiagrams Layers 1, 3 and §§2.2, 2.4–2.10 | yes | yes | — |

Downstream use: Reidemeister invariance (§4.5), 6 clauses: planar oriented PD-codes → Tau Ceti `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`; Reidemeister equivalence → Tau Ceti `TauCeti.OrientedPDCode.ReidemeisterEquiv`; move words → LinkDiagrams §1.3; local maps and cancellation → §§4.1–4.4, with LinkDiagrams §§1.8–1.9; the complex → Tau Ceti `TauCeti.OrientedPDCode.khovanovComplex`; homotopy equivalence → Mathlib `HomotopyEquiv`.

Downstream use: functoriality (§7.8), 6 clauses: collared link cobordisms → LinkDiagrams §3.1; affine chart → LinkDiagrams §3.3; movies and their realization → LinkDiagrams §3.4; presentation and completeness → §7.5; event maps and relation homotopies → §7.7; bidegree `(0, χ(Σ))` and the sign quotient → §§2.7, 7.6 and Mathlib `HomotopyCategory`, `CategoryTheory.Quotient`.

- Source locators checked against the text: 10. Kho99 Theorem 1 (§4.2), Theorem 2 (§7.1), Propositions 36–37 and Corollary 13 (§7.7, p. 46); Bar-Natan 2005 Theorem 1 (§4.2), §4.3 and Theorem 4 (§8.1); Jacobsson §3.2 and Theorem 2 (§4.2), with the Carter–Saito theorem as restated there.
- Library declarations opened at the pins: `HomologicalComplex.tensorBraiding`, `TauCeti.koszulBraidedCategory`, `TauCeti.KnotCobordism` (`TauCeti/KnotTheory/Cobordism/Basic.lean`); a search found no `koszulBraiding` and no link-cobordism category or movie material.
- Cross-roadmap citations resolved: the 34 rows above, against LinkDiagrams, GeometricTopology, AlgebraicTopology, DGAInfinity and DerivedModuleAlgebra at this head. The citations of the removed ids were read in five open roadmaps: AnnularKhovanovHomology, EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality and KhovanovArcAlgebras at their checked-out heads, and OddKhovanovHomology through the roadmap tool. At this head no roadmap in the tree cites a removed id.
- Automatic checks: all passed. The dependency check rerun prints `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The repository's `check_sections.py --base origin/main` reports 0 CYCLE; its 12 errors are all in roadmaps that `main` changed after the merge base, none in this pull request's folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 57, 70, 81, 112 and 143) and nothing else. Only the docstring changed, so the elaborated types of the 8 declarations are as on `main`, and they agree with the README statements.
- Files outside the pull request's ten folders: none changed.

Overlap check: read EquivariantKhovanovHomology, OddKhovanovHomology, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality and KhovanovArcAlgebras (open), and KnottedSurfaceMovies, EquivariantGlNLinkHomology and GeometricTopology (at this head).
- The diagram floor (circles, move words, open models, the plane geometry, link cobordisms and movies) belongs to LinkDiagrams at this head and to this roadmap on `main`. The five open roadmaps cite it as this roadmap's (R01).
- The movie theorem in `ℝ³ × [0, 1]` is owned by §7.5 here and consumed by KnottedSurfaceMovies §§4.1–4.5.
- The relative movie theorem in thickened surfaces is owned by KnottedSurfaceMovies Layer 4.
- Nothing has two owners.

Source independence: changed passages only. I compared 7 passages with 3 sources, none shared beyond forced phrases ("adequate … with n crossings", "interchanges of distant"): the statements of §4.5 and §6.5, §7.5's movie theorem, the new §4.2 paragraph, the overview and id-map paragraphs, the LinkDiagrams ownership bullet and the supplier contract. Largest share: Kho99, about 14 of 30 parenthetical source locators. Since layers were removed, I compared the arrangement with Kho99's contents. Layers 2–6 follow the dependency order (algebra, cube complex, invariance, properties, computations) with scopes of their own: the Euler characteristic is in Layer 3 here and in Kho99 §7.2, the reduced theory comes from Kho99 §8 and Patterns, and Layer 7 has no counterpart in Kho99. Independent.

Research link: the headlines are invariance, the integral `T(2, m)` computations and crossing minimality of Khovanov homology (Khovanov 2000, after Thistlethwaite), with its local invariance and projective functoriality (Bar-Natan 2005; Jacobsson 2004). These are basic inputs of knot-homology research. This line rests on the README's references and on the texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Khovanov, Duke Math. J. 101 (2000), as the README gives it; Bar-Natan, Algebr. Geom. Topol. 2 (2002) and Geom. Topol. 9 (2005); Jacobsson, Algebr. Geom. Topol. 4 (2004), the last three read from their cached first pages.

## Not verifiable

- Carter–Saito, J. Knot Theory Ramifications 2 (1993): paywalled and not in the manifest. §7.5's theorem was checked as Jacobsson restates it in §4.2.
- Golubitsky–Guillemin §II.4, Theorem 4.13 (its reference entry is reworded by the change): the book is not in the manifest and was not opened.
- The venue of Khovanov's paper: the cached arXiv text does not print it, so it is taken from the README.

## Source issues

- **Misprint** in Kho99 at §7.7, proof of Proposition 37 (arXiv v2, p. 46): the source says the complex of a diagram with `c(L)` crossings, and its homology, vanish above degree `hl(L)`; it should be above degree `c(L)`, which gives `hl(L) ≤ c(L)`; affects nothing.

## For the human reviewers

- The pull request moves 22 sections and two whole layers of KhovanovHomology, a roadmap on `main`, into the new LinkDiagrams, leaving an id map (README lines 69–73). The record rule counts each removal as a finding. Whether such an extraction is allowed is the maintainers' decision.
