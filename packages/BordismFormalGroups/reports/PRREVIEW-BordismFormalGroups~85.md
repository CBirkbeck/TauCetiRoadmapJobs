# Review of BordismFormalGroups (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** An incremental re-review of 89 changed lines since `22651bd`, all of which arrived with the merge of `main` (re-labelled supplier citations in the README, such as "G4" to "GeneralizedCohomology Layer 4" and "G3.4" to "§G3.4", two paragraph breaks, and the generated progress and status files); against `main` the folder's change is still six one-word replacements ("moment" to "momentum") in the README. Every re-labelled citation resolves to a section of GeneralizedCohomology that states what is used, the file elaborates and the dependency check is clean. No finding; four small corrections, all carried over from the previous review and none about lines this pull request wrote in this folder except the description's list of terms; no format note. One naming question is left to the human reviewers.

## C01 — Untouched text: the geometric instantiation of F6.7 that 6.7 places in ConvexityToric T2 is not stated there

In `TauCetiRoadmap/BordismFormalGroups/README.md`, the second paragraph of 6.7 (line 3683, "Construct the geometric instantiation in SymplecticGeometry/ConvexityToric T2 … Retain the full integral MU-module momentum-filtration application"), the overview (lines 137–140) and the last sentence of the downstream consumers (line 3736) say that ConvexityToric T2 instantiates the module-extension nullhomotopy. A reader who follows the pointer finds nothing: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/README.md` at this head names neither BordismFormalGroups nor F6.7 and has no MU-module statement. The pull request changed one word in each of these sentences and did not write the claim, so this is for a separate pull request: either ConvexityToric's Layer 2 gains the instantiation as a target with a `*Needs:*` line naming F6.7, or 6.7 says that the geometric instantiation is outside this roadmap and names what a consumer must supply (the stable-stratum cofibre, `j`, the diagonal Thom/Euler homotopy, the finite-piece decomposition of A).

## C02 — The description's list of derived terms omits the two that this folder renames

The description's sentence "The derived terms follow: momentum image, polytope, polygon, cone, cocycle, defect, equation, value, level, fibre, component and stratification, …" does not cover three of the six replacements here: "finite moment filtration" (README line 140), "moment-filtration application" (line 3688) and "moment-stratum extension nullhomotopy" (line 3666) become "momentum filtration", "momentum-filtration" and "momentum-stratum". A reader checking the rename against the list would take these for unintended. Adding "filtration" and "stratum" to the list makes it describe this folder.

## C03 — The pinned Tau Ceti proves the Lazard classification that `Suggested.lean` still states with `sorry`

`nonempty_formalGroupIso_iff_height_eq` (line 75 of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`) asks an implementer for nothing: `FormalGroup.height_eq_height_iff_nonempty_formalGroupIso` in `TauCeti/RingTheory/FormalGroup/Height/Classification.lean` at the pin is the same statement with the two sides exchanged. The README's item in 1.5 and the module docstring still present it as open, and the item carries no `*In Tau Ceti:*` line. The file is `main`'s, not this pull request's, so this is for a separate pull request: keep the item of 1.5 with its statement, add the line `` *In Tau Ceti:* `FormalGroup.height_eq_height_iff_nonempty_formalGroupIso` `` to it, and take the restatement out of `Suggested.lean`.

## C04 — The definition `IsStarIso` of `Suggested.lean` is the pinned `TauCeti.FormalGroupIso.IsStarIso`

The local predicate (line 101) has the same body as the class `TauCeti.FormalGroupIso.IsStarIso` of `TauCeti/RingTheory/FormalGroup/Deformation/StarIso.lean` at the pin (the forward series reduces along `π` to `X`). The Lubin–Tate headline can be stated on the library's predicate, so the local definition is not needed to make it statable; the universality itself stays open. Also inherited from `main` and for a separate pull request: import that module, state the headline with the library's predicate and drop the local definition.

## Previous findings

- none: the review of `22651bd` had no finding (R-numbered remark). Its four small corrections are not repaired (the passages, the Lean file and the description are unchanged) and are written again as C01 to C04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.5 route step: symmetric 2-cocycles of a height-h law modulo coboundaries (changed `*Needs:*` line cites "Layer 1's cocycle lemma") | h = 1; h = 2; source at its locator | h=1: dimension h−1 = 0, deformation ring W(k), no parameter; h=2: one class, one parameter t₁; Lubin–Tate Prop. 2.6 gives dimension h−1 with the derivative classes a basis | agrees with source | none |
| F1 classification (`nonempty_formalGroupIso_iff_height_eq`; changed paragraph of 1.5 concerns its route) | `F = G`; additive vs multiplicative law, p = 2 | identity iso, equal heights: true↔true; heights ⊤ vs 1, no iso: false↔false; pinned theorem is the same iff reversed | true; proved at the pin | C03 |
| 1.5 Check next to the changed sentence: X+Y+XY over ℤ_(p) is not p-typical | p = 2, logarithm log(1+X) | coefficient of X³ is 1/3 ≠ 0 at a non-power of 2; p-typical needs only X^(2^k) terms | Check true | none |
| Rename in this folder | every "moment" in README and Lean file | 6 occurrences, all "momentum"; `main` has the same 6 lines with "moment"; Lean file: 0 | complete | none |

The rows for the other statements stand as in the previous review, of `22651bd`.

Supplier citations of the changed sections (GeneralizedCohomology as on `main`, identical at this head):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GeneralizedCohomology Layer 4 | yes | yes: projective-bundle theorem, R/C/H orientations (4.5), quaternionic adapters (4.0) | |
| 2.1 | GeneralizedCohomology §G3.4 | yes | yes: Milnor exact sequence of a mapping telescope | |
| 2.2 | GeneralizedCohomology Layer 2 | yes | yes: cofiber triangles (2.4) | |
| 2.2 | GeneralizedCohomology §G2.7 | yes | yes: HA for every abelian A, so HF_p | |
| 2.2 | GeneralizedCohomology §G3.2 | yes | yes: representing levels, restriction tower and its Milnor sequence | |
| 2.3 | GeneralizedCohomology Layer 4, §G5.3–G5.4 | yes | yes: projective-bundle theorem; MU as a Thom ring spectrum | |
| 2.5 | GeneralizedCohomology Layer 4, §G3.4, §G5.3–G5.4 | yes | yes: real projective spaces and Euler classes; telescope Milnor sequence; MO as a Thom ring spectrum | |
| 4.1 | GeneralizedCohomology G2.5 | yes | yes: Σ∞/Ω∞ and the sphere/space comparison | |
| 5.4 | GeneralizedCohomology G3.1 | yes | yes: Brown representability on CW complexes | |
| 6.4 | GeneralizedCohomology Layer 4, §G5.1 | yes | yes: projective-bundle theorem; finite spectra and duality | |
| 6.5 | GeneralizedCohomology Layer 2, §G2.11 | yes | yes: simplicial model of spectra, projective diagram models; enriched and quasicategorical foundations (names F6.5 as consumer) | |
| 6.5 | GeneralizedCohomology §G3.4, §G3.8, §G3.9 | yes | yes: telescope Milnor sequence; homotopy limits with their Milnor sequence; derived p-completion as holim E/p^r | |
| 6.5 | GeneralizedCohomology §G4.3–G4.5, §G5.1, §G5.4 | yes | yes: Thom isomorphism, Euler classes, complex orientations; finite duality; MU | |
| 6.4 | RepresentationTheory SchurWeyl Layers 0, 2 and 5 | yes | yes: partitions, diagrams and tableaux with row and column groups (0); Young symmetrizers and essential idempotence (2); the symmetrizer scalar as the hook product (5.1) | SchurWeyl's consumer list names this roadmap for these layers |
| 6.6 | GeneralizedCohomology §G3.4, §G3.8, Layer 4, §G4.5, §G5.1, §G5.4, §G5.5, §G5.7 | yes | yes: telescope Milnor sequence; homotopy limits and their Milnor sequence; projective bundles, Thom isomorphism and complex orientations; finite duality; MU; the MU→Hℤ comparison and base change (5.5); torus actions, coherent module families and mapping spectra (5.7) | |
| 6.6 | RepresentationTheory CompactGroups Layers 1–2 | yes | yes: unitarizability (1.2), complete reducibility (2.2), Schur's lemma for continuous intertwiners (2.3); circle characters are in its worked example on the circle and Fourier series | CompactGroups' consumer list names this roadmap for Layers 1–2 |
| 6.6 | AlgebraicTopology Stage 8.7 | yes | yes: a compact Hausdorff second-countable smooth manifold has finite CW type, which compact closed C and D satisfy | |
| 6.6 | Layers 1–3 of this roadmap | yes | yes (internal: formal groups, MU, p-typicalization) | |
| overview, 6.7, consumers | SymplecticGeometry/ConvexityToric T2 | title matches ("Morse–Bott and momentum map topology") | no: the instantiation is not stated there | C01, untouched claim |

- Folder diff since `22651bd`: 89 lines (README 50, generated progress and status files 39), all from the merge of `main`; against `main`: 12 lines (6 insertions, 6 deletions), README only; `Suggested.lean` identical to `main`'s and to the previous head's.
- Source locators checked against the text: 1 (Lubin–Tate 1966, Proposition 2.6, printed p. 54; `lubin-tate-1966` line 214, the article's first page being p. 49). The changed lines themselves carry no locator; of the seeded targets, 2.5, 4.1, 5.4, 5.5, 6.5 and 6.7 contain changed lines, each a citation label only.
- Library declarations opened at the pin: `FormalGroup.height_eq_height_iff_nonempty_formalGroupIso` (`Height/Classification.lean`), `TauCeti.FormalGroupIso.IsStarIso` (`Deformation/StarIso.lean`); the pins did not change since `22651bd`.
- Cross-roadmap citations resolved: 15 rows above against GeneralizedCohomology, 1 against SchurWeyl, 1 against CompactGroups, 1 against AlgebraicTopology, 1 against ConvexityToric; no id cited here is dropped by an open pull request; two other open pull requests touch this folder and merge cleanly with this one.
- Record comparison with the README at the merge base: 6 layers, 0 removed, 0 retitled, 0 added; 0 headings and 0 Lean declarations changed.
- Dependency check output: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`: `sorry` the only warning (lines 75, 90, 116).
- Pull request text against the head: no file changes outside the roadmap folders the description names and the SymplecticGeometry family index; the description is unchanged and still describes this folder's change apart from C02.

Overlap check: read ChromaticHomotopyTheory, EllipticCohomology, GeneralAlgebraicKTheoryPartII; nothing shared (as in the review of `22651bd`; the change adds no object).

Source independence: changed passages only; 3 changed passages compared with 1 source (`lubin-tate-1966`), none shared (the changed lines are citation labels and two paragraph breaks); arrangement not compared, since the diff adds, removes or reorders no layer, and the share of locators by source was not recounted.

Research link: The README's purpose and sources: Lazard's ring and Quillen's theorem on MU (Quillen 1969), Lubin–Tate deformations (Lubin–Tate 1966), Landweber exactness (Landweber 1976), and nilpotence and periodicity (Devinatz–Hopkins–Smith 1988; Hopkins–Smith 1998), the foundations of chromatic homotopy theory used by the elliptic cohomology and string orientation roadmaps.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Terminology.** Whether the project adopts "momentum map" for "moment map" across roadmaps while the Tau Ceti declarations keep `moment` in their names (as the description says) is a naming decision; this folder's Lean file is unaffected.
