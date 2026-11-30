# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3298 at 11d52a8)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 16 lines changed since `7660caf`, and of the pull request's title and description against this head. The two changes repair two of the three small corrections of the previous review: the opening now states, for places above `ℓ`, exactly what 10.5 (a) proves, and the `Suggested.lean` docstring now says that the standard-terms readings 10.4–10.6 are not statable at the pins. No finding; one small correction remains, on the description (it does not name the five supplier roadmaps this roadmap gains), and no format note. Two points on the route's main source are left for the human reviewers, as before.

## C01 — The description does not name the supplier roadmaps this roadmap gains

A reader of the description learns the new suppliers of seventeen sibling roadmaps one by one, and for this roadmap only that the readings 10.4–10.6 are named in its `Suggested.lean` docstring and that two siblings cite its §10.7. Its Layer 10 adds five suppliers that the README at the merge base (`30bd232`) does not mention at all: AutomorphicGaloisRepresentationsPartII (0 occurrences at the merge base, 19 at this head; AG2.0, AG2.2, AG2.3, AG2.5, AG2.6 on the *Needs:* lines of 10.4 and 10.5), SmoothRepresentationsOfLocalGroups (0, 6; §§SR.2.2, SR.3.3), AutomorphicSpectralTheory (0, 7; §§4.14a, 7.0b), AutomorphicLFunctionsAndLocalFactors (0, 5; §AL.R.4) and SelmerIwasawaCohomology (0, 4). All five are on main. The description as it stands at this head ends with the paragraph on ThetaFunctionsAndUnitsOfCMLattices and has no such line.

A bullet under "What changes" would settle it, for example: "GaloisRepresentationsOfUnitaryEigenforms gains five suppliers, all on main and named only by its Layer 10: AutomorphicGaloisRepresentationsPartII (AG2.0, AG2.2, AG2.3, AG2.5, AG2.6), SmoothRepresentationsOfLocalGroups (§§SR.2.2, SR.3.3), AutomorphicSpectralTheory (§§4.14a, 7.0b), AutomorphicLFunctionsAndLocalFactors (§AL.R.4) and SelmerIwasawaCohomology (§2.9)", with the further sections it now cites of roadmaps it already named (EndoscopicTransferAndUnitaryTraceComparison, PotentialAutomorphyInfrastructurePartII, BaseChangeAndGaloisRepresentationsForUnitaryGroups) if the author wishes to match the other bullets.

## Previous findings

The previous report (at `7660caf`) had no findings (no R01); its three small corrections are accounted for here.

- C01 of the previous report — repaired: the opening (README lines 17–20) now reads "the Frobenius semisimplification of its Weil–Deligne representation agrees with the parameter on the Weil group of an unramified extension, and is isomorphic to it when the parameter is a sum of characters", which is 10.5 (a).
- C02 of the previous report — repaired: the docstring of `Suggested.lean` (lines 37–42) says the readings "10.4 for 7.3, 10.5 for 8.2 and 8.4, 10.6 for 5.9" are not statable at the pins, with the carriers missing.
- C03 of the previous report — not repaired: the description still has no line on this roadmap's new suppliers; written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Opening, lines 17–20, against 10.5 (a) (line 1958) | `w ∣ ℓ`, `N = 0`: sum of characters; `n = 2` irreducible induced from an unramified quadratic character; `n = 3` induced ⊕ character | 10.5 (a): isomorphic; agreement on `W` of the quadratic extension (restriction `χ ⊕ χ^σ`); agreement only. Opening claims: isomorphic; agreement; agreement | equal or weaker in each case; holds |
| Opening against 10.5 (a), outside the class | `w ∣ ℓ` Steinberg (`N ≠ 0`); `w ∤ ℓ` any parameter | Steinberg: 10.5 (a) silent, opening silent ("for parameters without monodromy"); `w ∤ ℓ`: both state full compatibility, monodromy included | consistent |
| Opening against BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 on main (README line 11) | sum of characters; irreducible | §15.1: agreement on all of `W_{E_w}` for a sum of characters or an irreducible parameter; the opening asserts the first only | supported; not an overclaim |
| `Suggested.lean` docstring, lines 37–42 | carriers named: Weil–Deligne, crystalline (Fontaine), automorphic representations, local Langlands, base change to `GL_n` | files matching in pinned Mathlib / Tau Ceti: 0/0, 0/0, 0/0, 0/0; "base change … GL" matches 2 Tau Ceti files, both on Lie groups and root data (`TauCeti/Geometry/Lie/Subgroup/Complexification.lean` line 171), neither automorphic | true at the pins |
| Docstring: "first three headlines" paired with 10.4, 10.5, 10.6 | docstring bullets in order | 7.3 ↔ 10.4 (heading line 1823), 8.2 and 8.4 ↔ 10.5 (line 1898), 5.9 ↔ 10.6 (line 1988); 9.1 has no reading among them | matches the README |

The rows for the untouched statements stand as in the previous review, of `7660caf`.

- Changed passages: 2 (the opening sentence of the README; one docstring paragraph of `Suggested.lean`); no statement of a layer, no heading and no Lean declaration changes. Of the seeded sample, 10.5 is the one target the change bears on; it was read in full (statement, route, *Needs:* line) against the new opening.
- Cross-roadmap citations resolved for the changed text: BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 on main (README lines 11, 732, 789). SelmerBoundsForAnticyclotomicTwists (README line 1605) and IdelicReciprocityCountsAndCyclotomicClassGroups (README line 1933) cite §10.7 and Layer 10 of this roadmap, which this head defines (line 2039).
- Library declarations opened: `NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet`, `TauCeti/NumberTheory/Chebotarev/Density/ResidueDegree.lean` line 138 (named in the unchanged part of the docstring).
- Title and description against this head: 22 roadmap folders of the family change, each with a last layer (here Layer 10, 9 headings added, 0 removed); four `Suggested.lean` files change, in module docstrings only (22 insertions, 2 deletions, no declaration, import or option line); the sentence on this roadmap's docstring ("the readings 10.4–10.6 of its headlines in standard terms") is true at this head. The description has no generated summary block. One omission: C01.
- Record: the merge-base README has 9 layers; the head keeps the 9 ids and titles and adds Layer 10.
- Automatic checks: all passed for this folder; nothing changes outside the family's 22 folders. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (2.4 s). The file declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run.

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups where the change bears on them; the change adds no object. Shared objects as in the previous review: Galois representations of definite unitary groups through `GL_n`, owned by BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 and cited here; the comparison of 9.2's modules of cocycles with Selmer groups, owned here (10.7); Taylor–Wiles data, owned by PotentialAutomorphyInfrastructurePartII §4.1 and cited in 9.1. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 2 changed passages compared with 1 text they refer to (the summary of §15.1 in BaseChangeAndGaloisRepresentationsForUnitaryGroups on main): no shared wording beyond the phrase the mathematics forces ("on the Weil group of an unramified extension"). No external source is cited in the changed passages. Largest share of locators: [ShortProof], some 45 section references, not read. No layer is added, removed or reordered since `7660caf`, so the arrangement was not compared again.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- [ShortProof] (a public repository at a fixed commit) was not read; the changed passages do not cite it.
- The sample targets other than 10.5 (1.5, 2.1, 2.4, 3.2, 4.1, 4.5, 5.3, 5.6, 6.2, 7.3, 8.2, 8.4, 10.2, 10.8) are untouched by the 16 changed lines and were not checked again.
- The description's statements about the 21 sibling roadmaps were not checked here beyond the count of folders and of `Suggested.lean` files; each sibling has its own review.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was not read, so wording and arrangement were not compared with it. The changed passages cite it nowhere.
