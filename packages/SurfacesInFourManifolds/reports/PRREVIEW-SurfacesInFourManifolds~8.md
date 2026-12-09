# Review of SurfacesInFourManifolds (pull request #3781 at 7d763ee)

**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is repaired (the module docstring now gives the right reason for not stating the null-homologous pairs of parallel copies), and the import of the regular-band module follows its new place at the pin; the file elaborates with `sorry` as its only warning. There are no findings and no small corrections, and one format note. For the human reviewers: Hirsch, which carries most of the locators, could not be read.

## N01 — One line of the module docstring of `Suggested.lean` is 147 characters long

The line of the §2.4 item that begins with `TauCeti.SmoothEmbedding.normalSpaceFiberBundle` (line 39) runs past the 100-character limit; break it after "homotopy classes of framings of a".

## Previous findings

- C01 — repaired: "the class of an oppositely oriented pair vanishes by `TauCeti.HomologicalOrientation.mapFundamentalClass_neg` and `…mapFundamentalClass_eq_of_homotopic`, so it asks an implementer for nothing and is not stated"; both names exist at the pin.

The previous report had no findings (R) and no other remark.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Docstring, §4.2: class of an oppositely oriented pair vanishes by the two named lemmas | scratch theorem on `FramedSurface`, copies at `p`, `q`, a homotopy between them | `[F_p] + (−oS)-class of F_q`: `rw` by `mapFundamentalClass_neg`, `mapFundamentalClass_eq_of_homotopic`, `add_neg_cancel` closes it; right side `0` | true as written | none |
| Docstring, §4.2: no construction of the orientation of a disjoint union | search of pinned Tau Ceti for a `HomologicalOrientation` on a sum type; the type itself | no declaration returns `HomologicalOrientation (_ ⊕ _)`; the type `HomologicalOrientation (S ⊕ S) … 2` elaborates | true: type exists, no constructor from the parts | none |
| Docstring agrees with README 4.2 | README 4.2, "Homology and Euler numbers" | README: every copy has the class of the core by `mapFundamentalClass_eq_of_homotopic`, so the signed union has class `(Σ εᵢ)[Σ]`; pair: `1 − 1 = 0` | consistent | none |
| Import of the regular band (used by 7.1 Morse position) | module `…RegularValue.Scalar.Sublevel.Basic` at the pin | `scalarRegularBandChartedSpace`, `isManifold_scalarRegularBand` are declared in that file; old path is now a directory | resolves; 7.1 elaborates unchanged | none |

The rows for untouched statements stand as in the previous review, of `26ee277`.

- Source locators checked against the text: 0 (the change adds and alters no locator; the seeded sample does not fall in the changed passage).
- Library declarations opened at the pin: `TauCeti.HomologicalOrientation.mapFundamentalClass_neg`, `TauCeti.HomologicalOrientation.mapFundamentalClass_eq_of_homotopic` (AlgebraicTopology/Singular/LocalHomology/FundamentalClass.lean); `TauCeti.scalarRegularBandChartedSpace`, `TauCeti.isManifold_scalarRegularBand` (Geometry/Manifold/RegularValue/Scalar/Sublevel/Basic.lean).
- Cross-roadmap citations in the changed passage: none added or changed.
- Automatic checks: every check passes; the dependency check prints `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The change touches no declaration, so the elaborated signatures are those of the previous review.
- Pull request text read against this head: no sentence contradicted and no unstated change (the change is an import path and one docstring clause).
- Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules (open), GeometricTopology, KhovanovHomology, CerfTheory (main); closed representability is owned by CharacteristicClasses C2.4a and cited; nothing else shared. The change adds, removes and reorders no layer.
- Source independence: changed passages only: 1 passage (the docstring clause) compared with 0 sources, since it rests on library declarations and no source text; largest share Hirsch 1976, 9 of 13 locators; Hirsch's text and contents not readable, so wording and arrangement were not tested against it; the arrangement is unchanged.
- Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps; it cites Massey 1969 (Whitney's conjecture on normal Euler numbers) and Gompf–Stipsicz 1999, Proposition 1.2.3. Rests on the README and the Gompf–Stipsicz preview.

## Not verifiable

- Rolfsen, *Knots and Links*, Chapter 5, §D (the locator of 3.3): no entry in the roadmap's source manifest and no legal copy found by the earlier reviews; not checked against the text.
- Hirsch, *Differential Topology* (1976), all nine locators: recorded as paywalled and cited by locator alone.
- Massey, *Proof of a conjecture of Whitney*, §2, Theorem: as in the earlier reviews, only the value `±2` was confirmed, through a restatement.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators (README References) and could not be read, nor its contents page; wording and arrangement were not compared with it.
