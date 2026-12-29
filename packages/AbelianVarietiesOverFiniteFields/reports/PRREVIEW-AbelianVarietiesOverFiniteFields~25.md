# Review of AbelianVarietiesOverFiniteFields (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `6b51b47`, and the pull request's description now states §1.9's hypotheses correctly (smooth, geometrically connected, separated commutative groups of finite type), which repairs the earlier correction. There are no findings, one small correction and no format notes; the correction concerns text the pull request did not write and does not block. The dependency and section checks pass, the five supplier sections and six library declarations that §1.9 cites are present on main and at the new Tau Ceti pin, and the Lean file elaborates with `sorry` warnings only. Nothing is left for a human to decide.

## C01 — Untouched text: README.md, Layer 1 Dependencies, omits §1.9's inputs

The Dependencies paragraph of Layer 1 in `TauCetiRoadmap/AbelianVarietiesOverFiniteFields/README.md` (line 417) names none of the five roadmaps that §1.9's Needs paragraph (lines 393–398) and the supplier entry (lines 2662–2671) name, so a reader of the layer's summary does not see that the layer now rests on them. The scheduling edges are all present on the Needs line; only the summary is incomplete. The paragraph is the merge base's text, unchanged by this pull request: leave it alone here, and in a separate pull request append one sentence listing §1.9's inputs (NeronModelsAndSemistableAbelianVarieties §2.3, ReductiveGroupsPartII §RG2.3.7, AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3, AdelicAlgebraicGroups §2.4, WeightsInEtaleCohomology §2.1).

## Previous findings

- No R-numbered finding remained in the review of `6b51b47`.
- C01 — repaired: the description's **Approach and generality** now reads "Point counts define Frobenius polynomials for smooth, geometrically connected, separated commutative 𝔽_q-groups of finite type (including tori and unipotents)", which is §1.9's hypothesis.
- C02 — not repaired: the Layer 1 Dependencies paragraph (line 417) is unchanged from the merge base and still names none of §1.9's suppliers; it is not the pull request's text (C01 above).

## Filed text

Filed text: none found.

## Verified sound

The diff since `6b51b47` changes no statement; the row below is for the statement the description's changed sentence cites, §1.9 (a)–(b).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: point counts define the Frobenius polynomial for smooth, geometrically connected, separated commutative groups of finite type, tori and unipotent groups included (§1.9 (a), (b)) | `𝔾_m/𝔽₃`, `r = 1, 2`; `𝔾_a/𝔽₂`; constant `ℤ/2` as control | `𝔾_m`: counts `2, 8`, normalized `2/3, 8/9`; `P = X − 1/3` gives `1 − 1/3 = 2/3`, `1 − 1/9 = 8/9`; geometric Frobenius on `ℚ_ℓ(1)` is `1/3`. `𝔾_a`: `2/2 = 1`, empty product `1`. `ℤ/2`: counts `2`, products tend to `1` | description agrees with §1.9; the control is excluded by "geometrically connected" | none |

Rows for untouched statements stand as in the previous review, of `6b51b47`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes, on main | yes | commutative case stated for every smooth connected commutative group over a perfect field |
| 1.9 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes | (b) trivial torsors, (c) surjectivity on `𝔽_q`-points with smooth connected kernel |
| 1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes, on main | yes | split unipotent groups are affine spaces; perfect fields give splitting |
| 1.9 | AdelicAlgebraicGroups §2.4 | yes, on main | yes | torus order formula with `F* = qθ` |
| 1.9 | WeightsInEtaleCohomology §2.1 | yes, on main | yes | geometric Frobenius on `V_ℓ A` is `π_A⁻¹` |

- Change checked: 0 lines in the folder since `6b51b47`; against the merge base 91 insertions, no removal, no renumbering, no layer added or retitled; no fingerprint of a unit of this folder changes. `core = true` is present.
- Source locators checked: 0; the diff adds no source, target or section, so no seeded target falls in a changed passage.
- Library declarations reopened at the new Tau Ceti pin (`9843f4fa61c9`), 6: `TauCeti.GroupScheme.surjective_langMap` (`TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`), `cocharacterLattice` and `cocharacterGaloisRepresentation` (`TauCeti/Algebra/AlgebraicGroup/MultiplicativeType/Cocharacter.lean`), `TauCeti.DiagonalizableGroup.schemePointsMulEquiv` (`TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Scheme/Points.lean`), `TauCeti.TateModule` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`), Mathlib `FiniteField.algEquivExtension` (`Mathlib/FieldTheory/Finite/Extension.lean`). All present.
- Cross-roadmap citations: the 5 supplier citations of §1.9 resolved again on main (table above).
- Automatic checks at this head all passed, the targeted build and the supplier-gap check included; none set aside. Run again: `depcheck: 170 roadmaps, 1185 edges, 0 problem(s)`; `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at this head: four `declaration uses sorry` warnings, nothing else. No Lean statement changed.
- Pull request's text: title and description read against the folder's whole change. For this folder they say that it gains a new section at the end of a layer (§1.9, end of Layer 1), a downstream-consumer entry and supplier-contract entries, and that nothing else in it changes: each agrees with the 91 inserted lines. No headline, declaration or section is removed. The diff outside the pull request's own folders and its fingerprint record is empty.
- Filed text: none found.

Overlap check: read CurvesOverFiniteFields, FaltingsFinitenessAndIsogenyTheorems and AbelianSchemesAndArithmeticModuli; nothing shared with §1.9 (CurvesOverFiniteFields owns polynomial-level Weil data, AbelianSchemesAndArithmeticModuli abelian Tate modules and endomorphism polynomials; neither states the polynomial of a general commutative group). No cited id is dropped; the one other open change to this folder merges cleanly with this head.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources. Arrangement not compared again: no layer added, removed or reordered.

Research link: The headlines are Waterhouse's elliptic list (Waterhouse 1969), the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018) and polarizations (Howe 1995). §1.9 is the Frobenius-polynomial input of the local Euler factors in the Birch–Swinnerton-Dyer formula over global function fields (NeronModelsAndHeightsPartII §1.6, used in its §2.2). Rests on the README's Summary and References and on that roadmap.

Scope: mainstream mathematics — headline sources Waterhouse (Ann. Sci. ÉNS (4) 2, 1969), Deligne (Invent. Math., 1969), Howe (Trans. AMS 347, 1995), venues read from the cached texts. No cited author matches the pull request's author. §1.9 is the standard point-count theorem from Chevalley's and Lang's theorems.

## Not verifiable

- The description's sentences about other folders (NeronModelsAndHeightsPartII and the other four suppliers) were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
