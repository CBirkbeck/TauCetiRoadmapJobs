# Review of AlgebraicModuliForArithmeticGeometry (pull request #10449 at 2d3114d)
**Verdict:** accepted

**Summary.** Accepted: the 25-line update repairs all four previous small corrections, with no new blocking finding. There are no small corrections and one carried format note about untouched text, for a separate pull request. No question requires a human decision beyond final approval.

## N01 — Untouched text: README, Exact supplier contracts, line 10745 names an older pin

In `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md`, “pinned commit `2fd255d9`” differs from `lake-manifest.json`'s `9843f4fa`. This unchanged heading belongs to a separate pull request; update its pin label there.

## Previous findings

The previous report had no P1 or P2 findings. Its four small corrections and format note are accounted for here:

- C01 — repaired: README §1.1, lines 149–151 names the finite-type projectivity instance; the description also records projectivity as supplied.
- C02 — repaired: `Suggested.lean`, lines 22–27 names the supplied projective bundle, twists, classifying maps and relative very ampleness; coherent Grassmannians and Hilbert polynomials remain named as missing carriers.
- C03 — repaired: the ownership paragraph, lines 10622–10625 again includes the projective bundle itself; the description records both ownership and the layer-guide change.
- C04 — repaired: README §1.1, lines 177–181 names the sectionwise multiplication, associativity, commutativity and unit laws, distinguishing these from coherence diagrams.
- N01 — not repaired: the unchanged supplier heading still names `2fd255d9`; carried above as a format note about untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §1.1 projectivity for finite-type E | E = 0, O, O² over Spec k | P(E) = ∅, Spec k, P¹; each embeds in itself by identity, with identity followed by π equal to π. | Matches the instance; none. |
| §1.1 tensor comparison is multiplication | P¹ over ℚ, chart X ≠ 0; s = 2X, t = 3/X | Image of s ⊗ t = 6; sectionwise product = 6 in O(0). | Same comparison, including negative twists; none. |
| §1.1 associativity | Same chart; degrees 1, −1, 0; coefficients 2, 3, 5 | (2·3)·5 = 30 = 2·(3·5); both resulting degrees are 0. | Equality includes the degree transport; none. |
| §1.1 commutativity | Same chart; degrees 1, −1; coefficients 2, 3 | 3·2 = 6 = 2·3; both degrees 0, with no graded minus sign. | Matches the cited law; none. |
| §1.1 unit | Same chart; a = 1, t = 3/X | Image of 1 multiplied by 3/X = 3/X; scalar action 1·(3/X) = 3/X. | Matches the unit law; none. |
| Ownership and docstring: projective bundle, twists, classifying maps | E = L invertible; identity quotient; E = 0 on nonempty T | P(L) ≅ S, O(1) = L, classifying section = rankOne⁻¹; zero quotient is not epi, P(0) = ∅. | Native carriers agree with the retained target; none. |
| Docstring: relative very ampleness supplied | O(1) on P(E); identity immersion | i = id gives i ≫ π = π and i*O(1) ≅ O(1); both defining conditions hold. | Native predicate exists; none. |

Rows for untouched statements stand as in the previous review of `3e83abc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | SchemeAndStackFoundations §0.3 | yes, main | yes | Relative Proj of arbitrary graded quasi-coherent algebras; README line 294. |
| §1.1 | SchemeAndStackFoundations §5.4 | yes, main | yes | Locally free dual convention and its comparison; README line 9938. |
| §1.1 | StableReduction Layer 2 | yes, main | yes | §2.5 supplies relative Proj and line-bundle operations; README line 477. |
| §1.1 | AlgebraicVectorBundles L0C | yes, main | yes | Legacy locator mapped to Layer 3; polynomial operations and pinned graded symmetric algebra listed in supplier contracts. |
| §1.1 | ModularCurves §0.7 | yes, main | yes | Finite locally free relative Grassmannian and rank-one comparison; README line 733. |

- Library evidence: 8 declarations/instances read at Tau Ceti `9843f4fa`: `AlgebraicGeometry/Morphisms/Projective.lean:37,45`; `ProjectiveBundle/Basic.lean:76`, `Classifying.lean:163`, `VeryAmple.lean:73`, `TwistingSheaf.lean:90`; `RelativeProj/TwistingSheaf/TensorProduct.lean:244,258`, `Unit.lean:184` (paths under `TauCeti/`; the class is additional context). The changed wording describes these native definitions and laws accurately.
- Sources/sample: no new literary locator; none of the seeded targets is changed or made wrong by this update. No Lean declaration changes, so no new one-tactic or binder probe is required.
- Record/fingerprints: all 102 transitions are read as editorial; only §§1.1, 1.1a and 1.4 have their own README edits against the merge base. Comparing their full diff preserves statements and hypotheses; the other transitions come from opening material.
- Scope of edits: no layer or numbered item added, removed or retitled; no change outside this folder and its own fingerprint record. `core = true` is present.
- Pull-request text: now describes the projectivity instance, sectionwise laws, retained ownership, layer guide and module-docstring-only Lean edit; no contradiction found.
- Automatic checks: the worker reports every check passed, including targeted build and supplier-gap check. Independent Lean elaboration passed with exactly ten `sorry` warnings; declarations after the module docstring are byte-for-byte unchanged.
- Independent dependency check: `depcheck: 165 roadmaps, 1145 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero scopes; relative Proj and the locally free dual-convention bundle remain SchemeAndStackFoundations' inputs, while this roadmap retains its existing arbitrary quasi-coherent quotient bundle. No ownership is transferred. The open-roadmap object search found the same existing ownership; no new target or id requires another owner. Earlier overlap observations stand; pre-existing merge conflicts were not recomputed.

Source independence: changed passages only; four changed prose passages compared with the pinned Tau Ceti definitions and module documentation, with no copied exposition found. No source locator is added; the newly named declarations all belong to that one library source. Arrangement not compared again: no layer is added, removed or reordered.

Research link: the roadmap supplies the representability tools of arithmetic moduli: Hilbert and Quot constructions via Castelnuovo–Mumford regularity (Nitsure 2005), rigidification and tame stacks (Abramovich–Olsson–Vistoli 2008), Artin approximation (Artin 1969). This rests on the README's Summary and References; I did not reopen the sources for this change.

Scope: mainstream mathematics — the change adds no section, target or source: it names library declarations for projective bundles and relative very ampleness (Stacks Project tags 01OA, 01VM, cited by the README and by the Tau Ceti files; EGA II §4.1). The Stacks locators were not reopened. No statement is the pull request author's own.

## Filed text

Filed text: none found.

## Not verifiable

- The external workflow run linked by the description was not opened; local elaboration and the worker's checks supply the build evidence.
- The earlier question about elaborating uniqueness of the classifying map was not retested; this update changes its documentation, not its retained target or Lean signatures.

## Source issues

- none

## For the human reviewers

- none
