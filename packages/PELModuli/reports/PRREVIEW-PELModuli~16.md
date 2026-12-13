# Review of PELModuli (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `382c87f`: the *Needs:* lines of M1.14 and M2.4 now cite NeronModelsAndSemistableAbelianVarieties as "Layer 1" in place of "R11.1". Both lines came in with the merge of main and are main's text; Layer 1 of that roadmap was read and states what the two sections use (extension of homomorphisms to Néron models, and abelian schemes as Néron models). Against main the folder still differs only by the M2.5 citation of SchemeAndStackFoundations §4.3, as the description says. No findings and no small corrections; two format notes in text this pull request did not write, and one fact about a reference link for the human reviewers.

## N01 — Untouched text: `ArtinLocalAlg` in M2.5 and M2.6 (lines 2050, 2073, 2087, 2095) is the pinned Tau Ceti's name, not one SchemeAndStackFoundations §4.2 uses

§4.2 calls the category `C_Λ`; the name is Tau Ceti's `TauCeti.Deformation.ArtinLocalAlg`, which realises it. Writing "§4.2's Artinian coefficient category `C_Λ` (Tau Ceti `TauCeti.Deformation.ArtinLocalAlg`)" at the first occurrence would let a reader find it. For a separate pull request.

## N02 — Untouched text: citations of ModularCurves keep the former labels beside the new numbers

In M0.9 the body says "ModularCurves §0E" (line 560) and its *Needs:* line §0.5 (line 588); likewise §7D in the Check of M2.5 and the M2 Dependencies (lines 2079, 2536) against §7.4 (line 2073), §9E in M6.5 and at line 3951 (lines 3722, 3951) against §6.5 (line 3718), and §0E, §7D, §9E in the supplier contracts (lines 4088–4091). The former labels still resolve through the table of former labels in ModularCurves, so nothing is broken; one numbering throughout would read better. The same holds, more mildly, for "R11.1" in the bodies of M1.14 and M2.4 (lines 1889, 2030) beside "Layer 1" in their *Needs:* lines: NeronModelsAndSemistableAbelianVarieties itself says its six layers are referred to as R11.1–R11.6, so both forms name the same layer. For a separate pull request.

## Previous findings

- No finding was open in the previous report. Its format notes N01 and N02 are unchanged text and are written again above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| M1.14, finiteness of the forgetful map to Siegel moduli, citing NeronModelsAndSemistableAbelianVarieties Layer 1 (line 1898) | `O = ℤ[i]`, `g = 1`; Siegel points `j = 1728` and `j ≠ 1728`; a DVR `R` with fraction field `K` | fibre over `j = 1728`: actions `i ↦ ±[i]`, 2 points (1 after the determinant condition); over `j ≠ 1728`: 0 points. An action on `E_K` extends to `E/R` by Layer 1 §§1.5, 1.8 | finite fibres; Layer 1 states what is used | none |
| M2.4, Isom schemes finite and unramified, citing Layer 1 (line 2032) | `g = 1`, principally polarized `E, E′` over a DVR; control: `Hom` with no polarization bound | `Isom(E, E)`: `{±1}`, order 2 (4, 6 at `j = 1728, 0`), tangent space 0 at the identity; unbounded `End(E) ⊇ ℤ` is infinite. Generic isomorphism extends: §1.5 with §1.8 | finite and unramified; valuative criterion supplied | none |
| "R11.1" against "Layer 1" | NeronModelsAndSemistableAbelianVarieties, "How to read the build" | "the six layers as R11.1–R11.6"; Layer 1 is "Néron models and their uniqueness", §§1.1–1.11 | the two names agree | N02 |

The rows for the untouched statements, the three headline theorems of `Suggested.lean` among them, stand as in the previous review, of `382c87f`.

Supplier citations of the changed sections (their *Needs:* lines):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M1.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes, on main, "Néron models and their uniqueness" | yes: §1.5 (homomorphisms of abelian varieties extend uniquely to Néron models, connected Dedekind base), §1.8 (an abelian scheme is the Néron model of its generic fibre) | changed line |
| M1.14 | AbelianSchemesAndArithmeticModuli A1, A2.6, A6.14, A6.18 | yes, on main | yes: rigidity; the graph bundle; Rosati positivity; finite automorphisms of polarized abelian varieties | unchanged text |
| M1.14 | AlgebraicModuliForArithmeticGeometry Layer 2 | yes, at this head, "Hom, Isom and coherent dévissage" | yes: `homAndIsomSchemes` | unchanged text |
| M2.4 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes, on main | yes: §§1.5 and 1.8, as above | changed line |
| M2.4 | AlgebraicModuliForArithmeticGeometry Layer 2 | yes, at this head | yes: `homAndIsomSchemes`, Isom as an open subscheme of Hom, disjoint union over Hilbert polynomials | unchanged text |
| M2.4 | AbelianSchemesAndArithmeticModuli §§A2.5, A2.6 | yes, on main | yes: polarizations; representatives and the graph bundle | unchanged text |

- Diff since `382c87f`: two README lines (1898, 2032), no Lean change. Both are main's text at those lines; against the merge base the folder differs by one line (M2.5, the citation of §4.3). NeronModelsAndSemistableAbelianVarieties is not changed by this pull request and its README at this head equals main's.
- Cross-roadmap citations resolved: 6 rows above; NeronModelsAndSemistableAbelianVarieties §§1.5 and 1.8 and its statement of the R11 labels read at the cited places.
- Automatic checks: all pass at 9b33c79 (one note about `import Mathlib`, not a remark). Dependency check output: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PELModuli/Suggested.lean` gives three warnings, all `declaration uses sorry` (lines 62, 70, 80). The file is unchanged since the previous review; no binder lost.
- Seeded sample: the six targets lie outside the changed and affected passages; the README flags no locator as unverified; the changed lines carry no source locator.
- Record: no layer, heading or Lean declaration removed, added or retitled against the merge base.
- Overlaps: no id cited here is dropped by an open pull request, and this pull request drops none of this roadmap. One other open pull request changes this README and merges cleanly with this one.
- Description: "PELModuli M2.5 (adds SchemeAndStackFoundations §4.3)" and "PELModuli and ShimuraVarieties are changed in these lines only" read against the folder's diff with main: exact for this folder.

Overlap check: read AbelianSchemesAndArithmeticModuli, IgusaVarietiesAndTorsionConcentration, ShimuraCompactifications (on main; the open list repeats them); the object the changed lines cite (Néron models, the extension of homomorphisms) has one owner, NeronModelsAndSemistableAbelianVarieties on main; nothing shared.

Source independence: changed passages only; 2 passages compared (the two renamed citations, which carry no prose and no source locator), none shared; largest share Lan's thesis (Kottwitz next), not recounted; contents not compared, since the diff adds, removes or reorders no layer.

Research link: M2's representability and deformation theory of PEL moduli problems are those of Kottwitz (1992, §5) and Lan (2008/2013, Ch. 1–2), the integral models on which current work on unitary and Siegel Shimura varieties is built. Rests on the README's summary and References.

## Not verifiable

- None. The changed lines have no source locator, and the seeded targets lie outside the changed and affected passages, so no source text was needed.

## Source issues

- none

## For the human reviewers

- **Licence (text not changed by this pull request).** README References, line 4295: the link for Kottwitz, J. Amer. Math. Soc. 5 (1992), points to a copy in another mathematician's course-reference folder on an IMJ-PRG host, neither the publisher's page nor the author's.
