# Report: FIX-DESIGN-FunctionFieldLeadingTermsPartII~4

This round repairs the design of `FunctionFieldLeadingTermsPartII` after the review
REV-DESIGN-FunctionFieldLeadingTermsPartII~3. That review has one finding (F01), no small corrections and no
format notes. Its "Questions for the author" and "Not verifiable" sections list no finding, and its
"For the human reviewers" section is empty.

One file changed: `packages/FunctionFieldLeadingTermsPartII/design/README.md`, two lines of the planned
NeronModelsAndSemistableAbelianVarieties addition. `design/plan.json` and `sources.toml` are unchanged.

## F01 (P2) — applied

The finding is right. The *Needs:* line of the planned addition read "SchemeAndStackFoundations §§0.14 and
1.15, and Layer 2 (its section on cohomology of henselian local rings …)". By the house rule a list that
mixes another roadmap's sections and layers names the roadmap again before each kind, so the bare
"Layer 2" pointed to the wrong roadmap:

- **In this README** it reads as this roadmap's own Layer 2, *Heights as local orders at the two ends*.
- **After the addition is ported** it reads as NeronModelsAndSemistableAbelianVarieties Layer 2, *special
  fibres and component groups*.

Neither of those layers contains the henselian comparison.

Old → new: "SchemeAndStackFoundations §§0.14 and 1.15, and Layer 2 (its section on cohomology of henselian
local rings with arbitrary coefficients)" → "SchemeAndStackFoundations §§0.14 and 1.15, and
SchemeAndStackFoundations Layer 2 (its section on cohomology of henselian local rings with arbitrary
coefficients)".

**The intended provider.** SchemeAndStackFoundations Layer 2 on main is *sites and scheme cohomology*. At
the head f01f9a3 of the DivisorClassesOnSurfacesOverFiniteFieldsPartIII pull request, which adds the
section, it is §2.27, *Cohomology of henselian local rings with arbitrary coefficients*. That section
states: for a henselian local ring `R` with closed point `i`, and every bounded-below complex of étale
abelian sheaves, restriction `H^q(Spec R, K) → H^q(Spec κ, i⁻¹K)` is an isomorphism. This covers the
route's use, with `K` the sheaf of points of `M` or of `G` placed in degree 0 and `q = 1`.

The addition's route paragraph already named this provider in full ("the section
DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to SchemeAndStackFoundations Layer 2"). So did the
README's `### From TauCetiRoadmap.SchemeAndStackFoundations` entry. The citation is still by layer and
title, so it stays valid when the addition gets its final id. (The id 2.27 is also taken by a different
addition in the RankGapsOnThickCrosses pull request, as the review notes.)

**The same pattern elsewhere.** I searched the whole README, with line breaks joined, for a bare "Layer N"
after "and", "," or ";":

- Lines 125–126 (the Conventions' table of layers) and lines 455, 1418 and 1448: each is a list of this
  roadmap's own ids, so a bare id is correct there.
- Line 1545: "§§1.8, 1.10, 2.1 and 6.4b, and Layer 6", inside the same addition. These are the ids of
  NeronModelsAndSemistableAbelianVarieties, which will hold the unit, so they are correctly bare in the
  supplier's own style.
- Every other citation of SchemeAndStackFoundations Layer 2 (lines 190, 217, 384, 396–397, 480, 489, 754,
  819, 829, 851, 857–858, 1349, 1466, 1472 and the route at 1528–1530) already names the roadmap.
- Line 1484 says "the sections of Layer 2 named under …" in prose, under the heading
  `### From TauCetiRoadmap.SchemeAndStackFoundations`. Under that heading the layer is the named roadmap's,
  and it is not a *Needs:* line, so it was left as it is.
- Every citation of GaloisActionOnEtaleCohomology Layer 2 (lines 389, 397, 491, 1347, 1463 and 1477) also
  already names the roadmap.

No other occurrence needed a change. The plan's `gaps` entry
`nm-connected-neron-localization-open-curve`, and its supplier row for SchemeAndStackFoundations
(`§2.6`, `Layer 2`), were already correct.

## Adversarial pass (changed text)

The change is to the form of a citation; no statement changed. The rows check the step of the route that
the corrected citation serves, and what the old reading would have cited.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| route step: a class of `H¹(U, M)` is trivial at `Spec κ(v)` iff its restriction to `Spec O^h_v` is `0` | §2.27 with `R = O^h_v`, `K = M` in degree 0, `q = 1` | `H¹(O^h_v, M) → H¹(κ(v), i⁻¹M)` is an isomorphism, so its kernel is `0` and triviality at the two places agrees | the cited section covers the use | citation qualified |
| §2.27, degenerate base | `R = κ` a field | `i = id`, and restriction is the identity map | consistent with the step | none |
| `H¹(O^h_v, G) = 0` together with §2.27 | `G` smooth with connected fibres, `κ(v)` finite | the isomorphism gives `H¹(O^h_v, G) ≅ H¹(κ(v), i⁻¹G)`; the route instead goes through torsors (§1.15), Lang (ReductiveGroupsPartII §RG2.3.7) and lifting (§0.14). Both give `0` | consistent; the corrected item also supplies an alternative to the torsor route | none |
| old bare "Layer 2", read in this README | this roadmap's Layer 2 | *Heights as local orders at the two ends* (2.6–2.8, 2.24): no henselian cohomology | wrong provider | removed |
| old bare "Layer 2", read in the supplier after porting | NeronModelsAndSemistableAbelianVarieties Layer 2 | *special fibres and component groups*: no étale cohomology of henselian rings | wrong provider | removed |
| Checks of the addition (`U = B = ℙ¹`, constant `E₀`; `A = 0`; the `𝔽_3(T)` example) | unchanged objects | none uses the henselian section; each value stands as computed in earlier rounds (`Ш = 0`; every group `0`; the class of `z² = T` has odd valuation at `T = 0`) | unaffected | none |

## Checks

Dependency check, output exactly:

```text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 155 roadmaps, 1006 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The totals differ from earlier rounds' because the content checkout
differs.

Section check: 76 findings, all `UNRESOLVED: … : no roadmap has that name`. There is no CYCLE, HELD,
NO-NEEDS or UNSECTIONED line. Final lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 76 finding(s) against 3dc85c4f4f6b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 76 lines name the same nine family suppliers, with the same counts, as the review and the previous
round recorded:

| supplier | UNRESOLVED lines |
|---|---|
| AbelianDualityAndLifting | 6 |
| AbelianDualityOnTori | 11 |
| AbelianDualityOnToriPartII | 1 |
| CrystalsAndSyntomicWindows | 3 |
| CrystalsAndSyntomicWindowsPartVI | 12 |
| CrystalsAndSyntomicWindowsPartVII | 19 |
| FunctionFieldLeadingTerms | 7 |
| NeronModelsAndHeights | 14 |
| NeronModelsAndHeightsPartII | 3 |

Each of these suppliers is a design on the board and is not yet a roadmap on main. The corrected citation
produces no line. The edit keeps the line count, so no reported line number moved.

`Suggested.lean`: none at the design stage. Nothing was elaborated.

## For the maintainer

- No name, id, target or plan entry changed. Only the form of one item of the planned addition's *Needs:*
  line changed, so when the package writes the unit it carries a SchemeAndStackFoundations edge for the
  henselian section.
- The review's question about access to the eight board suppliers' current design texts is for the board,
  not this package. Nothing here depends on it.

## Beyond the filed text

Nothing new is added. The edited line is part of the planned NeronModelsAndSemistableAbelianVarieties
addition, which carries part of filed §10. Its statement is unchanged.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| 10 | 3.10, and the addition planned at the end of NeronModelsAndSemistableAbelianVarieties Layer 6 | reworded, as in the accepted design. This round only names SchemeAndStackFoundations before the layer cited in the addition's *Needs:* line; the statement, the source-class status and the restriction to classes trivial outside `U` are unchanged |
