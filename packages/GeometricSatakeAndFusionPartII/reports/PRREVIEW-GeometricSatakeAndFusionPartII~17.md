# Review of GeometricSatakeAndFusionPartII (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `bdfdddf`, with the pull request's title and description read against this head. The change replaces the supplier contract for the normality criterion over a discrete valuation ring by a derivation in §0.5 from two Tau Ceti declarations, one Mathlib declaration and SchemeAndStackFoundations §§0.30 and 4.13; the derivation is correct, each declaration says what the text says of it, and §§1.3 and 6.5 now cite §0.5. The description states the change. No finding; one small correction (the supplier gaps inherited from `main`) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The README still declares 29 supplier gaps inherited from `main`

Carried, one fewer: the README has 30 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions; `main` has 43, and this pull request removes 13 and adds none. This pull request is not asked to close the rest. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## N01 — From Layer 6 to the supplier contracts, 48 lines of the README still give locators by line number in a text extraction (the first is in the opening of Layer 6, line 797; the last in the DiamondsAndVStacksPartII contract, line 1252), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Layers 0–5 have none.

## Previous findings

- The previous report, of `bdfdddf`, has no finding.

Of its other remarks: C01 is carried as C01 (the trait-normality contract is closed at this head: no line of the README carries the label, and the contract sentence under SchemeAndStackFoundations is gone). N01 is carried as N01.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §0.5 criterion: X locally noetherian, flat over a DVR with uniformizer π, normal generic fibre, reduced special fibre ⇒ X normal | A = `Z_p[x,y]/(xy−p)` at (x,y,p); controls `Z_p[x]/(x²−p³)` and `Z_p[x,y]/(y²−x³)`; a point of the generic fibre | First: p nonzerodivisor, A/p = `k[x,y]/(xy)` reduced, A[1/p] regular; A normal. Second: A/p = `k[x]/(x²)` not reduced, (x/p)² = p integral, x/p ∉ A. Third: A/p reduced, generic fibre cuspidal, y/x integral ∉ A. Generic point: π unit, A/πA = 0, A[1/π] = A | true; each hypothesis is needed | none |
| Step "A integrally closed in A[1/π]" against `IsIntegrallyClosedIn.of_isLocalization_away` | hypotheses of the declaration | needs x ∈ nonZeroDivisors R, `IsReduced (R ⧸ span {x})`, `IsLocalization.Away x A`; the zero quotient is reduced, so generic-fibre points are covered | agrees with the text | none |
| Step "total ring of fractions of A[1/π] is that of A" against `IsFractionRing.isFractionRing_of_isLocalization` | M = powers of π | needs M ≤ nonZeroDivisors R, `IsLocalization M S`, `IsFractionRing R T`; gives `IsFractionRing S T` | agrees | none |
| Step "A[1/π] integrally closed in its total ring of fractions" | SchemeAndStackFoundations §4.13 | both halves there: normal localisations ⇒ (R₁), (S₂); Noetherian with (R₁), (S₂) ⇒ `IsIntegrallyClosed` | agrees | none |
| Step "A is a domain" against `IsLocalRing.isDomain_of_isIntegrallyClosed` | hypotheses of the declaration | local, Noetherian, reduced, `IsIntegrallyClosed`; A reduced since A ⊂ A[1/π] (π nonzerodivisor) and A[1/π] has domain localisations | agrees | none |
| Gap count | `gap:` labels at merge base and head | 43 at base, 30 at head (29 and `gap:name`); removed: 2 + 2 (citations, pinned declarations), 3 (minuscule), 6 (§§8.5, 8.6) | 13 removed, none added; as the description says | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | SchemeAndStackFoundations §0.30 | yes, on `main` ("Normal schemes, codimension-one points under finite morphisms, ramification at a point") | yes: normal scheme = every stalk an integrally closed domain | used by the new derivation |
| §0.5 | SchemeAndStackFoundations §4.13 | yes ("Regular schemes, resolution of curves, Serre's criterion, Bertini") | yes: Serre's criterion, its two halves, and (R₁)+(S₂) ⇒ integrally closed in the total ring of fractions | used by the new derivation |
| §0.5 | SchemeAndStackFoundations §0.8 | yes ("Flatness over Dedekind bases, …") | yes | untouched item |
| §0.5 | DiamondsAndVStacksPartII §§D10.12, D10.15 | yes ("Proper flat normal schemes over O_E are determined by their v-sheaves"; "Integral models and morphisms with prescribed v-sheaves are unique") | yes | untouched items |
| §1.3 | SchemeAndStackFoundations §§0.17, 0.30 and 4.13 | yes | yes | untouched items; the criterion is now §0.5 |
| §1.3 | GeometricSatakeAndFusion GS0, §0.29 | yes ("Equal-characteristic Schubert models and coefficient comparison") | yes | untouched item |
| §1.3 | ReductiveGroupsPartII RG2.1 | yes ("Layer RG2.1: relative roots and valued root data") | yes | untouched item |
| §6.5 | GeometricSatakeAndFusion GS0, §0.32 | yes ("Integral parahoric ind-properness") | yes | untouched item |
| §6.5 | DiamondsAndVStacksPartII §D10.12 | yes | yes | untouched item |
| §6.5 | SchemeAndStackFoundations §0.8, §§4.7–4.10 | yes (4.7 formal spectrum … 4.10 Grothendieck's existence theorem and algebraization) | yes | untouched items |

- Changed passages read in full: the proof route of §0.5 and its *Needs:* line, the route and *Needs:* line of §1.3, the *Needs:* line of §6.5, the dependencies of Layers 0, 1 and 6, the Mathlib and Tau Ceti contract paragraphs, and the removed contract sentence. One commit since `bdfdddf` touches the folder; `Suggested.lean` and the pins did not change.
- Library declarations opened at the pin: `IsIntegrallyClosedIn.of_isLocalization_away` (TauCeti/RingTheory/IntegralClosure/IntegrallyClosed.lean), `IsLocalRing.isDomain_of_isIntegrallyClosed` (TauCeti/RingTheory/IntegralClosure/LocalRing.lean), `IsFractionRing.isFractionRing_of_isLocalization` (Mathlib/RingTheory/Localization/LocalizationLocalization.lean), `TauCeti.isIntegrallyClosed_of_satisfiesSerreR_one_of_satisfiesSerreS_two` (TauCeti/RingTheory/SerreCondition/Normal.lean); the first four elaborate under `#check` with the types the table gives.
- Cross-roadmap citations resolved: the 10 rows above, all on `main`; none of those suppliers is changed by this pull request. §1.3 citing §0.5 is an earlier layer; no cycle.
- Source locators checked against the text: none this round; the changed passages cite no source and the seeded sample falls in none of them.
- Dependency check: `depcheck: 32 roadmaps, 130 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed on this head.
- Elaboration of `Suggested.lean`: `declaration uses sorry` at the one theorem (line 87) is the only warning.
- The pull request's text, read whole as it stands (65,020 characters, at this head): the title's 154 and the sentence "fpqc-normality-descent and trait-normality citations of pinned declarations in §§7.6 and 0.5" state the change; the four headings and the one declaration the folder gains against the merge base (§§7.9, 8.5, 8.6, the EndoscopicTransferAndUnitaryTraceComparison contract, `flat_standardChainScheme_hom`) are stated; 51 README files and twelve Lean files changed, as it says; no sentence about this folder is contradicted by the head.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII, DiamondsAndVStacksPartII; nothing shared. The criterion of §0.5 is stated in no other roadmap as a section (SchemeAndStackFoundations has its inputs, not the criterion); it is a proof route here, not a new target. #5417 merges cleanly with this head; the two ids that two open pull requests both add are in other folders of this pull request.
- Source independence: changed passages only; 3 passages compared (the §0.5 derivation and the two contract paragraphs) with 0 sources, since they cite none and the derivation is the roadmap's own; largest share KPZ, as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The title's total of 154 across all folders: a plain count of labels removed against the merge base gives 155 over the 27 consumer READMEs, one more than the title at every commit since `bdfdddf`; the difference lies outside this folder, whose share of 13 was verified.

## Source issues

- none

## For the human reviewers

- none
