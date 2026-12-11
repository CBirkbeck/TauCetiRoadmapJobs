# Review of IndexTheory (pull request #5314 at 963e02f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `8671a3a`. The folder's text is the one the previous review read (no line of it changed since `1b86216`), so I checked again, at this head and against `main` as it is now, the five places where the gap `smooth-surface-classification` becomes a citation of GeometricTopology §1.7: §1.7 is on `main`, identical at this head, and states what §7.4 uses (exactly one standard model for each compact connected smooth surface, and `rank H₁(F; ℚ) = 2g` for closed orientable F). The dependency check, the build and the layer-by-layer comparison with the merge base are clean, and the description now sets the order against the other pull requests that edit this README. Accepted, with one small correction and two format notes, all three about untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: README §3.4 (lines 690 and 707) and the supplier contracts (lines 1694 and 1722–1725) still declare `gap:banach-gfinite-density`, but CompactGroupsPartII §2.1 on `main` already states the density

An implementer of §3.4 is sent to CompactGroups for a theorem that CompactGroups does not state, while CompactGroupsPartII §2.1 ("G-finite vectors in Banach representations", `gFiniteSubmodule_dense`) is on `main` with the hypotheses of the contract: a compact Hausdorff group, a complete complex normed space, continuous linear automorphisms with continuous orbit maps, G-finite meaning a finite-dimensional orbit span. CompactGroupsPartII does not cite IndexTheory, so the citation creates no cycle. The repair, for a separate pull request, would cite CompactGroupsPartII §2.1 in place of the token in §3.4's route and *Needs:* line and in the TopologicalKTheory contract, and turn the "What CompactGroups must provide" sentence into a citation of that section under From TauCetiRoadmap.RepresentationTheory. The gap is inherited from `main`; the change does not introduce it.

## N01 — Untouched text: the From Mathlib contract (from line 1583) omits four of the names §1.6 consumes

`ZerothHomotopy`, `Joined.mul`, `ContinuousLinearMap.IsFredholm.id` and `ContinuousLinearMap.IsFredholm.comp` appear in §1.6's *Needs:* line (lines 379–381) but not in the contract. One added bullet would make the two lists agree.

## N02 — Untouched text: the monoid isomorphism of §1.6 (lines 348–356) carries no locator

The bijection above it cites Freed, display (3.13). A locator at "descends to an isomorphism of monoids" would let a reader check the group statement as well.

## Previous findings

The previous review of this folder (at `1b86216`) had no finding. Its remarks:

- C01, "The description sets no merge order against four open pull requests that rewrite the §7.4 *Needs:* line": repaired. The description now says "#4186, #4189, #4349 and #4396 contain #4355's commits and conflict with this pull request in the same four READMEs as #4355 (… and IndexTheory); they are rebased onto this pull request as #4355 is."
- C02, the inherited gap `banach-gfinite-density`: not repaired; lines 690, 707, 1694 and 1723 are unchanged and the change does not affect them. Carried as C01 above.
- N01, the From Mathlib contract: not repaired, untouched. Carried as N01.
- N02, the §1.6 isomorphism without a locator: not repaired, untouched. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.4, line 1324: §1.7 gives a diffeomorphism `X → Σ` when both are closed, connected, oriented with `b₁ = 2g` | g = 2: X = `T² # T²`, Σ: `y² = x⁶ − 1`; g = 0: `ℂP¹`; g = 1 | X: χ = 0 + 0 − 2 = −2, b₁ = 4; Σ: `h^(1,0)` = 2, b₁ = 4; model genus `(2 − χ)/2` = 2. g = 0: b₁ = 0, `S²`. g = 1: b₁ = 2, `T²` | holds | none |
| Same, negative control on orientability | closed non-orientable surface, k = 5 crosscaps | `rank H₁(;ℚ)` = k − 1 = 4, equal to b₁ of genus 2, but χ = 2 − 5 = −3 ≠ −2; X and Σ are oriented by their atlases (lines 1322–1323) | hypothesis present | none |
| Contract, lines 1711–1714: exactly one standard model | orientable (g, b); non-orientable (k ≥ 1, b) | χ = 2 − 2g − b and 2 − k − b; k = 0 would list `S²` twice (χ = 2); annulus and Möbius band both have χ = 0, rank 1, split by orientability (b = 2 against b = 1 as well) | holds with k ≥ 1 | none |
| Contract: `rank H₁(F; ℚ) = 2g` for closed orientable F | `S²`, `T²`, genus 3; annulus; once-holed torus | 0, 2, 6; annulus (g = 0, b = 2): rank 1 ≠ 0; once-holed torus: 2g + b − 1 = 2; closedness is needed for `2g` in general and is stated | holds | none |
| `normPath_iff_index_eq` (unchanged) | `E = F = ℓ²(ℕ)`; `E = ℂ²`, `F = ℂ` | ind 1 = 0, ind S = −1: no path. On `ℂ² → ℂ` every map has index 2 − 1 = 1 and the locus is convex | holds | none |
| `exists_index_eq` (unchanged) | n = −3, 2 on `ℓ²(ℕ)`; `E = F = ℂ` | `S³`: kernel 0, cokernel 3, index −3; `(S*)²`: index 2; on ℂ every endomorphism has index 0, so infinite dimension is needed and is assumed | holds | none |
| CompactGroupsPartII §2.1 against the gap contract (C01) | U(1) rotating `C(S¹)`; U(1) rotating `L^∞(S¹)` | `C(S¹)`: G-finite vectors are trigonometric polynomials, dense (Fejér). `L^∞`: orbit of `1_[0,π]` is at distance 1 from itself rotated, closure of G-finite vectors is `C(S¹)` ≠ `L^∞`; both texts assume continuous orbits | hypotheses match | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.4, third proof (line 1324) | GeometricTopology §1.7 | yes, on `main` and at this head, the unit's text identical | yes: unique standard model; `rank H₁(F;ℚ) = 2g` for closed F | orientability supplied by §7.4 |
| §7.4 *Needs:* (lines 1352–1353) | GeometricTopology Layer 1, including §1.7 | yes | yes: gluing (§1.3), connected sum (§1.4), classification (§1.7) | |
| §7.4 *Needs:* | ComplexKahlerGeometry K5 and K7 | yes | yes: Serre duality; `b₁ = 2g` (its line 2970) | items unchanged on the changed line |
| §7.4 *Needs:* | CharacteristicClasses C1.4–C1.6 and C4 | yes | yes | items unchanged |
| §7.4 *Needs:* | SmoothBundlesConnections B6 | yes | yes | item unchanged |
| Layer 7 Dependencies (lines 1412–1414) | GeometricTopology Layer 1, including §1.7 | yes | yes | |
| Scope and ownership (line 1564) | GeometricTopology §1.7 | yes | yes | sole owner of the classification |
| From TauCetiRoadmap.GeometricTopology (lines 1709–1714) | GeometricTopology §1.7 | yes | yes: the paragraph restates §1.7's classification and rank formula correctly | |

- Downstream use: §7.4's diffeomorphism `f : X → Σ`, 4 clauses: X closed, connected and oriented → §7.4 (glued holomorphic atlas, GeometricTopology §§1.3–1.4); `b₁(X) = 2g` → §7.4's Mayer–Vietoris additivity; `b₁(Σ) = 2g` → ComplexKahlerGeometry K7; classification and `rank H₁ = 2g` → GeometricTopology §1.7.
- Source locators checked against the text: 0. The changed passages carry no locator; none of the fifteen sampled targets lies in changed or affected text; the README flags no locator as unverified.
- Library declarations: the change names none. The elaborated types of the three declarations of `Suggested.lean` carry every binder of the README statements (two inner-product spaces, both complete; the isometry and infinite dimension for the existence statement).
- Cross-roadmap citations resolved: the eight rows above, plus CompactGroupsPartII §2.1 (C01). The one unresolved lead, PseudodifferentialOperators "P4.2" (line 431, untouched), is §4.2 of its Layer 4 (P4), which holds the square partitions.
- Automatic checks: all pass; one gap inherited from `main` (C01). Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. GeometricTopology names IndexTheory only among its consumers.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry`, at lines 52 and 64. The change touches no Lean file, so the one-tactic probe has nothing new to test.
- Merge base against head: 8 layers on both sides, none removed, retitled or added; no heading or Lean declaration removed; `gap:smooth-surface-classification` occurs nowhere in the folder at the head. The diff outside the ten folders the pull request owns is empty. No line of the folder changed since the previously reviewed head.
- Pull request text: "1 of a section that `main` already had (IndexTheory `gap:smooth-surface-classification`, on GeometricTopology §1.7)" and "Every cited roadmap is on `main`" agree with the head; the shared-folder order for `IndexTheory` and the note on #4186, #4189, #4349, #4396 and #4629 cover every open pull request that edits this README.

Overlap check: read PseudodifferentialOperators, TopologicalKTheory and OperatorKTheory (on `main`); the open copies of PseudodifferentialOperators are in tree-wide pull requests, and the list by results and headings is empty. Nothing shared: the one object the change touches, the smooth classification of compact surfaces, is owned by GeometricTopology §1.7 alone. No open pull request drops an id this README cites.

Source independence: changed passages only; 3 passages compared (the §7.4 sentence, the scope bullet, the GeometricTopology contract paragraph) with 0 sources, since they carry no source locator and restate GeometricTopology §1.7, a roadmap of this repository; largest share of the README's locators Atiyah–Singer I; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap proves the Atiyah–Singer index theorem (Atiyah and Singer, 1968), its cohomological formulas and the Atiyah–Bott holomorphic Lefschetz formula (1968); the changed §7.4 is Riemann–Roch for compact Riemann surfaces as an instance of the index formula. Rests on the README's overview and References.

## Not verifiable

- The fifteen sampled targets (2.6, 3.3, 3.5, 4.1, 4.4, 5.1, 5.2, 5.5, 6.3, 7.1, 7.2, 7.3, 7.6, 8.2, 8.4) lie in text the change neither touches nor affects; in a review of the change their locators were not opened.

## Source issues

- none

## For the human reviewers

- none
