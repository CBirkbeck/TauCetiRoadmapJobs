# Review of IndexTheory (pull request #5314 at 1b86216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `8671a3a`. I checked each of the five places where the change replaces the gap `smooth-surface-classification` with a citation of GeometricTopology §1.7: §1.7 is on `main`, unchanged here, and states what §7.4 uses (a unique standard model for each compact connected smooth surface, and `rank H₁(F; ℚ) = 2g` for closed orientable F), so with X and Σ oriented it gives the diffeomorphism `X → Σ`. I also ran the dependency check, the build and a layer-by-layer comparison with the merge base, and all three are clean. Accepted, with two small corrections and two format notes, none blocking: one asks the description to set an order against four open pull requests that rewrite the same *Needs:* line, the other three concern untouched text, and nothing is left for a human to decide.

## C01 — The description sets no merge order against four open pull requests that rewrite the §7.4 *Needs:* line

Whoever merges second will meet a conflict that the description does not anticipate. Open pull requests #4186, #4189, #4349 and #4396 each change line 1353 of the merge-base README, the *Needs:* line of §7.4 that this pull request rewrites. They replace "SmoothBundlesConnections B6" with "Layer 6". The merge-order block orders only #4355 and #4628 for `IndexTheory`. The note on other open pull requests names #4172, #4355, #4628 and #4629. Neither mentions the other four. A sentence added to that note would cover it: "#4186, #4189, #4349 and #4396 also edit the *Needs:* line of IndexTheory §7.4; whichever merges second gets `main` merged in."

## C02 — Untouched text: README §3.4 (lines 690 and 707) and the supplier contracts (lines 1694 and 1722–1725) still declare `gap:banach-gfinite-density`, but CompactGroupsPartII §2.1 on `main` already states the density

An implementer of §3.4 is sent to CompactGroups for a theorem that, by its own scope (CompactGroups README lines 815–821), it does not state. CompactGroupsPartII §2.1 (`gFiniteSubmodule_dense`) is on `main` at the merge base. Its hypotheses are those of the contract: a compact Hausdorff group, a complete complex normed space, continuous linear automorphisms with continuous orbit maps, and G-finite meaning a finite-dimensional orbit span. CompactGroupsPartII cites neither IndexTheory nor any roadmap that consumes it, so citing it creates no cycle. The repair would cite CompactGroupsPartII §2.1 in place of the token in §3.4's route and *Needs:* line and in the TopologicalKTheory contract. The "What CompactGroups must provide" sentence would become a citation of the same section under From TauCetiRoadmap.RepresentationTheory. This is a gap inherited from `main`, not one the change introduces.

## N01 — Untouched text: the From Mathlib contract (lines 1583–1591) omits four of the names §1.6 consumes

`ZerothHomotopy`, `Joined.mul`, `ContinuousLinearMap.IsFredholm.id` and `ContinuousLinearMap.IsFredholm.comp` appear in §1.6's *Needs:* line (lines 379–381) but not in the contract. One added bullet would make the two lists agree.

## N02 — Untouched text: the monoid isomorphism of §1.6 (lines 348–356) carries no locator

The bijection two paragraphs above cites Freed, display (3.13) (line 318). A locator at "descends to an isomorphism of monoids" would let a reader check the group statement as well.

## Previous findings

The previous review of this folder (pull request #3170, head `9552dbc`) had no finding. Its two format notes were not repaired, and both lie in text this change neither touches nor affects:

- N01, on the From Mathlib contract: lines 1583–1591 unchanged. Carried as N01 above.
- N02, on the §1.6 isomorphism without a locator: lines 348–356 unchanged. Carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.4, line 1324: §1.7 gives a diffeomorphism `X → Σ` when both have `b₁ = 2g` | g = 2: X = `T² # T²`, Σ: `y² = x⁶ − 1`; g = 0: `ℂP¹` | X: χ = 0 + 0 − 2 = −2, b₁ = 2 + 2 = 4. Σ: `h^(1,0)` = 2, b₁ = 4. Both have model genus `(2 − χ)/2` = 2. g = 0: b₁ = 0, model `S²` | holds | none |
| Same, negative control on orientability | closed non-orientable surface with k = 5 crosscaps | `rank H₁(;ℚ)` = k − 1 = 4 = b₁ of genus 2, yet χ = −3 ≠ −2. X and Σ are oriented by their atlases (lines 1322–1323) | hypothesis present | none |
| Contract, lines 1709–1714: exactly one standard model | orientable (g, b), non-orientable (k ≥ 1, b) | χ = 2 − 2g − b and 2 − k − b. Allowing k = 0 would list `S²` twice (χ = 2). Annulus versus Möbius band: both χ = 0 and rank 1, separated by orientability | holds with k ≥ 1 | none |
| Contract: `rank H₁(F; ℚ) = 2g` for closed orientable F | `S²`, `T²`, genus 3; annulus | 0, 2, 6. The annulus (g = 0, b = 2) has rank 1 ≠ 0, so closedness is needed and is stated | holds | none |
| `normPath_iff_index_eq` (unchanged) | `E = F = ℓ²(ℕ)`; `E = ℂ²`, `F = ℂ` | ind 1 = 0, ind S = −1, so no path. On `ℂ² → ℂ` every map has index 1 (zero map: 2 − 1), and the locus is convex | holds | none |
| `exists_index_eq` (unchanged) | n = −3, 2 on `ℓ²(ℕ)`; `E = F = ℂ` | `S³`: kernel 0, cokernel 3, index −3. `(S*)²`: index 2. On ℂ every endomorphism has index 0, so infinite dimension is needed | holds | none |
| CompactGroupsPartII §2.1 against the gap contract (C02) | U(1) rotating `C(S¹)`; U(1) rotating `L^∞(S¹)` | `C(S¹)`: G-finite vectors are trigonometric polynomials, dense (Fejér). `L^∞`: the orbit of `1_[0,π]` jumps by 1 in norm and the closure is `C(S¹)` ≠ `L^∞`. Both texts assume continuous orbits | hypotheses match | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.4, third proof (line 1324) | GeometricTopology §1.7 | yes, on `main` and at this head, text identical (its README lines 713–763) | yes: unique standard model; `rank H₁(F;ℚ) = 2g` for closed orientable F | orientability supplied by §7.4 |
| §7.4 *Needs:* (lines 1352–1353) | GeometricTopology Layer 1, including §1.7 | yes | yes: gluing (§1.3), connected sum (§1.4), classification (§1.7) | |
| §7.4 *Needs:* | ComplexKahlerGeometry K5 and K7 | yes (Layer 5; K7.7 at its line 2966) | yes: Serre duality; `b₁ = 2g`, `H²(Σ;ℤ) ≃ ℤ` | items unchanged on the changed line |
| §7.4 *Needs:* | CharacteristicClasses C1.4–C1.6 and C4 | yes (§§1.4, 1.5, 1.6; C4.1–C4.3) | yes: smoothing, `ℂP¹` normalisation, line classification, curvature comparison | items unchanged |
| §7.4 *Needs:* | SmoothBundlesConnections B6 | yes (Layer 6, B6.2 first Chern class) | yes | item unchanged |
| Layer 7 Dependencies (lines 1412–1414) | GeometricTopology Layer 1, including §1.7 | yes | yes | |
| Scope and ownership (line 1564) | GeometricTopology §1.7 | yes | yes | sole owner: the open-heads search for the phrase hits only GeometricTopology |
| From TauCetiRoadmap.GeometricTopology (lines 1709–1714) | GeometricTopology §1.7 | yes | yes: the paragraph restates §1.7's classification and rank formula correctly | |

- Downstream use: §7.4's diffeomorphism `f : X → Σ`, 4 clauses: X closed, connected and oriented → §7.4 (glued holomorphic atlas, GeometricTopology §§1.3–1.4); `b₁(X) = 2g` → §7.4's Mayer–Vietoris additivity; `b₁(Σ) = 2g` → ComplexKahlerGeometry K7.7; classification and `rank H₁ = 2g` → GeometricTopology §1.7.
- Source locators checked against the text: 0. The changed passages carry no locator, and §7.4, the one sampled target the change touches, has none. The README flags no locator as unverified.
- Library declarations: the change names none. `#check @` of the three declarations of `Suggested.lean` elaborates to the recorded types, with every binder of the README statements; no type changed.
- Cross-roadmap citations resolved: the eight rows above, plus CompactGroupsPartII §2.1 (C02). The one unresolved lead, PseudodifferentialOperators "P4.2" (line 431, untouched), is §4.2 of its Layer 4 (P4), which holds the square partitions (its line 834) and the continuous symbol lift.
- Automatic checks: all pass; one gap inherited from `main` (C02). Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. GeometricTopology lists IndexTheory among the consumers of its Layer 1 and cites nothing of it.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry`, at lines 52 and 64. The change touches no Lean file, so the padding probe has nothing new to test.
- Merge base against head: 8 layers on both sides, none removed, retitled or added; no heading or Lean declaration removed; `gap:smooth-surface-classification` occurs nowhere at the head. The diff outside the ten folders the pull request owns is empty.
- Pull request text: "1 of a section that `main` already had (IndexTheory `gap:smooth-surface-classification`, on GeometricTopology §1.7)" and "Every cited roadmap is on `main`" agree with the head. The order against other pull requests is incomplete (C01).

Overlap check: read PseudodifferentialOperators, TopologicalKTheory and OperatorKTheory (on `main`), and PseudodifferentialOperators at the open heads #4186, #4189, #4349, #4355 and #4396; the list by results and headings is empty. Nothing is shared: the one object the change touches, the smooth classification of compact surfaces, is owned by GeometricTopology §1.7 alone. No open pull request drops an id this README cites.

Source independence: changed passages only; 3 passages compared (the §7.4 sentence, the scope bullet, the GeometricTopology contract paragraph) with 0 sources, since they carry no source locator; they restate GeometricTopology §1.7, a roadmap of this repository. Largest share: Atiyah–Singer I, about 15 citations, against 10 for Freed. Arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap proves the Atiyah–Singer index theorem (Atiyah and Singer, 1968), its cohomological formulas and the Atiyah–Bott holomorphic Lefschetz formula (1968). The changed §7.4 is Riemann–Roch for compact Riemann surfaces as an instance of the index formula. TangentialBordism, SeibergWittenTheory and K3Surfaces consume Layer 7. This rests on the README's overview, its References and its Downstream consumers.

## Not verifiable

- The fourteen sampled targets other than §7.4 (1.1, 1.4, 1.6, 2.1, 2.2, 3.1, 3.4, 4.3, 6.2, 6.3, 7.3, 7.5, 8.2, 8.3) lie in text the change neither touches nor affects. In a review of the change, their locators were not opened.

## Source issues

- none

## For the human reviewers

- none
