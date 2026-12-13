# Review of AnticyclotomicLocalUnits (pull request #5277 at a873d03)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `17a0a45`, so this round reads the pull request's title and description against this head. What they say of this folder holds (against `main` it changes only by §4.6 and one sentence under Downstream consumers; no layer, item or Lean declaration is removed), and the description's counts agree with the head. Accepted with no finding; one small correction, to a sentence of the description that the repairs made since `17a0a45` in another folder have overtaken, and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description's sentence on EllipticCurveModularityTotallyReal §2.4 no longer matches that section

The description says that R17.5.13, R17.5.8 and R17.5.10 “give a form of parallel weight one over a soluble totally real extension unramified above 3 (GL2ModularityLifting §5.3)” and that Wiles' theorem puts it in a family “whose members of weight two are classical”. A reader takes the extension to be unramified above 3 and every weight-two member to be classical. At this head §2.4 says the opposite of the first and less than the second: the representation ρ is unramified at every place above 3 over `K′`, while “in general `K′/K` is ramified above 3”; and the specialisations of parallel weight `k ≥ 2` are classical “at all but finitely many arithmetic points”, one classical weight-two specialisation being chosen.

Text that would be right: “… give, over a soluble totally real extension `K′` (GL2ModularityLifting §5.3) over which the lift is unramified above 3, a form of parallel weight one; Wiles' theorem (Invent. Math. 94, 1988, Theorem 1.4.1) puts it in an ordinary Λ-adic family, a classical member of weight two is taken, and PotentialAutomorphyInfrastructure §2.3 descends.”

## N01 — README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 270” beside the theorem and printed-page locators (for example under §1.4); a reader holding the published article cannot resolve them. Untouched text; §4.6 has none.

## N02 — The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request adds “SR.5.4 Inertial types and their K-types” and #4856 adds a section under the same id to the same supplier: the second to merge renumbers its addition and its citations. This folder cites neither.

## Previous findings

The previous review, of `17a0a45`, had no finding (R) and no small correction; its other remarks are accounted for here.

- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.
- N02 (two adders of §SR.5.4) — still so at this head; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 level formula against §1.4 (the unit the description names for this folder) | p=5, π=−5, n=0, χ=1; p=3, π=−3 | p=5: π⁻¹(π−1)=(−1/5)(−6)=6/5=1−π⁻¹. p=3: (−1/3)(−4)=4/3. Wrong models at p=5: π⁰ gives −6; p⁻¹ gives −6/5 | both sides (1−π⁻¹)δ(x)ω_F; the Check separates both wrong normalisations | none |
| §4.6 character formula on (σ−1)y | χ(σ)=1; χ(σ)=ζ≠1 | (χ(σ)⁻¹−1)δ_χ(y): 0, resp. (ζ⁻¹−1)δ_χ(y) | agrees with the descent of §1.4; stated on U∞*⊗R | none |
| `exists_auxiliaryQuadraticField` (§4.1; the one Lean declaration) | p=5; p=2 | d=−7: −7≡3 mod 5, a nonsquare (squares 1, 4), so 5 inert; −7≡1 mod 8, so 2 splits; h=1, 5∤1; p=2 excluded by hypothesis | elaborates; type as in the README | none |

No statement changed; the rows of the previous reports for untouched statements stand as in the previous review, of `17a0a45`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main (“1.4 Kato's dual exponential”) | yes: the dual exponential over a p-adic field | unchanged since `17a0a45` |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main (“Layer 7: the absolute local Artin map, its normalizations, and conductors”) | yes: Art_Φ and its normalisations | unchanged since `17a0a45` |
| Downstream consumers | InertAnticyclotomicCMMainConjecture §2.2 | yes, at this head (its Needs line cites AnticyclotomicLocalUnits §§0.5, 1.4, 4.4, 4.6) | yes | the description's table row for this folder |

- Folder against `17a0a45`: 0 lines changed. Against the merge base: 17 lines (16 added, 1 replaced), one heading added (§4.6), no layer or item removed or retitled, `Suggested.lean` untouched; no gap token or “must provide” contract in this README.
- Pull request text against this head (the description as quoted, up to its cut inside the Notes for review): the row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds; the 35 unit headings of the table are each added at this head, in 16 suppliers (1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1); 24 folders change, with 24 README files and four Lean files, and nothing outside them; 25+4+1+7=37. Since `17a0a45` only `ArithmeticKTheoryPartII/README.md` (one sentence, a hypothesis reworded) and `EllipticCurveModularityTotallyReal/README.md` (§§2.2, 2.4 and its contracts) changed; the description's sentences on §2.2(b) and on §6.14 still hold, the one on §2.4 is C01.
- Source locators checked: none new; the folder is unchanged and the seeded sample falls in no changed passage.
- Library declarations opened: none new this round.
- Cross-roadmap citations resolved: 3 (table above), at main and at this head.
- Dependency check, run as prescribed: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Trial merge of this head with `main` (`52bd742`): no conflict; `main` has not changed this folder since the merge base.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII (as in the review of `17a0a45`; no folder of the three lists changed its ownership since); the Lubin–Tate dual-exponential law for local units at an inert prime is owned here and consumed by InertAnticyclotomicCMMainConjecture §2.2; nothing else shared. No cited id is dropped by an open pull request; no other open pull request conflicts with this one in this folder (#4628 and #4629 conflict with it in other folders).

Source independence: changed passages only; the folder is unchanged since `17a0a45`, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.
- The part of the pull request's description after the cut of the quoted text (inside its Notes for review): not read; whether it names LocalGaloisDeformationRings §4.16 as a supplier newly cited by EllipticCurveModularityTotallyReal §2.2(b) could not be seen.

## Source issues

- none

## For the human reviewers

- none
