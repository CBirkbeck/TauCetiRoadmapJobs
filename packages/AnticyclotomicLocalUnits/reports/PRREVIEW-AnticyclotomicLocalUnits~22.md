# Review of AnticyclotomicLocalUnits (pull request #5277 at 17a0a45)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d686040`, so this round reads the pull request's title and description against this head. What they say of this folder holds: against `main` it changes only by §4.6 and one sentence under Downstream consumers, no layer, item or Lean declaration is removed, and the description's counts (35 new units in 16 suppliers, 8 consumer roadmaps, 24 README files and four Lean files) agree with the head. Accepted with no finding and no small correction; two format notes, neither blocking; the previous round's small correction is withdrawn, since the name it questioned is the supplier's own target name. Nothing is left for a human to decide.

## N01 — README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 270” beside the theorem and printed-page locators (for example under §1.4); a reader holding the published article cannot resolve them. Untouched text; §4.6 adds none.

## N02 — The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request adds “SR.5.4 Inertial types and their K-types” and #4856 adds “SR.5.4 Unitary principal series of GL_k” to the same supplier: the second to merge renumbers its addition and its citations. This folder cites neither.

## Previous findings

The previous review had no finding (R); its other remarks are accounted for here.

- C01 (the contract with PadicMeasuresIwasawaAlgebras names `TauCeti.Iwasawa.exists_completedCoordinate`) — not repaired, and withdrawn: PadicMeasuresIwasawaAlgebras §4.5 names exactly this target on its `*Lean:*` line and its `Suggested.lean` states `exists_completedCoordinate`, so “its target” is accurate.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 level formula against §1.4 (the unit the description names for this folder) | p=5, π=−5; p=3, π=−3; n=0, χ=1 | p=5: π⁻¹(π−1)=(−1/5)(−6)=6/5=1−π⁻¹. p=3: (−1/3)(−4)=4/3=1+1/3. Wrong models at p=5: π⁰ gives −6; p⁻¹ gives −6/5 | both sides (1−π⁻¹)δ(x)ω_F; the Check separates both wrong normalisations | none |
| §4.6 character formula on (σ−1)y | χ(σ)=1; χ(σ)=ζ≠1 | (χ(σ)⁻¹−1)δ_χ(y): 0, resp. (ζ⁻¹−1)δ_χ(y) | agrees with the descent of §1.4; stated on U∞*⊗R | none |
| `exists_auxiliaryQuadraticField` (§4.1; the one Lean declaration) | p=5; p=2 | d=−7: −7≡3 mod 5, a nonsquare (squares 1, 4), so 5 inert; −7≡1 mod 8, so 2 splits; h=1, 5∤1; p=2 excluded by hypothesis | elaborates; type as in the README | none |

No statement changed; the rows of the previous reports for untouched statements stand as in the previous review, of `d686040`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main (“1.4 Kato's dual exponential”) | yes: the dual exponential over a p-adic field | unchanged since `d686040` |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main (“Layer 7: the absolute local Artin map, its normalizations, and conductors”) | yes: Art_Φ and its normalisations | unchanged since `d686040` |
| Downstream consumers | InertAnticyclotomicCMMainConjecture §2.2 | yes, at this head (its Needs line cites AnticyclotomicLocalUnits §§0.5, 1.4, 4.4, 4.6) | yes | the description's table row for this folder |

- Folder against `d686040`: 0 lines changed. Against the merge base `d2ef351`: 17 lines (16 added, 1 replaced), one heading added (§4.6), no layer or item removed or retitled, `Suggested.lean` untouched; no gap token or “must provide” contract in the README.
- Pull request text against this head (the description as quoted, up to its cut inside the Notes for review; what follows the cut was not read this round): the row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds; the table sums to 35 units in 16 suppliers and each of the 35 headings is added at this head; 16 supplier and 8 consumer folders make the 24 changed folders; 25+4+1+7=37; 3+10=13 for CompletedCohomologyAndLocalGlobalCompatibilityPartII; 24 README files and four Lean files are changed, as stated; nothing changes outside the 24 folders.
- Source locators checked: none new; the folder is unchanged and the seeded sample falls in no changed passage.
- Library and supplier declarations opened: `exists_completedCoordinate` in `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` and the `*Lean:*` line of that roadmap's §4.5; `TauCeti/RingTheory/Iwasawa/CompletedCoordinate.lean` and `CoordinateTopology.lean` at the pin (no declaration of that name there).
- Cross-roadmap citations resolved: 3 (table above) and PadicMeasuresIwasawaAlgebras §4.5.
- Dependency check, run as prescribed: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Trial merge of this head with `main` (`ef17694`): no conflict; `main` has not changed this folder since the merge base.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; the Lubin–Tate dual-exponential law for local units at an inert prime is owned here and consumed by InertAnticyclotomicCMMainConjecture §2.2; LubinTateFormalModulesAndQuasiCanonicalLifts names this roadmap as its downstream consumer, and ModularIwasawaMainConjecturesPartII cites §1.1 here for the inert interpolation and owns only the ordinary Coleman-form law. No cited id is dropped by an open pull request; no other open pull request conflicts with this one in this folder (#4628 and #4629 conflict with it in other folders).

Source independence: changed passages only; the folder is unchanged since `d686040`, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.
- The part of the pull request's description after the cut of the quoted text (inside its Notes for review): not read this round.

## Source issues

- none

## For the human reviewers

- none
