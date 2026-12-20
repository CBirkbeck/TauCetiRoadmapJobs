# Review of LinkDiagrams (pull request #7229 at fbaf19e)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all five findings and the five small corrections of the previous review, and the full review found no new finding. There is one small correction (the only Lean headline follows in about twenty-five lines from the planarity lemmas Tau Ceti already has) and one format note (several *Needs:* lines cite a whole layer of a supplier where one section is used); neither blocks. For a human there is only the fact that three of the four cited texts are paywalled and were not read.

## C01 — The Lean headline is a short corollary of pinned lemmas, so the acceptance test asks for little

`planarReidemeisterEquiv_iff_reidemeisterEquiv` is the only theorem of `Suggested.lean`. Its forward direction is monotonicity of `Relation.EqvGen`. Its converse is one induction over `Relation.EqvGen`, once each generator is known to preserve and reflect planarity, and that is Tau Ceti's at the pin. The following elaborates at the pins with `TauCeti.KnotTheory.PDCode.Reidemeister.One.Planar`, `...Reidemeister.Three.Planar`, `...ClaspInsertion.Planar` and `...Reidemeister.Two.Circles` imported:

```lean
theorem move_planar {x y : Σ k, OrientedPDCode k} (hxy : OrientedPDCode.IsReidemeisterMove x y) :
    x.2.toPDCode.IsPlanar ↔ y.2.toPDCode.IsPlanar := by
  cases hxy with
  | relabel D half cross => exact (PDCode.isPlanar_relabel D.toPDCode half cross).symm
  | reidemeisterThree D c h3 =>
    simpa using (PDCode.isPlanar_reidemeisterThree_iff _ _ h3.arcs).symm
  | insertClasp D p q b hqp hqe hpq => simp [hpq]
  | _ => simp [PDCode.isPlanar_reidemeisterOne]

theorem key {x y : Σ k, OrientedPDCode k}
    (h : Relation.EqvGen OrientedPDCode.IsReidemeisterMove x y) :
    (x.2.toPDCode.IsPlanar ↔ y.2.toPDCode.IsPlanar) ∧ (x.2.toPDCode.IsPlanar →
    Relation.EqvGen (fun x y : Σ k, OrientedPDCode k => OrientedPDCode.IsReidemeisterMove x y ∧
      x.2.toPDCode.IsPlanar ∧ y.2.toPDCode.IsPlanar) x y) := by
  induction h with
  | rel x y h => exact ⟨move_planar h, fun hx => .rel _ _ ⟨h, hx, (move_planar h).1 hx⟩⟩
  | refl x => exact ⟨Iff.rfl, fun _ => .refl _⟩
  | symm x y _ ih => exact ⟨ih.1.symm, fun hy => .symm _ _ (ih.2 (ih.1.2 hy))⟩
  | trans x y z _ _ ih1 ih2 =>
    exact ⟨ih1.1.trans ih2.1, fun hx => .trans _ _ _ (ih1.2 hx) (ih2.2 (ih1.1.1 hx))⟩
```

The statement is true and is §1.9's own, and no other headline is statable at the pins, so nothing need be removed. The module docstring (lines 13–16) would be more accurate if it said that this headline is a consistency test of the definition `PlanarReidemeisterEquiv`, following from the pinned planarity lemmas, and that the roadmap's deep results (§§2.1, 2.6, 2.7 and Layer 3) are the four it lists as not statable.

## N01 — Several *Needs:* lines cite a whole supplier layer where one section is used

A whole-layer citation schedules the section behind everything in that layer. The supplier contracts already name the sections: §2.9 (line 639) uses GeometricTopology §4.2, not Layer 4; §§2.1, 2.5 and 3.2 use GeometricTopology §1.5 (tubular neighbourhoods), and §3.1 uses GeometricTopology §§1.1 and 1.3; §2.2 (line 461) uses ConformalMapping §5.3. Writing those ids on the *Needs:* lines would match the contracts.

## Verified sound

**Previous review, finding by finding (all at this head).**

- R01 (§1.3 planned Tau Ceti's move words): repaired. §1.3 now reads "The *move data* of a generator are Tau Ceti's `TauCeti.OrientedPDCode.ReidemeisterMove`", its *Needs:* and the contracts name the path and component declarations, and the "Already in the library" paragraph lists §1.3.
- R02 (§2.5 planned isotopy extension): repaired. §2.5 opens "For one smooth isotopy, isotopy extension is Tau Ceti's", cites both theorems and GeometricTopology §3.3, and keeps joint parameter smoothness and simultaneous component transport as its own.
- R03 (three headlines were GeometricTopology §4.2's): repaired. The Summary, §§1.9, 2.1, 2.6, 2.7 and Scope cite GeometricTopology §4.2; the Lean headline is now the agreement of relations.
- R04 (saddle sentence without the merge hypothesis): repaired. "when exactly one circle of `t` passes through `c` (for a planar code, a merge from `s` to `t`)".
- R05 (Dependencies citations after a singular opener): repaired. "DifferentialGeometry Layer 2 and DifferentialGeometry §§3.2, 3.3 and 3.5"; "DifferentialGeometry Layers 2 and 5 and DifferentialGeometry §§3.2, 3.3 and 3.5".
- C01–C05, N01: all repaired (Lean states the agreement; docstring lists the braid-closure headline; §§2.1, 2.3, 2.7, 3.4 *Needs:* extended; §2.10 names the geometric sum; the description states the order with #7143; §2.4 gives the library's bound).

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1 circles | closure of `σ₁³`; kink | all-A 2, one B 1, two B 2, all-B 3; directed cycles 4, 6; kink 2 and 1; pin `seifertState` = positive ↦ `true` | true | none |
| §1.3 words | first move on a circle; `σ₁²` | components 1 → 1, crossing-free 1 → 0; 2 orbits; pin has 8 `ReidemeisterMove` constructors | true, Tau Ceti's | none |
| §1.5 saddle | trefoil one-B → all-A (split); nonplanar 0–2, 1–3 code | 1 → 2 circles: excluded by `#circlesAt t c = 1`; χ = 1 − 2 + 1 = 0, 1 circle each state | true | none |
| §1.5 band bound | m bands, one interleaved pair | ≤ 1 + (m − 2) = m − 1 < m + 1; m = 4 gives ≤ 3 | true | none |
| §1.6 disc/band | trefoil | V 3, E 6, tree 2, bands 4, cycles 5; 3 − 6 + 5 = 2 | true | none |
| §1.7 vertex resolution | pin `IsPlanar.resolveCrossing` | hypothesis only `D.IsPlanar`; result `PDCode n`, circles + `detachedCircleCount` | matches | none |
| §1.9 Check | R1 on arc; clasp across graph components; across faces of one component | (ΔV, ΔE, ΔF) = (1, 2, 1); (2, 4, 0), F = F₁ + F₂ by Euler, components −1; (2, 4, 0), χ −2 | true | none |
| Headline §1.9 (Lean) | planar `D`; nonplanar `D` | planar: proof above elaborates; nonplanar: left side only `D' = D`, right side also `D.reidemeisterOne`: iff fails, so `hD` needed | true | C01 |
| §2.1 sign | over `(1,0)`, under `(0,1)`; standard picture over `(1,1)`, under `(−1,1)` | det 1; det 2; both positive | true | none |
| §2.3 bits | lune; enclosing placement through `(1,5), (−5,5), (−5,−5), (1,−5)` | lune clockwise; enclosing curve runs left on top, down on the left: counterclockwise | true | none |
| §2.4 Morse–Sard | pin hypothesis | `finrank E − finrank F + 1 ≤ n`, truncated; README says the same | matches | none |
| §2.5 extension | pin statements | `1 ≤ m`, `m + 1 ≤ n`, compact `A`, time change `smoothTransition`; closed `C` avoided by motion of `A₀` | matches | none |
| Headline §2.6 | GeometricTopology's pair `(U, T)` and its swap; empty link | componentwise isotopy fails for the swap; the word's component transport carries labels; empty: both sides hold | consistent | none |
| Headline §2.7 | empty word, `k` and 0 strands | `closure_nil` = `unlink (replicate n true)`; up right, down left: counterclockwise; 0 strands: empty link | true | none |
| §2.8 lifts | `F = id`, `F = x + θ` | derivative `(1 − ρ) + ρF′ > 0`; `F(x + 1) = F(x) + 1` kept by the interpolation | true | none |
| §2.10 sum | trefoil # trefoil; Hopf # unknot | `n₊` 3 + 3 = 6; components 1 + 1 − 1 = 1; 2 + 1 − 1 = 2 | true | none |
| §3.1 boundary | `K × [0,1]`, orientation `(∂t, v)` | at `t = 1` outward `∂t`: `+v`; at `t = 0` outward `−∂t`: `−v`; so `−K₀ ⊔ K₁` | true | none |
| §3.1 knot case | pin `KnotCobordism` | connected, orientable, embedded in `Sⁿ × ℝ`, cylinders near ends, images only | matches | none |
| §3.2 slab model | `Diffeotopy J m N` | generic in the model with corners `J` | matches | none |
| §3.3 chart | inverse; south pole; orientation | `‖2y‖² + (‖y‖² − 1)² = (1 + ‖y‖²)²`; `Dφ = ½·id`; `det(−e₃, e₀, e₁, e₂) = (−1)³·(−1) = +1` | true | none |
| Convention 2 vs Jacobsson | Jac04 §3.1, printed p. 1219 | link vector `v` positive iff `(v, w)` oriented, `w` time: `(link, time)` | true | none |
| §3.4 movies | birth then death; saddle on unknot | χ = 1 + 1 = 2, a sphere; 1 → 2 circles | true | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.9 | GeometricTopology §4.2 | yes | yes: planarity preserved by every move and its inverse | |
| 2.1 | GeometricTopology Layer 1 | §1.5 | yes | N01 |
| 2.1 | GeometricTopology §4.2 | yes | yes: planar code is the code of a regular projection of a polygonal link | |
| 2.2 | ConformalMapping Layer 5 | §5.3 | yes | N01 |
| 2.4 | DifferentialGeometry Layer 3 | 3.1–3.5 | yes | |
| 2.4 | GeometricTopology Layer 1 | §§1.1, 1.5 | yes | N01 |
| 2.5 | DifferentialGeometry §§3.2, 3.3, 3.5 | yes | yes: maximal flow, completeness, time-dependent flows | |
| 2.5 | GeometricTopology Layer 1 | §1.5 | yes | N01 |
| 2.5 | GeometricTopology §3.3 | yes | yes: "Relative isotopy extension" bullet | |
| 2.6 | GeometricTopology §4.2 | yes | yes: generic directions open and dense; Reidemeister with relabelling | |
| 2.7 | GeometricTopology §4.2 | yes | yes: closed-braid diagram is `w.closure` up to relabelling | |
| 2.9 | GeometricTopology Layer 4 | §4.2 | yes | N01 |
| 2.10 | GeometricTopology §4.1 | yes | yes: connected sums of knot types | |
| 3.1 | GeometricTopology Layer 1 | §§1.1, 1.3 | yes | N01 |
| 3.1 | DifferentialGeometry Layer 2; Layer 5 | 2.1; 5.1 | yes: orientations; outward-first boundary orientation | |
| 3.2 | DifferentialGeometry §§3.2, 3.3, 3.5 | yes | yes | |
| 3.2 | GeometricTopology Layer 1 | §1.5 | yes | N01 |
| 3.3 | DifferentialGeometry Layer 2 | 2.1 | yes | |

**Downstream use.**

- Downstream use: the relative labelled Reidemeister theorem (§2.6; taken from the Summary and the KhovanovHomology consumer entry), 6 clauses: realized plane diagram → §2.1; spatial realization and generic projection → GeometricTopology §4.2; simultaneous ambient isotopy → `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`; fixed germs → §2.5 with `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`; move words → §2.9 with `TauCeti.OrientedPDCode.ReidemeisterPath`; component transports → `ReidemeisterPath.componentEquiv` and §2.3. Not statable at the pins (no carrier of realized plane diagrams), as the docstring says.
- Downstream use: collared link cobordisms (§3.1; SurfacesInFourManifolds and KhovanovHomology Layer 7), 6 clauses: links → `TauCeti.SmoothLinkEmbedding`; embedded oriented surface → `TauCeti.SmoothEmbedding` and DifferentialGeometry Layer 2; collars → GeometricTopology §1.1; boundary orientation → DifferentialGeometry 5.1; equivalence → `TauCeti.Diffeotopy` and §3.2; composition → GeometricTopology §1.3. The docstring's reason (only `TauCeti.KnotCobordism` at the pins) holds.
- Downstream use: the planar move relation (§1.9; EquivariantGlNLinkHomology), 3 clauses: generators → `TauCeti.OrientedPDCode.IsReidemeisterMove`; planarity → `TauCeti.PDCode.IsPlanar`; agreement → the Lean headline. Written and elaborated: needs only `hD`.

**Counts.**

- Source locators checked against the text: 1 of 4 (Jacobsson §3.1, printed p. 1219, Jac04 lines 291–303); the other three are paywalled.
- Library declarations: all 101 `TauCeti.*` names of the README found at the pin; statements opened for 16, among them `SmoothIsotopy/Extension.lean` (both extension theorems), `Sard/OutermostStratum.lean` (`interior_image_criticalPoints_eq_empty`), `Oriented/Reidemeister/Equivalence.lean` (`IsReidemeisterMove`, `ReidemeisterEquiv`), `ResolvedCircle/Saddle.lean`, `ResolvedCircle/Adjacent.lean`, `ChordDiagram.lean`, `VertexResolution.lean`, `Cobordism/Basic.lean`, `BraidWord/PDCode.lean` (`closure_nil`).
- Cross-roadmap citations resolved: 18 *Needs:* citations of 3 suppliers (GeometricTopology §§1.1, 1.3, 1.5, 3.3, 4.1, 4.2 and DifferentialGeometry 2.1, 3.2, 3.3, 3.5, 5.1 at this head; ConformalMapping §5.3 on main), and the consumer mentions of KhovanovHomology §§5.1, 5.5, 5.9, 6.5, 7.5, 7.6 and KnottedSurfaceMovies §4.2, all present at this head. The six consumers listed cite the sections the Downstream consumers entries name.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed, with a note on the bare `import Mathlib`.
- Elaboration of `Suggested.lean`: `sorry` the only warning. `#check @planarReidemeisterEquiv_iff_reidemeisterEquiv` gives `∀ {n m} {D : OrientedPDCode n} (D' : OrientedPDCode m), D.IsPlanar → (PlanarReidemeisterEquiv D D' ↔ D.ReidemeisterEquiv D')`, the statement of §1.9; no binder lost. One-tactic probes (`rfl`, `simp` with the definitions, `Iff.rfl`, `simp_all`, `decide`) all fail; the two-lemma proof of C01 elaborates.
- Description read against the head: its statements about this folder hold (three layers and their origin, the three suppliers, the Lean headline, the order with #7143).

Overlap check: read KhovanovHomology (main and this head), KnottedSurfaceMovies (main and this head), SurfacesInFourManifolds (this head), and the scope of OddKhovanovHomology, AnnularKhovanovHomology and EquivariantKhovanovHomology. KhovanovHomology on main states Layers 1 and 8, §§4.2–4.3, 5.10 and 7.1–7.4; at this head each of those units reads "Owned by LinkDiagrams" (22 units), so the owner is LinkDiagrams. Planarity under the moves, realization of planar codes, generic projections and relative isotopy extension: owner GeometricTopology §§4.2 and 3.3, cited here. Nothing else shared.

Source independence: 6 passages compared with 1 source text (Jac04: Convention 2 and §3.1 against Definition 5 and the paragraph after it) and with the Tau Ceti docstrings of §§1.1, 1.5, 2.5 and 3.1; none shared with the source. 6 source locators in the body (Hirsch 2, Golubitsky–Guillemin 1, Lickorish 1, Jacobsson 2 by title), no dominant source; the layers (Tau Ceti's combinatorial floor, plane geometry, cobordisms) follow no source's contents. The three textbooks and their tables of contents were not read.

Research link: Layer 3's collared link cobordisms and movies are the setting of functoriality of Khovanov homology under link cobordisms (Jacobsson 2004, Definition 5 and Theorem 2, read in the arXiv text); §2.6 is a relative, labelled form of Reidemeister's theorem (Lickorish 1997, Ch. 1, per the README).

Scope: mainstream mathematics — knot diagrams, Reidemeister's theorem and link cobordisms: Lickorish, An Introduction to Knot Theory (Springer GTM 175, 1997); Hirsch (Springer GTM 33, 1976); Golubitsky–Guillemin (Springer GTM 14, 1973); Jacobsson, Algebr. Geom. Topol. 4 (2004). Springer DOI prefixes resolved; AGT read from the article's running head. No cited author is the pull request's author.

## Not verifiable

- Lickorish, *An Introduction to Knot Theory*, Ch. 1 (§2.6): Springer, paywalled; the sources service records it as uncertified.
- Hirsch, *Differential Topology*, Ch. 8 §1, Theorems 1.3–1.4 (§2.5): DOI 10.1007/978-1-4684-9449-5, paywalled; uncertified. Tau Ceti's docstring of `exists_diffeotopy_apply_eq` gives the same locator.
- Golubitsky–Guillemin, *Stable Mappings and Their Singularities*, §II.4, Theorem 4.13 (§2.4): DOI 10.1007/978-1-4615-7904-5, paywalled; uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: three of the four cited texts (Lickorish Ch. 1, Hirsch Ch. 8, Golubitsky–Guillemin §II.4) are paywalled Springer books; their locators, wording and tables of contents were not compared with the README.
