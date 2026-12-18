# Review of KhovanovHomology (pull request #7143 at a97f99c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 125 changed lines since `84200f8`. Accepted, with no findings. I checked the restated §7.5 against KnottedSurfaceMovies §§4.1, 4.2 and 4.5 at this head. I also computed the reduction of the planar-isotopy relations on a disc and the loop clause, and confirmed that the new two-way citation between the two roadmaps creates no cycle among sections. There are three small corrections, none blocking: the list of movie-move variants in §7.5 drops the crossing variants; §7.6 still points to movie normal forms that now live in KnottedSurfaceMovies; and, in untouched text, a Tau Ceti declaration is named that the pin does not have. There are no format notes. One question is left for the human reviewers: the two roadmaps now supply each other.

## C01 — The list of movie-move variants in §7.5 leaves out the crossing variants

An implementer of the relation homotopies of §7.7 reads its list of variants against §7.5. That list now has no crossing variants, so the projective functor could be built without them. The new §7.5 (lines 1947–1948) lists "the fifteen Carter–Saito movie moves in Jacobsson's numbering with all their oriented, mirrored, time-reversed and strand-position variants". KnottedSurfaceMovies §4.1, which the next sentence of §7.5 names as the source of the relations, has "time reversals, mirror and crossing variants". So did §7.5 at the merge base. Jacobsson's Remark in §3.2 distinguishes versions with varying crossing information from the mirror image, which changes every crossing. The next sentence makes the intended set clear, so no stated result changes. Would "with all their oriented, mirrored, crossing, time-reversed and strand-position variants" do? If so, the same word could go into the list of §7.7 (lines 2013–2014), which already lacked it at the merge base.

## C02 — §7.6 still cites "the movie normal forms", which this change moves out of the roadmap

Line 1972 has §7.6 attach the handle cells "using the movie normal forms". At the merge base those were §7.5's: it proved "the codimension estimates, the finite determinacy and the coordinate reductions for every movie normal form". After the change §7.5 says nothing about normal forms, and the scope bullet gives them to KnottedSurfaceMovies §4.2. A reader of §7.6 now finds no section here that holds them. Name the place: "using the movie normal forms of KnottedSurfaceMovies §4.2". §7.6 already reaches that section through §7.5, so its *Needs:* line can stay, or can name KnottedSurfaceMovies §4.2 for clarity.

## C03 — Untouched text: §5.3 and the Tau Ceti supplier list name `TauCeti.koszulBraiding`, which the pin does not declare

§5.3 (lines 1350 and 1359) and the homological-algebra entry of the Tau Ceti supplier list (line 2298) name `TauCeti.koszulBraiding`. A reader who searches for it finds nothing. At the pinned Tau Ceti the signed interchange is `HomologicalComplex.tensorBraiding` (`TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`). It is installed as the braiding by the instances `TauCeti.koszulBraidedCategory` and `TauCeti.koszulSymmetricCategory` (`TauCeti/Algebra/Homology/Monoidal/Braiding.lean`), which the same lines already name. Replace the name with `HomologicalComplex.tensorBraiding`. This text is unchanged by the pull request, so it is a repair for a separate one.

## Previous findings

The previous review of this folder read the head of another pull request and raised no finding. Its question on §8.3 and its deferred item concern text this change does not touch. They are not repeated.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.5: on a disc, the homotopy relation becomes equality of endpoint diffeomorphisms | disc fixing collar; `Diff⁺(ℝ²)` with no support condition; `T²` | `π₁ = 0` (Smale, Thm B): equal endpoints give homotopic paths / `π₁(Diff⁺ℝ²) = ℤ`, `π₁(Diff₀T²) = ℤ²`: fails there; KnottedSurfaceMovies fixes the collar | holds as stated | none |
| §7.5: the planar relations alone do not identify a loop with the constant path | two crossing-free circles revolving once | endpoint is the full twist `τ`; `π₀Stab(D) ≅ B₂ ≅ ℤ`, `τ ↦ σ² ≠ 1`; each planar relation preserves that class / KnottedSurfaceMovies §4.5 Check: same | holds | none |
| §7.5: list of movie-move variants | Jacobsson §3.2 Remark; KnottedSurfaceMovies §4.1; §7.5 at the merge base | head: oriented, mirrored, time-reversed, strand-position / supplier and base: also crossing variants, which differ from mirrors | summary drops a class | C01 |
| §7.5: presentation through KnottedSurfaceMovies §4.5 | a compact `Σ ⊂ ℝ³ × [0,1]`, an isotopy between two | lies in `int(F × J) × [0,1]` once `R` exceeds the projected radius and `J` contains the depths / §4.5: same, by compactness | holds | none |
| §7.7: maps descend by endpoint equality | revolution loop; half-revolution of two circles | `τ` fixes each circle, so the map is the identity; `σ` gives the tensor swap in cochain degree 0, with no sign / §4.5 Check: realization equals the product | consistent | none |
| §7.6: movie normal forms | where they are stated | merge base: KhovanovHomology §7.5 / head: KnottedSurfaceMovies §4.2 only | pointer out of date | C02 |
| §7.8, functoriality headline (sample, affected) | sphere; standard torus; Jacobsson Thm 2; Bar-Natan Thm 4 | `ε∘η = ε(1) = 0` (`χ = 2`); `ε∘m∘Δ∘η = ε(2X) = 2` (`χ = 0`) / Jacobsson: `Hⁱʲ → H^{i,j+χ}` up to `−1`; Bar-Natan: functor up to signs | agrees | none |
| §8.4 (sample, changed) | KnottedSurfaceMovies §4.2 at the head | §8.4 names §4.2 as a user of its floor / §4.2 applies the floor of §8.4 and the strata of §8.6 | agrees | none |
| §7.4 (sample, affected) | local events and distance, against KnottedSurfaceMovies §4.1 | R1–R3, birth, death, saddle in a changing disc; distant means disjoint discs, each fixed outside / §4.1: same | agrees | none |
| Scope bullet: KnottedSurfaceMovies does not need §7.5 | transitive needs of its §§4.1, 4.2, 4.5 | KhovanovHomology sections reached: Layers 1–5, §§7.1–7.4, 8.1–8.6, 8.8 / none of §§7.5–7.9 | holds | none |
| Headline: value at `q = 1` (unchanged) | unknot; positive Hopf link | `q + q⁻¹ → 2 = 2¹`; `1 + q² + q⁴ + q⁶ → 4 = 2²` | holds | none |
| Headline: `T(2, m)` torsion (unchanged) | `m = 3`, `r = 1` | `(2r + 1, m + 4r) = (3, 7)` / README: trefoil has `ℤ/2` in `(3, 7)` | holds | none |
| `Suggested.lean` docstring, the movie presentation not statable | pinned Tau Ceti | no file mentions movies or movie moves / docstring: no movie carrier at the pins | holds | none |
| `TauCeti.koszulBraiding` (lines 1350, 1359, 2298) | pinned Tau Ceti | not declared; the braiding is `HomologicalComplex.tensorBraiding` / README names it as Tau Ceti's | name absent | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.5 | KnottedSurfaceMovies §4.5 | yes, at this head | yes: identifies oriented cobordisms over a disc with those of §7.3, compares diagram movies with §7.4, transports §4.2; its Check gives the reduction and the loop | the *Needs:* item |
| §7.5 (prose) | KnottedSurfaceMovies §§4.1–4.2 | yes | yes: schemata in Jacobsson's numbering, the MM1–MM15 dictionary, the relations; presentation and completeness for compact oriented `F` | reached through §4.5 |
| §8.4 (prose) | KnottedSurfaceMovies §4.2 | yes | yes: §4.2 applies this floor | names a user, not a need |
| §8.4 | DifferentialGeometry Layer 3 | yes, on main (flows, §§3.1–3.5) | nothing of it is used: §8.4's route names no flow; flows enter in §8.5 | needs line unchanged from the merge base; an extra item, not a missing one |
| §8.4 | GeometricTopology Layer 1 | yes, on main | yes: collars (§1.1) for the prescribed collar jets, tubular neighbourhoods (§1.5), and the bump-function relative transversality by Sard in §1.7.1 | needs line unchanged from the merge base |
| Layer 7 Dependencies | KnottedSurfaceMovies §4.5 | yes | yes | — |
| Scope and ownership | KnottedSurfaceMovies §§4.1–4.2, 4.5 | yes | yes; that roadmap needs §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6 here | §1.5 only in a Check of its §3.1 |
| Supplier contracts | KnottedSurfaceMovies §4.1, §4.2, §4.5 | yes | yes | — |
| References (Carter–Saito) | KnottedSurfaceMovies §§4.1–4.2, 4.5 | yes | yes | — |
| `Suggested.lean` docstring | KnottedSurfaceMovies §4.5 | yes | yes | — |

Downstream use: functoriality (§7.8), 6 clauses: collared link cobordisms in `ℝ³ × [0, 1]` → §§7.1, 7.3; movies and their realization → §7.4; presentation and completeness → §7.5 through KnottedSurfaceMovies §4.5; event maps and relation homotopies → §7.7; bidegree `(0, χ(Σ))` → §§2.7, 7.6; quotient by a global sign → §7.8 with Mathlib `HomotopyCategory`, `CategoryTheory.Quotient`.

- Source locators checked against the text: 5. Jacobsson §3.2, the movie moves and the Remark on variants (Jacobsson04 line 344); §4.2 Theorem 2 (line 929); the Carter–Saito theorem as reformulated (line 937). Bar-Natan 2005 §8.1 Theorem 4 (BarNatan05 line 1387); §8.3 MM1–MM15 (lines 1481–1508).
- Library declarations opened at the pins: `HomologicalComplex.tensorBraiding`, `TauCeti.koszulBraidedCategory` and `TauCeti.koszulSymmetricCategory`. A search of the pinned Tau Ceti for movie material found none.
- Cross-roadmap citations resolved: the 10 rows above, against KnottedSurfaceMovies at this head and DifferentialGeometry and GeometricTopology on main. Other roadmaps' citations of §7.5 still resolve: GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology, and SurfacesInFourManifolds in its open revision.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the same for the other two folders. My own transitive closure over the needs lines finds no cycle through §7.5.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 57, 70, 81, 112, 143) and nothing else. Only one docstring line changed and no declaration did, so the elaborated signatures are as before.
- Record: 8 layers, 62 numbered sections and 3 anchors at both the merge base and the head. §7.5 keeps its id, heading and subject. The sub-targets it drops (schemata, dictionaries, codimension analysis) are not in the pinned Tau Ceti and are now owned by KnottedSurfaceMovies §§4.1–4.2.
- Description against the head: each sentence agrees with it, including the supplier added and the three folders changed.

Overlap check: read KnottedSurfaceMovies (merge base and head) and the scope sections of GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology and AnnularKhovanovHomology; searched EquivariantGlNLinkHomology and GeometricTopology for movie-theorem ownership. Movie theorem: owned by KnottedSurfaceMovies (§§4.1–4.2, 4.5) and stated here in §7.5. Movie Euler count: §7.6 here, with the relative form in KnottedSurfaceMovies §4.2 derived from its §2.3, as on main. GlNLinkHomologyFunctoriality cites §7.5 for the MM dictionary; §7.5 now credits it to KnottedSurfaceMovies §4.1, and the citation still resolves. Nothing else shared.

Source independence: changed passages only. Six added or changed passages (§7.5, §8.4, the sentence of §7.7, the overview sentences, the scope bullet with the supplier contract, the Carter–Saito entry) were compared with 5 sources by 8-word overlap, and with Jacobsson §4.2 by hand. They share nothing but Jacobsson's title. Largest share Kho99, about 9 of 19 parenthetical locators in the layers. No layer was added, removed or reordered, so the contents were not compared again.

Research link: functoriality (Jacobsson 2004; Bar-Natan 2005), now drawn from the movie theorem of Carter–Saito (1993) through KnottedSurfaceMovies, underlies the Rasmussen invariant (2010). GeometricTopology on main names that invariant, built on this roadmap, for Piccirillo's theorem that the Conway knot is not slice. Rests on the README's references and GeometricTopology's README on main.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Khovanov, Duke Math. J. 101 (2000); Bar-Natan, Algebr. Geom. Topol. 2 (2002) and Geom. Topol. 9 (2005); Jacobsson, Algebr. Geom. Topol. 4 (2004). Venues read from the cached texts' front matter and running heads.

## Not verifiable

- Golubitsky–Guillemin §II.4 Theorem 4.13 (§8.4, the changed sentence): the book is not in the manifest and was not opened.
- Carter–Saito, J. Knot Theory Ramifications 2 (1993): paywalled and not in the manifest. The theorem was checked as Jacobsson restates it in §4.2.
- Smale, Theorem B, which §7.5 uses through the Check of KnottedSurfaceMovies §4.5: not opened. It is that roadmap's citation.

## Source issues

- none

## For the human reviewers

- KhovanovHomology and KnottedSurfaceMovies now supply each other. §7.5 needs KnottedSurfaceMovies §4.5, which needs §§1.5–1.6, 7.1, 7.3–7.4 and 8.1–8.6 here. The sections stay acyclic (verified), but the planning principle asks for one direction of supply per roadmap.
- §7.5, and with it the functoriality headline §7.8, now waits on KnottedSurfaceMovies Layers 1–4. Through them it waits on CerfTheory §§1.3, 2.3–2.4, GaugeQuiltFieldTheory §3.1, HeegaardFloer §1.5, Foams §7.1 and TangentialBordism §2.1. None of these was among its needs at the merge base.
