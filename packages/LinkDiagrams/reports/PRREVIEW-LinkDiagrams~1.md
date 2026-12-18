# Review of LinkDiagrams (pull request #7229 at 16a3d48)
**Verdict:** needs changes

**Summary.** Changes are needed, for five findings, all P2:
- §1.3 and §2.5 plan, as new work, results that Tau Ceti already proves at the pin. These are the move words and component bijections (§1.3) and the isotopy extension theorem (§2.5), which GeometricTopology §3.3 also owns in relative form.
- Three of the headlines are GeometricTopology §4.2 targets on main, including the only statement in `Suggested.lean`.
- The §1.5 sentence on the saddle correspondence drops the merge hypothesis, and is false for a split.
- The Dependencies paragraphs of Layers 2 and 3 cite DifferentialGeometry sections in a form the repository's tools read as this roadmap's own §§3.2–3.3.

There are also five small corrections and one format note. For a human there is only the fact that the three cited textbooks could not be read.

## R01 (P2) — §1.3 plans move data, move words and component bijections that Tau Ceti already has

An implementer following §1.3 would rebuild a finished API. The "Already in the library" paragraph (lines 795–803) also leaves §1.3 out, so the roadmap's record of what is done is wrong. §1.3 (lines 159–177) asks for these steps:
- "Construct component bijections for every generator";
- define move data and finite move words;
- "prove that every Reidemeister equivalence is the image of a word", with the identity and composition laws.

At the pin, `TauCeti/KnotTheory/PDCode/Oriented/Reidemeister/Path.lean` has:
- `TauCeti.OrientedPDCode.ReidemeisterMove` (line 56): one constructor per generator, keeping every parameter and hypothesis;
- `TauCeti.OrientedPDCode.ReidemeisterPath` (line 133): words of forward and backward moves;
- `TauCeti.OrientedPDCode.reidemeisterEquiv_iff_nonempty_reidemeisterPath` (line 154).

`.../Reidemeister/Component.lean` has:
- `TauCeti.OrientedPDCode.ReidemeisterMove.componentEquiv` for every generator. Its docstring says it carries a consumed crossing-free label to the new traversal class for `adjoinKink`, `insertCircleClasp` and `adjoinTwoCircleClasp`.
- `TauCeti.OrientedPDCode.ReidemeisterPath.componentEquiv` with `_nil`, `_comp` and `_reverse`.

The text came over unchanged from KhovanovHomology §1.3 on main.

**Fix.** Keep the statements, but write them as facts of Tau Ceti:
- end §1.3 with an `*In Tau Ceti:*` line naming these declarations;
- add them to the "Already in the library" paragraph and to the Tau Ceti supplier contracts.

The based moves of §1.4 are not in Tau Ceti, and stay targets.

## R02 (P2) — §2.5 plans the isotopy extension theorem, which Tau Ceti proves and GeometricTopology §3.3 owns in relative form

As written, an implementer of §2.5 would rebuild the velocity extension, the flow and the diffeotopy for a single isotopy fixed away from the moving part. Tau Ceti already has this:
- `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq` (Hirsch, Ch. 8, Thm 1.3);
- `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`, a compactly supported diffeotopy fixing a closed set that the motion avoids;
- both built on `TauCeti.SmoothIsotopy.exists_ambientVelocityField`, in `TauCeti/Geometry/Manifold/SmoothIsotopy/Extension.lean`.

GeometricTopology §3.3 on main also states the "Relative isotopy extension": the diffeotopy may be taken to be the identity where the family is constant. §2.5 cites neither; its References entry cites Hirsch 1.3–1.4 for the same theorem.

**Fix.** In §2.5's *Needs:* line and in the supplier contracts, cite the two Tau Ceti theorems and GeometricTopology §3.3. Keep as §2.5's own target only what neither has:
- joint smoothness in a compact smooth parameter family;
- the simultaneous transport of link components.

## R03 (P2) — Three headline statements are GeometricTopology §4.2 targets on main

GeometricTopology is on main and is this roadmap's supplier. Each of the following statements therefore has two owners, and the roadmap's only Lean headline is one of them.

1. **Planarity.** The Summary's first headline, and `isPlanar_iff_of_reidemeisterEquiv` in `Suggested.lean`, state that planarity is invariant under Reidemeister equivalence. GeometricTopology §4.2 (line 1836) already asks to prove "that planarity is preserved by every Reidemeister move and its inverse".
2. **Plane realization.** The second headline says: "Every planar PD-code is realized by a finite diagram in the plane". GeometricTopology §4.2's bullet (line 1893) states: "Every planar oriented PD-code is the code of a generic projection of a polygonal link".
3. **Generic representatives.** The third headline ends: "every finite labelled smooth link in `ℝ³` has a generic diagram representative". GeometricTopology §4.2 (line 1807) proves "every smooth link in `ℝ³` has a regular projection", with generic directions open and dense for `SmoothLinkEmbedding (𝓡 3) ℝ³ n`.

The Scope paragraph (lines 807–813) takes from GeometricTopology only "the carrier and presentation definitions".

**Fix.** Cite GeometricTopology §4.2 for these three statements in the Summary, in §§1.9, 2.1 and 2.6, and in Scope. Keep as this roadmap's own what §4.2 does not state:
- the planar move relation, and its agreement with Reidemeister equivalence on planar codes;
- the crossing-sign and face dictionaries and the comparison with generic immersions;
- the relative labelled theorem, with fixed germs and transports.

C01 below proposes the matching change to `Suggested.lean`.

## R04 (P2) — The saddle sentence of §1.5 drops the merge hypothesis, and is false for a split

Lines 215–216 say that `TauCeti.PDCode.saddleResolvedCircleMap` "maps the circles of `s` onto those of `t`" for any two states that differ at `c`. The Tau Ceti map exists only when one circle of `t` passes through `c`: it takes `ht : #(D.circlesAt t c) = 1` (`TauCeti/KnotTheory/PDCode/ResolvedCircle/Saddle.lean`, line 39).

**Counterexample.** On the trefoil of §1.1, let `s` be a state with one `B`-smoothing (1 circle) and `t` the all-`A` state (2 circles). The two states differ at one crossing, and no map sends 1 circle onto 2.

**Fix.** Say "when exactly one circle of `t` passes through `c` (a merge from `s` to `t`), the saddle correspondence … maps the circles of `s` onto those of `t`."

## R05 (P2) — Two Dependencies paragraphs cite DifferentialGeometry sections after a singular opener

These citations are misread by the repository's dependency tools:
- Layer 2's paragraph (lines 622–623) writes "DifferentialGeometry Layer 2 and §§3.2, 3.3, 3.5".
- Layer 3's paragraph (lines 754–755) writes "DifferentialGeometry Layer 2, §§3.2, 3.3, 3.5 and Layer 5".

The tools read a section number with no roadmap name of its own as possibly this roadmap's. This roadmap has its own §3.2 and §3.3, so the supplier edge is lost, or a false edge from Layer 2 to §§3.2–3.3 appears; those sections need Layer 2. The same paragraphs were in this form in KhovanovHomology on main.

**Fix.**
- Layer 2: write "DifferentialGeometry Layer 2 and DifferentialGeometry §§3.2, 3.3 and 3.5".
- Layer 3: write "DifferentialGeometry Layers 2 and 5 and DifferentialGeometry §§3.2, 3.3 and 3.5".

## C01 — The Lean docstring says the agreement of relations is stated, but the theorem states only that planarity is invariant, which takes a dozen lines

Lines 13–14 of `Suggested.lean` call the stated headline "the agreement of the planar move relation with Reidemeister equivalence". The theorem states only that Reidemeister-equivalent codes are planar together.

That statement follows in a few lines from Tau Ceti's per-generator lemmas, every one of which is an iff at the pin. The following elaborates at the pins, with the four planarity modules `PDCode/Reidemeister/{One,Three}/Planar`, `PDCode/ClaspInsertion/Planar` and `PDCode/Reidemeister/Two/Circles` imported:

```lean
  refine Iff.of_eq (OrientedPDCode.ReidemeisterEquiv.eq_of_isReidemeisterMove
    (fun x => x.2.toPDCode.IsPlanar) (fun x y hxy => ?_) h)
  cases hxy with
  | relabel D half cross => exact propext (PDCode.isPlanar_relabel D.toPDCode half cross).symm
  | reidemeisterThree D c h3 =>
    simpa using propext (PDCode.isPlanar_reidemeisterThree_iff _ _ h3.arcs).symm
  | insertClasp D p q b hqp hqe hpq => simp [hpq]
  | _ => simp [PDCode.isPlanar_reidemeisterOne]
```

**Fix.** Either change would do:
- state the agreement itself. Define the planar relation as `Relation.EqvGen` of `IsReidemeisterMove` with both ends planar, and state that, for planar `D` and `D'`, it holds exactly when `ReidemeisterEquiv D D'`. This is §1.9's own statement; see R03.
- or keep the iff, mark it as a sanity check, and reword the docstring.

## C02 — The module docstring omits the braid-closure headline from the list of headlines that cannot be stated

The Summary's fourth headline (§2.7) needs the diagram of a smooth link, and no declaration at the pins relates `TauCeti.SmoothLinkEmbedding` to `TauCeti.OrientedPDCode`. It is therefore not statable at the pins, for the same reason as §2.1, but the docstring lists only three headlines. Add it, with that reason.

## C03 — Four *Needs:* lines omit a section that their own text uses

- §2.1 uses §2.5 for the isotopies between two roundings (lines 391–392).
- §2.3 uses the braid closure of §2.7 (line 439).
- §2.7 uses GeometricTopology's knot presentation comparison (lines 541–542); the supplier contracts (line 892) list §2.7 under GeometricTopology Layer 4.
- §3.4 realizes movies in `ℝ³ × [0, 1]`, which goes through §3.3 (and Layer 3's Examples, line 750).

None of these additions creates a cycle: §§2.5, 2.7 and 3.3 do not need the sections that cite them.

## C04 — The "standard geometric oriented connected sum" of §2.10 is not cited

Lines 606–607 compare the code-level sum with "the standard geometric oriented connected sum", but give it no provider. For knots, cite GeometricTopology §4.1 and Tau Ceti's `TauCeti.SmoothCircleEmbedding.connectedSum`. For several components, say that the geometric sum is the band sum along the band described in §2.10's first paragraph.

## C05 — Open #7143 rewrites the KhovanovHomology text that §2.4 carries, and no order is stated

Pull request #7143 does two things here:
- it rewrites KhovanovHomology §8.4, which is this roadmap's §2.4;
- it rewrites KhovanovHomology §7.5, so that the movie theorem is taken from KnottedSurfaceMovies §4.5 instead of being built on §§8.4–8.6.

Both pull requests edit KhovanovHomology §§7.5 and 8.4 and KnottedSurfaceMovies. After #7143 merges, two passages here no longer hold:
- the Downstream consumers entry that KhovanovHomology uses "§§2.4–2.6 … for its movie presentation";
- §2.4's mention of KhovanovHomology §7.5.

The description should say which of the two pull requests is rebased on the other.

## N01 — §2.4's Morse–Sard bound is not the library's

Line 473 gives the regularity bound as `dim(source)² + 1`. `TauCeti.interior_image_criticalPoints_eq_empty` asks for `finrank E − finrank F + 1 ≤ n`. The sentence is true, since it says "sufficient", but stating the library's bound would save a reader the search.

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1 circles | closure of `σ₁³`; one-crossing kink | all-A 2, one B 1, two B 2, all-B 3; directed cycles 4 and 6; kink 2 and 1 | Checks true | none |
| §1.2 mirror transport | trefoil all-A to mirror all-B | 2 = 2; keeping the state would compare 2 with 3 | true | none |
| §1.3 components | `adjoinKink`; Hopf closure `σ₁²` | components 1 → 1, crossing-free 1 → 0; 2 orbits | true; already in Tau Ceti | R01 |
| §1.4 based moves | marked crossing-free circle under `adjoinKink` | `Mark` = arcs ⊕ labels; the mark must move from `onCircle` to `onArc`; no mark transport along moves at pin | sound, own | none |
| §1.5 saddle map | trefoil, one-B state to all-A state | 1 circle → 2 circles: no surjection; pin needs `#circlesAt t c = 1` | false for splits | R04 |
| §1.5 nonplanar code | arcs 0–2, 1–3 | `V − E + F = 1 − 2 + 1 = 0`; each state 1 circle | true | none |
| §1.5 parity | trefoil cube | `#B + #circles` = 2, 2, 4, 6 | true | none |
| §1.6 disc/band | trefoil | V 3, E 6, tree 2, bands 4, cycles 5, `3 − 6 + 5 = 2`; interleaved gives ≤ 3 | true | none |
| §1.8 calculus | 4 boundary points | same matching closes to 2 circles, other to 1; arcs 2 both | true | none |
| §1.9 Check | R1 on arc; clasp across components; across two faces of one component | (ΔV, ΔE, ΔF) = (1, 2, 1); (2, 4, 0) with components −1; (2, 4, 0) gives χ = 0 | true | none |
| Headline: planar moves | all 8 generators at pin | each generator an iff; probe proof elaborates | true; owned by GeometricTopology §4.2 | R03, C01 |
| §2.1 sign | over `(1,0)` at `z = 1`, under `(0,1)` at `z = 0` | det = 1 > 0; Tau Ceti: counterclockwise quarter turn of over = under; trefoil writhe 3 | true | none |
| §2.2 shoelace | unit square | 0 + 1 + 1 + 0 = 2; reversed −2; split edge ½ + ½ = 1 | true | none |
| §2.3 bits | upper arc left→right, lower arc right→left | lune clockwise; enclosing placement flips bounded side, so counterclockwise | consistent | none |
| §2.5 extension | single isotopy fixed on a closed set | pin `exists_diffeotopy_apply_eq_of_forall_notMem` gives it | duplicated | R02 |
| Headline: relative Reidemeister | GeometricTopology's pair `(U, T)` and its swap | componentwise isotopy fails; the labelled word carries the swap as its transport | consistent | none |
| Headline: braid closure, §2.7 | empty word, `k` and `k = 0` strands | `closure_nil` = `unlink (replicate k true)`; up right, down left: counterclockwise; `k = 0`: empty | true | C02 |
| §2.8 lifts | identity; rotation by θ | `F = id`: constant; `F = x + θ`: derivative 1 > 0; reflections excluded | true | none |
| §2.10 sum | trefoil # trefoil; Hopf # unknot | `n₊` 3 + 3 = 6; components 1 + 1 − 1 = 1, 2 + 1 − 1 = 2 | true | C04 |
| §3.1 boundary | `K × [0, 1]`, slice `(time, link)` | ∂ = `−K₀ ⊔ K₁`; `L₀ ⊔ L₁` would need equal induced signs at both ends: impossible | true | none |
| §3.1 knot comparison | Tau Ceti `KnotCobordism` | orientable, not oriented, images only; README adds an orientation inducing `−K₀ ⊔ K₁` | matches | none |
| §3.2 ends | product cobordism | constant cylinders give a closed proper embedding; velocity 0 near heights 0, 1 | sound | none |
| §3.3 chart | inverse; south pole | `‖2y‖² + (‖y‖² − 1)² = (1 + ‖y‖²)²`; φ∘inverse = y; Dφ = ½·id; Mathlib numerator 2 | true | none |
| §3.3 orientation | basis `(−e₃, e₀, e₁, e₂)` | determinant (−1)·(−1) = +1: positive | true | none |
| Convention vs Jacobsson | Jac04 §3.1, p. 1219 | link vector `v` positive iff `(v, w)` oriented, `w` time: `(link, time)` | true | none |
| §3.4 movies | birth, then death | χ = 1 + 1 = 2: a sphere | true | C03 |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | GeometricTopology Layer 1 | §1.5 tubular neighbourhoods | yes | |
| 2.1 | GeometricTopology Layer 4 | §4.2 | yes | also owns realization (R03) |
| 2.2 | ConformalMapping Layer 5 | §5.3 Jordan curve theorem; `TauCeti.filledHull` | yes | |
| 2.4 | DifferentialGeometry Layer 3 | flows | yes | |
| 2.4 | GeometricTopology Layer 1 | §§1.1, 1.5 | yes | |
| 2.5 | DifferentialGeometry §§3.2, 3.3, 3.5 | maximal flow and escape, completeness, time-dependent flows | yes | |
| 2.5 | GeometricTopology Layer 1 | §1.5 | yes | §3.3 not cited (R02) |
| 2.6 | GeometricTopology Layer 4 | §4.2 | yes | |
| 2.9 | GeometricTopology Layer 4 | §4.2 diagram relation | yes | |
| 3.1 | GeometricTopology Layer 1 | §§1.1, 1.3 | yes | |
| 3.1 | DifferentialGeometry Layers 2, 5 | orientations; 5.1 outward-first boundary orientation | yes | |
| 3.2 | DifferentialGeometry §§3.2, 3.3, 3.5 | as above | yes | |
| 3.2 | GeometricTopology Layer 1 | §1.5 | yes | |
| 3.3 | DifferentialGeometry Layer 2 | orientations | yes | |

**Downstream use.**
- Downstream use: the relative labelled Reidemeister theorem (§2.6; KhovanovHomology's invariance under smooth ambient isotopy), 6 clauses:
  - realized plane diagram → §2.1;
  - spatial realization → GeometricTopology §4.2;
  - simultaneous smooth ambient isotopy → `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`;
  - fixed germs → §2.5 with Tau Ceti `exists_diffeotopy_apply_eq_of_forall_notMem`;
  - supported plane moves and words → §§2.6, 2.9, with `TauCeti.OrientedPDCode.ReidemeisterPath`;
  - component transports → `ReidemeisterPath.componentEquiv` and §2.3.
- Downstream use: the collared link cobordism category (§3.1; KhovanovHomology Layer 7, SurfacesInFourManifolds), 6 clauses:
  - links → `TauCeti.SmoothLinkEmbedding`;
  - embedded oriented surface → `TauCeti.IsSmoothEmbedding` and DifferentialGeometry Layer 2;
  - collars → GeometricTopology §1.1;
  - boundary orientation → DifferentialGeometry 5.1;
  - equivalence → `TauCeti.Diffeotopy` and §3.2;
  - composition → GeometricTopology §1.3.
- Downstream use: the local planar calculus (§1.8; Foams, EquivariantGlNLinkHomology), 3 clauses:
  - objects → §1.8;
  - diagrams → the open models of §1.6;
  - gluing and closure → §§1.6, 1.8, with `TauCeti.PDCode.resolveCrossing`.

**Counts.**
- Source locators checked against the text: 1 (Jacobsson §3.1, p. 1219). The other 3 are paywalled (below). The sampled targets 1.1–1.9, 2.1, 2.3, 2.7, 2.8, 2.10, 3.2–3.4 cite Tau Ceti declarations, not sources; those declarations were opened.
- Library declarations opened: about 55 Tau Ceti and 4 Mathlib. Key ones (Tau Ceti unless marked):
  - `Path.lean` 56/133/154 and `Reidemeister/Component.lean` 54/134;
  - `Equivalence.lean` 95/131/184;
  - the 11 planarity lemmas, e.g. `ClaspInsertion/Planar.lean` 36 and `Reidemeister/Three/Planar.lean` 277;
  - `Saddle.lean` 39/79 and `Cobordism/Basic.lean` 157;
  - `SmoothIsotopy/Extension.lean` 96/156 and `BraidWord/PDCode.lean` 582;
  - Mathlib: `Sphere.lean` 90/336 and `Baire/Lemmas.lean` 167.
- Cross-roadmap citations resolved: 14 *Needs:* citations of 3 suppliers.
  - GeometricTopology §§1.1, 1.3, 1.5, 3.3, 4.1, 4.2, 4.2.3, 4.2.4, read at the head and checked on main.
  - DifferentialGeometry 3.2, 3.3, 3.5 and 5.1, at the head.
  - ConformalMapping 5.3, on main.
  - Consumer mentions: KnottedSurfaceMovies 4.2 and KhovanovHomology 7.5 at the head.
- Automatic checks: all passed, with a note on `import Mathlib`. The dependency check printed `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `check_sections.py --roadmap LinkDiagrams` reported 0 findings.
- Elaboration of `Suggested.lean` with `lake env lean`: only the `sorry` warning. The elaborated signature of `isPlanar_iff_of_reidemeisterEquiv` matches §1.9's statement. The probe proof of C01 elaborates.
- Moved text: diffing Layers 1 and 2 against KhovanovHomology §§1.1–1.8 and 8.1–8.8 on main shows only changed section references, as the description says.

Overlap check: I read the scope of KhovanovHomology (main and the head of #7143), KnottedSurfaceMovies (main, this head and #7143), SurfacesInFourManifolds (this head), OddKhovanovHomology, AnnularKhovanovHomology and EquivariantKhovanovHomology. Results:
- GeometricTopology §4.2 shares planarity preservation, plane realization and generic projections; owner GeometricTopology (R03).
- GeometricTopology §3.3 shares relative isotopy extension; owner GeometricTopology, with Tau Ceti (R02).
- The open Khovanov roadmaps only consume these objects; they still cite them by the old KhovanovHomology ids, which is the KhovanovHomology folder's matter.
- Nothing else is shared.

Source independence: compared 7 passages against 1 source text (Jac04) and 5 Tau Ceti docstrings. Nothing is shared beyond titles and declaration names. There are 4 locators in the body, one each for Golubitsky–Guillemin, Hirsch, Lickorish and Jacobsson, so no source has a dominant share. No layer follows a source's contents: the order is the Tau Ceti floor, then plane geometry, then cobordisms. The three textbooks could not be read.

Research link: Layer 3's collared link cobordisms and movies are the setting of the functoriality of Khovanov homology under link cobordisms (Jacobsson 2004, Definition 5 and Theorem 2, read in the arXiv text), which KhovanovHomology Layer 7 builds on them. §2.6 is a relative, labelled form of Reidemeister's theorem (Lickorish 1997, Ch. 1, per the README).

Scope: mainstream mathematics — knot diagrams and link cobordisms, stated in Lickorish, An Introduction to Knot Theory (Springer GTM 175, 1997), Hirsch, Differential Topology (Springer GTM 33, 1976), Golubitsky–Guillemin (Springer GTM 14, 1973) and Jacobsson, Algebr. Geom. Topol. 4 (2004); DOI prefix 10.1007 checked for Hirsch and Golubitsky–Guillemin, AGT from the arXiv running head.

## Not verifiable

- Lickorish, *An Introduction to Knot Theory*, Ch. 1 (§2.6): Springer GTM, paywalled. The sources service resolved only a paywalled page; recorded as uncertified.
- Hirsch, *Differential Topology*, Ch. 8 §1, Thms 1.3–1.4 (§2.5): DOI 10.1007/978-1-4684-9449-5, paywalled; uncertified. Tau Ceti's `exists_diffeotopy_apply_eq` cites the same theorem.
- Golubitsky–Guillemin, *Stable Mappings and Their Singularities*, §II.4, Thm 4.13 (§2.4): DOI 10.1007/978-1-4615-7904-5, paywalled; uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: three of the four source locators (Lickorish Ch. 1, Hirsch Ch. 8, Golubitsky–Guillemin §II.4) point into paywalled Springer texts. The wording and arrangement checks were not made against them.
