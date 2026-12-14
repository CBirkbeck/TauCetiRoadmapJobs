# Review of PadicFamilies (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `5a55bde`, whose subject is the pull request's title and description: accepted, with no finding, no small correction and no format note. Every sentence of the title and description that bears on PadicFamilies holds at this head (one new unit, §5.15, three sentences added to the folder's own lists, no section removed or renumbered, no Lean declaration changed), and the counts the text gives for the whole pull request were recomputed and agree. The licence question of the earlier reviews is left for the human reviewers.

## Previous findings

- The previous review, of `5a55bde`, raised no finding, no small correction and no format note; the folder is unchanged since, so nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.15, level and character of the families it takes from NoncommutativeAndEquivariantIwasawa §F.9 (the unit the description's table lists) | `F = ℚ`, `p = 2`, `χ = χ₋₇`; `p = 3`, `χ = χ₋₇`; `p = 3`, `χ = ω⁻¹` | `p=2`: `𝔫=7`, `𝔣_2=1`, `𝔠_2=4`, level `7·lcm(1,4)=28`, weight-two character `χ₋₇ω=χ₂₈` of conductor 28. `p=3`, `χ₋₇`: level 21 as in §5.10. `ω⁻¹`: level `lcm(3,3)=3` | agrees with §F.9 and its Checks; odd `p`, `𝔣_p=1` gives the data of §5.10 | none |
| §5.15, fourth bullet, modulus of `χ_S` at weight one | `p = 2`, `χ₋₇` | modulus `7·lcm(1,2)=14`, not 28: weight-one character is `χω⁰=χ`, and the modulus only removes the Euler factor at 2 (`χ₋₇(2)=1`) | consistent with the third bullet's `U_𝔩 − 1` at `𝔩 ∣ 𝔫p` | none |
| Title, "45 declared supplier gaps" | distinct gap tokens per README at the merge base `0d4c554` and at the head | removed: 13 + 12 + 8 + 4 + 3 + 2 + 2 + 1 = 45 in 8 READMEs; none added | title and "Citations in 8 consumer roadmaps", "25 + 2 + 1 + 17" (= 45) agree | none |
| Description, "35 new units in 16 supplier roadmaps" | the table's rows; headings added per README | rows: 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 in 16 rows; PadicFamilies adds one heading, `### 5.15` | agrees | none |
| Description, "README files (24) and eight Lean files" | the files the branch changes against `main` | 32 files: 24 `README.md`, 8 `Suggested.lean`; none of them PadicFamilies' Lean file | agrees | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | NoncommutativeAndEquivariantIwasawa §F.9 | yes, at this head, after §F.5 | yes: the families `M`, `M′`, `S` at level `𝔫·lcm(𝔣_p, 𝔠_p)` with character `χω^(1−k)`, operators, projector, control, duality, finite freeness, for every `p` | unchanged this round; §F.9 names PadicFamilies §5.15 as a consumer |

- The description's sentences on PadicFamilies, each checked at this head: the table row (§5.15, for IntegralIwasawaTheoryPartII and OrdinaryAutomorphicFormsAndModularityLifting §6.16); "the two Hida-localization declarations of PadicFamilies §5.15" (IntegralIwasawaTheoryPartII cites §5.15 in its §§2.6, 3.7, 4.1 and its supplier contract); "§F.9 follows §F.5 with §§F.7 and F.8 unused" (the README has F.0–F.6 and F.9); EllipticCurveModularityPartII's two tokens on PadicFamilies are absent on `main`, at the merge base and at the head; ModularIwasawaMainConjectures keeps `gap:approximant-period-units`, as the table of open declarations says; #3027 is named as also editing PadicFamilies.
- The change the description must state for this folder: a revision of a roadmap on `main` by 18 insertions and 3 deletions; one unit added, none removed, retitled or renumbered; the three changed old lines each grow by one sentence at the end, inside Layer 5's Dependencies, the downstream consumers and the supplier contract for NoncommutativeAndEquivariantIwasawa ("The other changes to suppliers are entries added to their own lists"); no supplier added (NoncommutativeAndEquivariantIwasawa was one already). Nothing left unstated.
- Source locators checked against the text: none this round; no line of the folder changed, so the seeded sample falls in no changed passage.
- Library declarations opened: none; `TauCetiRoadmap/PadicFamilies/Suggested.lean` is unchanged since `5a55bde`.
- Cross-roadmap citations resolved: §5.15 → §F.9 (row above); the three consumers' citations of §5.15 (IntegralIwasawaTheoryPartII §§2.6, 3.7, 4.1; OrdinaryAutomorphicFormsAndModularityLifting §6.16; NoncommutativeAndEquivariantIwasawa's consumer line), all at this head; the three roadmaps are on `main`.
- Dependency check: `depcheck: 28 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else. The other automatic checks pass, apart from the two set aside below.
- Overlaps: #3027 and #5417 also change this README and merge cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none. SmoothRepresentationsOfLocalGroups §SR.5.4 is added both here and by #4856 (the second to merge renumbers its addition and its citations), which the description says; PadicFamilies does not cite it.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared (as in the previous review: OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16 consume §§5.10–5.13 and §5.15, which PadicFamilies owns).

Source independence: 0 passages compared (changed passages only: the folder has no changed passage since `5a55bde`); largest share of linked citations Hida, 37, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: §5.15 extends to `p = 2` and to characters ramified above `p` the Hilbert Hida families and Eisenstein localization that Dasgupta–Kakde–Ventullo (2018) use for the Gross–Stark conjecture; the other layers rest on Hida (1986, 1988), Emerton–Pollack–Weston (2006) and Kings–Loeffler–Zerbes (2017). From the README's citations, with DKV read.

## Not verifiable

- The Annals text of Dasgupta–Kakde–Ventullo that §5.15 cites was not read (arXiv v1 was, by an earlier review); the journal's equation numbers (50)–(51) and p. 857 were not seen.
- The description's sentences about the other 23 folders were checked only through the counts above; each folder has a review of its own.

Automatic checks set aside as false positives: the anchor on the line before the heading of §4.0 is the former anchor of a retitled heading, kept for links to it, and is already on `main`; the changes reported outside the folder all lie in the 23 other roadmap folders that this pull request owns and that are reviewed separately.

## Source issues

- none

## For the human reviewers

- Licence: the README cites Dasgupta–Kakde–Ventullo through the Annals' free PDF on annals.math.princeton.edu (in `## References` of `TauCetiRoadmap/PadicFamilies/README.md`), a host this review could not classify; the arXiv v1 text (1605.08169v1) was read instead.
