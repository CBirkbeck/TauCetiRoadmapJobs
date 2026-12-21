# Review of CiFieldsAndArtinsConjecture (pull request #7234 at d21e07f)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the one line changed in the folder since `82a9a7b`, the `core = true` key of `metadata.toml`, which repairs the previous small correction; no statement changed. There is one small correction (the description still describes the state before GaloisCharacterizationOfPadicallyClosedFields reached main) and one format note carried over, neither blocking. The humans are asked about the unsourced "for systems" forms, the sources that could not be read, and the dependency on a roadmap that is still an open pull request.

## C01 — The description still speaks of #7245 as open and of a "planned" roadmap that the head no longer calls planned

A reader of the description is told of a merge-order question that no longer exists. Under "Other roadmaps touched" it says "GaloisCharacterizationOfPadicallyClosedFields is still called planned there", and the paragraph "Merge order with #7245" says that whichever of the two merges second will be rebased on the first. That roadmap is on main now, and this branch has merged main: at this head neither `TauCetiRoadmap/AxKochenErshov/README.md` nor `TauCetiRoadmap/PadicallyClosedFields/README.md` contains the word "planned", and the latter's overview and Downstream consumers name both roadmaps as existing. The description also leaves out two things the pull request now carries: the record `goals/fingerprint-changes/AxKochenErshov-16a982cb.toml`, which classifies the edits to the two consumer READMEs as editorial, and the `core = true` key.

Replace the sentence and the paragraph by, for instance: "GaloisCharacterizationOfPadicallyClosedFields is on main; this branch has merged it, and neither README calls either roadmap planned. The edits to the two READMEs are recorded as editorial in `goals/fingerprint-changes/AxKochenErshov-16a982cb.toml`."

## N01 — §1.3 narrates how the text was written

In the first step of §1.3 (line 218), "the page was not read for this roadmap" describes the writing of the roadmap rather than the mathematics; the sentence is unchanged at this head. "This step is Lang 1952, p.384, cited by its locator alone; Greenberg's Note 1 gives no more than the reference" says the same and stays true.

## Previous findings

- none: the previous report, of `82a9a7b`, had no finding (R01 of the review before it was recorded there as repaired, and Layer 0 is unchanged since).
- Its small correction C01 (no `core` key) — repaired: `metadata.toml` reads `topic = "math.LO"`, then `core = true`.
- Its format note N01 (§1.3) — not repaired: line 218 still reads "the page was not read for this roadmap"; written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 Chevalley–Warning for systems (a statement of the roadmap the `core` key now marks; the diff changes no statement) | `𝔽₂`, norm form `x² + xy + y²`, `n = 2`; `x² + xy + y² + z²`, `n = 3`; `r = 0` | `n = 2`: values `1, 1, 1` off the origin, one zero, `2 ∤ 1`, and `2 > 2` fails; `n = 3`: zeros `(0,0,0), (1,0,1), (0,1,1), (1,1,1)`, count `4`, `2 ∣ 4`; `r = 0`: `n ≥ 1`, any `x ≠ 0` | sound; bound sharp as the Check says; Mathlib hypothesis `∑ totalDegree < card σ` matches | none |

The rows for the untouched statements stand as in the previous review, of `82a9a7b`.

No section of the roadmap changed, so no supplier citation was added or changed; the citation table of the previous review stands.

- Change read: `git diff 82a9a7b d21e07f` on the folder is one inserted line in `metadata.toml`; `README.md` and `Suggested.lean` are identical to the head read before.
- Core key: the roadmap builds `C_i` fields and the Ax–Kochen transfer (logic and number theory), a core area; `core = true` is right, and it follows the topic line.
- Outside the folder: against main the pull request changes only this folder, `TauCetiRoadmap/AxKochenErshov/README.md`, `TauCetiRoadmap/PadicallyClosedFields/README.md` and its own fingerprint record; nothing else.
- Library declarations opened at the pin: 1, `char_dvd_card_solutions_of_sum_lt` (`Mathlib/FieldTheory/ChevalleyWarning.lean`).
- Dependency check: `depcheck: 68 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; GeometricMotivicIntegration §1.1 is read at the head of the open pull request that adds that roadmap, where it exists. The check of signs on citations: `0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else. Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read PadicallyClosedFields (main and its open revision), GaloisCharacterizationOfPadicallyClosedFields (now on main), AxKochenErshov, LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII; `C_i` fields for single forms, Lang–Nagata, algebraic extensions, Tsen–Lang: owner QuadraticFormInvariantsPartII Layer 5, cited; Greenberg's theorem: owner GeometricMotivicIntegration §1.1, cited; nothing else shared, and no open pull request drops an id this roadmap cites.

Source independence: changed passages only: the diff adds no prose, so 0 passages compared; the previous comparison stands (6 passages with Greenberg 1966, none shared; largest share Greenberg, about 8 of about 30 locators; contents independent). Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read.

Research link: the headline targets are Ax–Kochen 1965 (Artin's conjecture for almost all `p`, lifting), Ax–Kochen 1966 (computable exceptional set), Greenberg 1966 (`k((t))`, read) and Lang 1952 with Nagata 1957 (Tsen–Lang); rests on the README's references and on Greenberg's text.

Scope: mainstream mathematics — Greenberg, Publ. Math. IHÉS 31 (1966), read on Numdam; Ax–Kochen, Amer. J. Math. 87 (1965) and Ann. of Math. 83 (1966), DOIs resolve to JSTOR; Fried–Jarden and Serre, Springer, paywalled. No cited work is the pull request author's; Mathlib has Chevalley–Warning, `Padic`, `WittVector`.

## Not verifiable

- As in the previous review, nothing new: Ax–Kochen I and III (JSTOR only), Fried–Jarden §21.2 and Serre (Springer, paywalled), Lang 1952, Nagata 1957, Terjanian 1966 (no legal copy found). No locator changed at this head.

Automatic checks set aside as false positives: the scan of backticked names reports `IsCi.of_trdeg` in the supplier contracts as a name `Suggested.lean` does not declare; it is QuadraticFormInvariantsPartII's declaration, cited there as that roadmap's.

## Source issues

- none

## For the human reviewers

- The description says the "for systems" forms of §§0.3, 0.4 and 1.2 (several degrees) are the author's adaptations of Fried–Jarden Prop. 21.2.12 and Greenberg Thm. 2; no locator states them. The variable counts were recomputed in the previous review and hold.
- Not tested: Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read; wording and arrangement were compared with Greenberg 1966 only, the source with the largest share.
- This roadmap depends on GeometricMotivicIntegration §1.1, which exists only in another author's open pull request (#7175); the citation resolves at that head, and this pull request should merge after it.
- Tsen's `C_1` statement stands in SchemeAndStackFoundations §2.16 and, as a case, in QuadraticFormInvariantsPartII §5.6; §0.4 here adds the systems form and names both (`TauCetiRoadmap/CiFieldsAndArtinsConjecture/README.md` lines 147–149).
