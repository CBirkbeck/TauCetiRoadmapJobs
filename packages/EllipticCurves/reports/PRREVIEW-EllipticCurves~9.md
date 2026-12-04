# Review of EllipticCurves (pull request #2483 at 5e4170e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines of `README.md` changed since `24f952d`, and of the pull request's title and description against this head. Both small corrections of the previous review are repaired, and the repair is correct against the pinned Tau Ceti: the isogeny structure, its coordinate pullback and the hypothesis-free pointedness criterion are as Conventions now states them. No finding; three small corrections, all to sentences of the description, and two format notes on untouched text, none blocking. The licence question and the unreadable main source remain for the human reviewers.

## C01 — The description says pull-request numbers are gone, but the README still carries four

Under "Smaller corrections" the description says "Pull-request numbers and to-do wording are gone". At this head `README.md` links mathlib pull requests #25991 (Conventions, line 96), #13782 (Layer 0.5, line 378, and the provenance section, line 2398), #25983 and #35151 (Scope and ownership, lines 2050 and 2052). What the revision removed is the one other number of the README on `main`, #1088 of the quadratic-twist port (Layer 5 and the provenance entry), now cited by its revision alone. A sentence that would be right: "The pull-request number of the quadratic-twist port gives way to its revision; the links to four open mathlib pull requests stay. To-do wording is gone."

## C02 — The description counts three suppliers; Layer 7 names a fourth

The summary block lists "the three suppliers" among what the roadmap keeps, and the Shape paragraph gives them as Mathlib, Tau Ceti and AlgebraicCurves. Layer 7, on `main` and at this head (lines 1646 and 1760), has its continuous Galois cohomology "supplied by ProfiniteCohomology Layers 2, 3, 4 and 10". The claim that the suppliers are unchanged is true; the count is not. "the suppliers (Mathlib, Tau Ceti, AlgebraicCurves, and ProfiniteCohomology for Layer 7)" would be right.

## C03 — The description does not name one of the four headings it removes

The Shape paragraph accounts for "Standing conventions" (renamed), "What is missing (build here)" (replaced) and "Ordering" (spread over the layers), but not for "## What Mathlib already has (consume)", which the head also lacks; its content is now under "Exact supplier contracts", "From Mathlib". Adding "(from Mathlib, which takes over the former section 'What Mathlib already has (consume)', …)" to the sentence on the supplier contracts would complete it. No roadmap on `main` links to that heading.

## N01 — Untouched text: `README.md`, Layer 1, the hom-group item (line 439)

Carried from the previous review: the trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, against the rule of Layer 3's Examples that the trace is `a_q`, never `a₃`, a Weierstrass coefficient. True in both readings; `a_3` would remove the ambiguity.

## N02 — Untouched text: the supplier contracts have no subsection for ProfiniteCohomology

Layer 7 consumes ProfiniteCohomology Layers 2, 3, 4 and 10, but "Exact supplier contracts" has subsections for Mathlib, Tau Ceti and AlgebraicCurves only. A `### From TauCetiRoadmap.ProfiniteCohomology` subsection listing those four layers would make the section complete.

## Previous findings

The previous review (of `24f952d`) had no finding; its two small corrections and its format note:

- C01 — repaired: Conventions (lines 100–105) defines the structure `TauCeti.Isogeny` with `pullback`, a `K`-algebra map `W₂.CoordinateRing →ₐ[K] W₁.FunctionField`, and `mapsInfinity`; Layer 1 (line 326) and the provenance entry (line 2377) point to §Conventions.
- C02 — repaired: the description's Shape paragraph now says the opening exposition and its Lean block give way to the summary, and that Scope and ownership and the supplier contracts stand after the layers.
- N01 — not repaired: line 439 still reads `a₃ = 0`; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: the isogeny structure (lines 100–105) | pin `Isogeny/Basic.lean`: `CoordinatePullback`, `MapsInfinity`, `Isogeny`; identity; negation; Frobenius; a constant map | pin: `W₂.CoordinateRing →ₐ[F] W₁.FunctionField`, fields `pullback`, `mapsInfinity`, only `[Field F]`. Identity, negation: image is the coordinate ring, integral. Frobenius: `x` root of `T^q − x^q`. Constant `(x, y) ↦ (a, b)`: `x₁` transcendental over `K`, fails | definition as the pin; zero-like map excluded | none |
| "`φ(O₁) = O₂` … no ellipticity or normality hypothesis" (lines 104–105, 2377) | pin `Isogeny/InfinityPlace.lean`: `mapsInfinity_iff_one_lt_infinityPlace`, `mapsInfinity_iff_isEquiv_comap_infinityPlace` | both under `variable {F} [Field F] {W₁ W₂ : WeierstrassCurve.Affine F}` alone; first for every coordinate pullback, second for every function-field embedding | hypothesis-free as stated | none |
| Layer 1, the isogeny type (lines 324–330) | pin `Isogeny/Degree.lean` | `degree` is a `ℕ`; `degree_pos : 0 < φ.degree`; `finiteDimensional` used as `φ.finiteDimensional` in `Isogeny/Kernel.lean` | names resolve; `deg φ ≥ 1` as stated | none |
| The four declarations of `Suggested.lean` | elaboration at this head | four `sorry` warnings (lines 44, 66, 85, 98), nothing else; file unchanged since `24f952d` | elaborates | none |

The rows for the statements the change does not touch stand as in the previous review, of `24f952d`.

- Library declarations opened at the pin: Tau Ceti `Isogeny/Basic.lean` (`CoordinatePullback`, `CoordinatePullback.MapsInfinity`, `Isogeny`), `Isogeny/InfinityPlace.lean` (the two pointedness criteria), `Isogeny/Degree.lean` (`degree`, `degree_pos`, `finiteDimensional_functionField`).
- Source locators checked against a text: none in the changed passages; the seeded sample (No schemes, Out of scope, Complex uniformisation, Already in Tau Ceti, Pinned sources) falls outside them and stands as in the previous review.
- Cross-roadmap citations: the changed passages add none; the citation resolver finds no unresolved citation or Lean name at this head.
- The record: 12 layers at the merge base, 12 at the head, none removed or retitled; the change since `24f952d` touches no layer heading or item.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed. No file outside the folder changes.
- Description against the head and the base: four Tau Ceti imports, no definition (true); eleven `sorry`-bodied definitions on `main` (counted: 11); 12 layers each with Examples and Dependencies (12 and 12); no "stretch" label (none); the `𝔽₄` Weil-pairing value as in line 692; wrong only as C01–C03 say.

Overlap check: as in the previous review, read HeightsRationalPointsAndObstructions, RationalTwoTorsionTwoConverse, AbelianVarietiesOverFiniteFields, CyclicCoverDescent (open), EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods (main); the change adds no object; nothing shared; places and the fundamental identity: AlgebraicCurves owns.

Source independence: changed passages only: 3 passages compared with the pinned Tau Ceti docstrings of `Isogeny/Basic.lean` and `Isogeny/InfinityPlace.lean` (no cited source bears on them), none shared beyond the declaration names; largest share AEC, about 51 of 70 locators, text not read; no layer added, removed or reordered, so the contents were not compared.

Research link: `Suggested.lean` states Tate's uniformisation over a complete non-archimedean field (Tate 1995; Roquette 1970), Cassels' isogeny invariance of the Birch–Swinnerton-Dyer quotient (Cassels 1965; Milne 2006) and the classical Nagell–Lutz bound; Layer 8 follows Balakrishnan–Ho–Kaplan–Spicer–Stein–Weigandt (2016). Rests on MilneADT I.7.1, I.7.3, BHKSSW §§1, 2.1 and the README's references.

## Not verifiable

- AEC and ATAEC (Silverman), cited by most locators: not in the sources cache; the changed passages cite neither.
- The other items the previous review could not verify (Tate 1995, Roquette 1970, the LMFDB labels of Layer 4's Examples, the branches of the pinned revisions) are untouched and stand as there.

## Source issues

- none

## For the human reviewers

- Scope: the layer headings of Layers 1 to 7, and two section comments of `Suggested.lean`, carry AEC chapter numbers; the titles name the mathematics, the headings are those of `main`, and other roadmaps link to five of them.
- Licence: the provenance section (`README.md`, entry for Layers 0–1) takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision or stated licence; the same structure is in the pinned Tau Ceti (`Isogeny/Basic.lean`).
- Not tested: AEC holds about 51 of 70 locators and could not be read; the wording and contents comparisons were not made against its text.
