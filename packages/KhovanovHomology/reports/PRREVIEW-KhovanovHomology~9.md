# Review of KhovanovHomology (pull request #7143 at a97f99c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 125 changed lines since `84200f8`. Accepted, with no findings. I read the restated §7.5 against KnottedSurfaceMovies §§4.1, 4.2 and 4.5 at this head and against Jacobsson §§3.2 and 4.2, recomputed the reduction of the planar-isotopy relations on a disc and the loop clause, and traced the needs of every section the two roadmaps now take from each other: no section needs one that needs it. There are four small corrections, none blocking: §7.5's list of movie-move variants drops the crossing variants; §7.6 points to movie normal forms that are no longer in this roadmap; in untouched text, a Tau Ceti declaration is named that the pin lacks; and the description states no order against pull request #7229, which rewrites the same §7.5 differently. There are no format notes. One question is left for the human reviewers: the two roadmaps now supply each other.

## C01 — The list of movie-move variants in §7.5 leaves out the crossing variants

An implementer of the relation homotopies of §7.7 takes the set of variants from §7.5, and that list now has no crossing variants, so a functor could be built that never checks them. The new §7.5 (lines 1947–1948) has "the fifteen Carter–Saito movie moves in Jacobsson's numbering with all their oriented, mirrored, time-reversed and strand-position variants". KnottedSurfaceMovies §4.1, which the next sentence names as the owner of the relations, has "their time reversals, mirror and crossing variants", and so had §7.5 at the merge base. Jacobsson's Remark in §3.2 keeps the two apart: each move comes in versions with varying crossing information, and separately has a mirror image in which all crossings change (Jacobsson04 lines 354–357). The next sentence of §7.5 fixes the intended set, so no stated result changes. Would "oriented, mirrored, crossing, time-reversed and strand-position variants" do? The same word could go into the list of §7.7 (lines 2013–2014), which lacked it at the merge base already.

## C02 — §7.6 still uses "the movie normal forms", which this change moves out of the roadmap

In §7.6 (line 1972) each handle is attached "using the movie normal forms". At the merge base those were §7.5's, which proved "the codimension estimates, the finite determinacy and the coordinate reductions for every movie normal form". The new §7.5 says nothing about normal forms, and the scope bullet (lines 2178–2181) gives them to KnottedSurfaceMovies §4.2, so a reader of §7.6 finds no section here that holds them. Name the place: "using the movie normal forms of KnottedSurfaceMovies §4.2". §7.6 already reaches that section through §7.5, so its *Needs:* line orders the work correctly as it stands; adding KnottedSurfaceMovies §4.2 to it would make the use explicit.

## C03 — Untouched text: §5.3 and the Tau Ceti supplier list name `TauCeti.koszulBraiding`, which the pin does not declare

§5.3 (lines 1350 and 1359) and the homological-algebra entry of the Tau Ceti supplier list (line 2298) name `TauCeti.koszulBraiding`; a search of the pinned Tau Ceti for it finds nothing. The signed interchange there is `HomologicalComplex.tensorBraiding` (`TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`), installed as the braiding by the instances `TauCeti.koszulBraidedCategory` and `TauCeti.koszulSymmetricCategory` (`TauCeti/Algebra/Homology/Monoidal/Braiding.lean`), which the same lines already name. Replace the name with `HomologicalComplex.tensorBraiding`. The pull request does not touch this text, so this is for a separate one.

## C04 — The description states no order against pull request #7229, which rewrites the same §7.5 differently

Pull request #7229 (by the same author, extracting LinkDiagrams from this roadmap) also changes this folder, and a trial merge of its head `16a3d48` with this head conflicts in `TauCetiRoadmap/KhovanovHomology/README.md`, `TauCetiRoadmap/KhovanovHomology/Suggested.lean`, `TauCetiRoadmap/KnottedSurfaceMovies/README.md` and `TauCetiRoadmap/SurfacesInFourManifolds/README.md`. The two also disagree in substance: at that head §7.5 still opens "Prove presentation and completeness for the decorated category of LinkDiagrams §3.1" and keeps the schemata, the dictionaries and the two-parameter route in this roadmap, where this pull request states the theorem and takes it from KnottedSurfaceMovies §4.5. The description here names only #5417 as another pull request changing the folder. Add a sentence saying which of the two is rebased on the other, for instance: "#7229 changes the same sections; whichever merges second is rebased onto the first and keeps §7.5 as the statement derived from KnottedSurfaceMovies §4.5, with its citations of §§7.1, 7.3–7.4 and 8.4–8.6 repointed to wherever those sections then are."

## Previous findings

The previous review read this same head and raised no finding. Its three small corrections (C01–C03 above) stand unrepaired, since the head has not changed; I verified each again and repeat them. C04 is new: pull request #7229 was not among the open pull requests that review compared.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.5: on a disc the homotopy relation is equality of endpoint diffeomorphisms | disc with fixed collar; whole plane; torus | collar-fixing group contractible, `π₁ = 0`, equal endpoints ⇒ homotopic / `π₁(Diff⁺ℝ²) = ℤ`, `π₁(Diff₀T²) = ℤ²`: fails without the collar; supplier fixes it | holds as stated | none |
| §7.5: planar relations alone do not kill every loop | two crossing-free circles revolving once; one round circle rotating | endpoint class `τ = σ² ≠ 1` in `π₀Stab ≅ B₂ ≅ ℤ` / round circle: path stays in the stabilizer, constant letter, class `1` | holds for the first, as the cited Check says | none |
| §7.5: variants of the fifteen moves | Jacobsson §3.2 Remark; KnottedSurfaceMovies §4.1; merge base | head: oriented, mirrored, time-reversed, strand-position / source, supplier, base: also varying crossing information, distinct from mirrors | one class missing from the summary list | C01 |
| §7.5: presentation and completeness as the disc case | compact `Σ ⊂ ℝ³ × [0,1]`; an isotopy of two | contained in `int(F × J) × [0,1]` for `R`, `J` large (compactness) / §4.5: same; §4.2 with `E = ∅`, Euler count `χ(Σ) − 0` | agrees | none |
| §7.5 against Jacobsson §4.2 | the Carter–Saito theorem as restated | README: iff a finite sequence of moves, distant interchanges, planar relations / Jacobsson: iff movie moves and interchanges of distant critical points | agrees; planar relations made explicit | none |
| §7.7 (sample): maps descend by endpoint equality | revolution of two circles; half-revolution | `τ` fixes each circle: identity correspondence, identity map / `σ` swaps: tensor swap in cochain degree `0`, sign `(−1)^0 = 1` | consistent with §7.5 | none |
| §7.6: movie normal forms | where stated | merge base: §7.5 here / head: KnottedSurfaceMovies §4.2 only | pointer out of date | C02 |
| §7.6 Check (affected) | sphere, pants, torus | `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0` / `χ`: `2`, `−1`, `0`; supplier's count `χ − |E|/2` with `E = ∅` | agrees | none |
| §7.9 (sample, affected) | sphere; standard torus | `ε(η(1)) = ε(1) = 0`, degree `2`; `ε(m(Δ(1))) = ε(2X) = 2`, degree `0` / Jacobsson Thm 2: `H^{i,j} → H^{i,j+χ}` up to `−1` | agrees | none |
| §8.4 (changed sentence) | KnottedSurfaceMovies §4.2 at this head | §8.4 names §4.2 as a user, outside its needs / §4.2 needs §§8.4–8.6 here | agrees; no edge back | none |
| §8.5 (sample, affected) | users after the change | KnottedSurfaceMovies §§3.2, 4.2 use it fixed on collars / §8.5 needs no section of Layer 7 | unaffected | none |
| Scope bullet: none of the sections taken needs §7.5 | closure of needs of §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6 | sections of §§7.5–7.9 reached: none / closure of §7.5 here: 21 sections, all in Layers 1, 2, 4, 7.1–7.4, 8.1–8.6 | holds | none |
| Cycle through third roadmaps | SurfacesInFourManifolds §7.1, Foams §7.1, CerfTheory, DiagrammaticCoherence §1.3 | SurfacesInFourManifolds §7.1 reaches §7.1 here only; its §7.3 needs §§7.3–7.6 here but nothing in the closure needs its §7.3 / Foams: Layers 1–2 | no cycle | none |
| Functoriality headline §7.8 (affected) | Bar-Natan Thm 4; Jacobsson Thm 2 | functor up to one sign, bidegree `(0, χ)` / sources: same | agrees | none |
| `Suggested.lean` docstring: movie presentation not statable | pinned Tau Ceti | no file mentions movies / docstring: neither the cobordism category nor the presentation at the pins | holds | none |
| `TauCeti.koszulBraiding` (lines 1350, 1359, 2298) | pinned Tau Ceti | not declared; `HomologicalComplex.tensorBraiding` is / README names it as Tau Ceti's | name absent | C03 |
| Other open change to §7.5 | trial merge with #7229 at `16a3d48` | four files conflict; §7.5 there keeps the proof here / §7.5 here derives it from the supplier | no order stated | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.5 | KnottedSurfaceMovies §4.5 | yes, at this head | yes: identifies oriented cobordisms over a disc with those of §7.3, compares diagram movies with §7.4, transports §4.2; its Check gives the reduction and the loop | the *Needs:* item |
| §7.5 (prose) | KnottedSurfaceMovies §§4.1–4.2 | yes | yes: schemata in Jacobsson's numbering, the MM1–MM15 dictionary, the three kinds of relation; presentation and completeness for compact oriented `F` | reached through §4.5 |
| §8.4 (prose) | KnottedSurfaceMovies §4.2 | yes | yes: §4.2 applies this floor | names a user, not a need |
| §8.4 | DifferentialGeometry Layer 3 | yes, on `main` (unchanged by this pull request) | yes, as a layer: flows, with joint smoothness (3.1) and the maximal flow (3.2) in finite dimension | the *Needs:* line is untouched by the change; the text of §8.4 names no single step that uses a flow, so the edge is a layer-level one |
| §8.4 | GeometricTopology Layer 1 | yes, on `main` (unchanged by this pull request) | yes: smooth collars (§1.1) for the prescribed collar jets, tubular neighbourhoods (§1.5) for the local projections | the *Needs:* line is untouched by the change |
| Layer 7 Dependencies | KnottedSurfaceMovies §4.5 | yes | yes | — |
| Scope and ownership | KnottedSurfaceMovies §§4.1–4.2, 4.5 | yes | yes; its contract lists §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6 of this roadmap | — |
| Supplier contracts | KnottedSurfaceMovies §§4.1, 4.2, 4.5 | yes | yes | — |
| References (Carter–Saito) | KnottedSurfaceMovies §§4.1–4.2, 4.5 | yes | yes | — |
| `Suggested.lean` docstring | KnottedSurfaceMovies §4.5 | yes | yes | — |

Downstream use: functoriality (§7.8), 6 clauses: collared link cobordisms in `ℝ³ × [0, 1]` → §§7.1, 7.3; movies and realization → §7.4; presentation and completeness → §7.5 through KnottedSurfaceMovies §4.5; event maps and relation homotopies → §7.7; bidegree `(0, χ(Σ))` → §§2.7, 7.6; quotient by a global sign → §7.8 with Mathlib `HomotopyCategory`, `CategoryTheory.Quotient`.

- Source locators checked against the text: 5. Jacobsson §3.2 with its Remark (Jacobsson04 lines 344–364), §4.2 Theorem 2 (line 929) and the Carter–Saito theorem as restated (line 937); Bar-Natan 2005 §8.1 Theorem 4 (BarNatan05 line 1387) and the MM1–MM15 figures of §8.3 (lines 1498–1508).
- Library declarations opened at the pins: `HomologicalComplex.tensorBraiding`, `TauCeti.koszulBraidedCategory`, `TauCeti.koszulSymmetricCategory`; a search of the pinned Tau Ceti for `koszulBraiding` and for movie material found neither.
- Cross-roadmap citations resolved: the 8 rows above against KnottedSurfaceMovies at this head; the 2 rows of §8.4 against DifferentialGeometry and GeometricTopology, which this pull request leaves as on `main`; the needs of SurfacesInFourManifolds §§1.1–1.3, 5.1–5.2, 7.1 and 7.3 and the citations of this roadmap in Foams, CerfTheory and DiagrammaticCoherence at this head.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 44 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 57, 70, 81, 112, 143) and nothing else. One docstring line changed and no declaration, so the elaborated types of the 8 declarations are as on `main`.
- Record: no layer or section id removed or retitled; §7.5 keeps its id, heading and subject. What it no longer proves here (schemata, the two dictionaries, the two-parameter analysis) is stated in KnottedSurfaceMovies §§4.1–4.2 at this head and is not in the pinned Tau Ceti.
- Description against the head: each sentence of the prose agrees with it (the supplier added, the three folders changed, the sections KnottedSurfaceMovies keeps using); what it omits is C04.
- Files outside the three folders: none changed.

Overlap check: read KnottedSurfaceMovies (merge base and head), the revised §7.5 of pull request #7229 (which adds LinkDiagrams), and the citations of §7.5 in SurfacesInFourManifolds; searched EquivariantKhovanovHomology, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology and GeometricTopology for ownership of the movie theorem: each cites it (this §7.5 or KnottedSurfaceMovies §4.2) and owns none of it; OddKhovanovHomology was not available to read. Movie theorem: owner KnottedSurfaceMovies §§4.1–4.2 and 4.5, stated here in §7.5. Movie Euler count: §7.6 here; the relative count in KnottedSurfaceMovies §4.2 comes from its §2.3. Link cobordism carrier and movies of plane diagrams (§§7.1, 7.3–7.4): owned here at this head; #7229 would move them to LinkDiagrams (C04).

Source independence: changed passages only: 6 passages (§7.5, the sentence of §8.4, the sentence of §7.7, the overview sentences, the scope bullet with the supplier contract, the Carter–Saito entry) compared with 2 sources (Jacobsson §§3.2 and 4.2, Bar-Natan 2005 §8.3), none shared beyond the title of Jacobsson's paper and the phrase "interchanges of distant"; largest share Khovanov's 1999 paper (Kho99), about 11 of 30 parenthetical locators in the layers; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: functoriality of Khovanov homology up to sign (Jacobsson 2004; Bar-Natan 2005), here drawn from the movie theorem of Carter–Saito (1993) through KnottedSurfaceMovies, is the input of cobordism-map applications of Khovanov homology. Rests on the README's references and on Jacobsson's and Bar-Natan's texts as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Khovanov, Duke Math. J. 101 (2000); Bar-Natan, Algebr. Geom. Topol. 2 (2002) and Geom. Topol. 9 (2005); Jacobsson, Algebr. Geom. Topol. 4 (2004). Jacobsson's venue read from the cached text's first page; the others as the previous review verified them.

## Not verifiable

- Golubitsky–Guillemin §II.4 Theorem 4.13 (the changed sentence of §8.4 keeps this citation): the book is not in the manifest and was not opened.
- Carter–Saito, J. Knot Theory Ramifications 2 (1993): paywalled and not in the manifest; the theorem was checked as Jacobsson restates it in §4.2.
- Smale, Theorem B, which §7.5 uses through the Check of KnottedSurfaceMovies §4.5: not opened; it is that roadmap's citation.
- Whether the movie relations do relate the full revolution of two circles to the constant movie, as the Check of KnottedSurfaceMovies §4.5 asserts and §7.5 relies on for completeness: it is a case of the cited theorem, not recomputed move by move.

## Source issues

- none

## For the human reviewers

- KhovanovHomology and KnottedSurfaceMovies now supply each other: §7.5 needs KnottedSurfaceMovies §4.5, which needs §§1.5–1.6, 7.1, 7.3–7.4 and 8.1–8.6 here. No section needs one that needs it (verified), but neither roadmap is wholly before the other.
- §7.5, and with it the functoriality headline §7.8, now waits on KnottedSurfaceMovies Layers 1–4 and through them on sections of CerfTheory, SurfacesInFourManifolds, Foams, DiagrammaticCoherence and TangentialBordism, none of which it needed at the merge base.
