# Review of CongruenceSpectralGap (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `49e29ba`: the folder is as the previous review accepted it, and this round read the title and the description against it. The title's 113 and what the description says of this folder (the closing of `gap:form-rayleigh-core` by §0.4, the conflicts with #4628 and #4629 in the *Needs:* lines of §§2.0 and 2.1) hold at this head. No finding; one small correction, on sentences of the description about other open pull requests whose heads have moved, and two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — The description's sentences on which open pull requests conflict with `main`, and in how many READMEs #4628 and #4629 conflict with this one, describe earlier heads

A reader planning the merge order from the description is told that five pull requests must first be reconciled with `main`, and is given two lists of conflicting READMEs that are too long. Under "Notes for review" the description says "#4186, #4189, #4349, #4628 and #4629 conflict with `main` and do not contain it yet. #4396 contains `main` and merges with this head without conflict", and that #4629 conflicts with this pull request "in eleven of these READMEs" and #4628 "in ten".

Trial merges at the live heads (#4628 `16fd4ac`, #4629 `9ca8f3b`, #4396 `dc96c28`, #4186 `deba553`, #4189 `1503e09`, #4349 `c10973d`) against `main` at `7364939` give no conflict for any of the six. Against this head, #4396, #4186, #4189 and #4349 merge without conflict; #4628 conflicts in eight READMEs (AbelianSurfacesModularity, AutomorphicSpectralTheory, CongruenceSpectralGap, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentrationPartII, LevelOneAutomorphicFormsForClassicalGroups, LocalLanglandsCorrespondenceForG2, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower) and #4629 in those eight and ExcursionOperatorsAndSpectralActionPartII; neither conflicts any longer in AutomorphicLFunctionsAndLocalFactors or EndoscopicTransferAndUnitaryTraceComparison.

The text that would be right: "#4186, #4189, #4349, #4396, #4628 and #4629 merge with `main` without conflict; the first four also merge with this head without conflict", with "nine" and "eight" for "eleven" and "ten" and the two READMEs taken out of both lists. The paragraph on CongruenceSpectralGap itself needs no change: both heads still conflict with this one in the *Needs:* lines of §§2.0 and 2.1 and nowhere else in this README.

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `49e29ba`) had no finding (R) and no small correction. Its other remarks:
- N01 — not repaired: 29 lines still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Folder at this head against `49e29ba` | diff of the folder between the two commits | 0 insertions, 0 deletions; `Suggested.lean` unchanged | no change | none |
| §0.4 form-domain and operator-domain Rayleigh infima agree (the statement the description says closes `gap:form-rayleigh-core`) | multiplication by n on ℓ²(ℕ≥1), u_n=n^(−3/2); truncations u_R | Σn·n⁻³ finite (form domain), Σn²·n⁻³=Σ1/n diverges (not operator domain); tail Σ_{n>R}(1+n)n⁻³≈1/R+1/(2R²): 0.10 at R=10, 0.010 at R=100 | truncations converge in form norm; quotients converge | none |
| Description: `gap:form-rayleigh-core` "is closed by §0.4 … The contract paragraph is replaced by a sentence naming that route, and the label leaves the *Needs:* line of §0.4" | the folder's diff against the merge base `2c00ae5` | route of §0.4 now cites UO-D06 and UO-A01–UO-A03; *Needs:* line loses the label; contract paragraph replaced by one sentence; 0 `gap:` tokens in the README | true | none |
| Description: "95 gap declarations become ordinary citations" as it bears on this folder | the four other contracts the folder's diff closes | AutomorphicFormsOnReductiveGroups §4.7; AutomorphicLFunctionsAndLocalFactors AL.3.3.9 with AL.3.6.4, AL.3.3.10, AL.3.9.7: 5 headings present at this head, all in the description's table of new units | consistent; no supplier added or dropped | none |
| Title "113" against the description | the description's breakdown | 95 citations + 18 statements of the consumer = 113 | agree | none |
| Description: "85 new units in 26 supplier roadmaps" | the table of new units, row by row | 26 rows; 3+2+3+14+11+1+5+1+1+8+7+1+2+1+2+4+1+1+1+1+1+1+7+2+2+2 = 85 | agree | none |
| Description: "README files (51) and seven Lean files" | names of files changed against the merge base | 51 `README.md`, 7 `.lean`, no other file; 51 folders | agree | none |
| Description: CongruenceSpectralGap "is also edited by #4628 and #4629 … each of those heads conflicts with this one there" | trial merges with `16fd4ac` and `9ca8f3b` | 2 conflict hunks each in this README, at the *Needs:* lines of §2.0 and §2.1; none elsewhere in it | true | none |
| Description: "#4186, #4189, #4349, #4628 and #4629 conflict with `main`"; "eleven" and "ten" READMEs | trial merges of 6 live heads with `main` `7364939` and with this head | 0 conflicts with `main` for all six; with this head 8 READMEs (#4628), 9 (#4629), 0 for the other four | stale | C01 |

The rows for the untouched statements stand as in the previous review, of `49e29ba`.

No section of the folder changed, so there is no changed supplier citation to tabulate; the five supplier sections named in the fourth row were resolved by their headings.

- Change read: 0 lines in the folder since `49e29ba`; the six READMEs changed outside it since then are the pull request's own other folders. Of those this README cites, the changes touch none of the cited ids (ArithmeticLocallySymmetricSpaces ALS.F.6, AutomorphicSpectralTheory §§0.6–0.7, 1.16a, 4.1–4.14a, 7.0b, GL2AutomorphicRepresentationsAndTransfer §R17.4.13): no heading added or removed in the six.
- Source locators checked against the text: 0 this round (no sampled target lies in a changed passage).
- Cross-roadmap citations resolved: 5 headings (row four); the citation resolver lists none as found nowhere.
- Pull request text: title and live description (185 lines) read where they name this roadmap or count the whole change; the sentences about the other folders were left to those folders' reviews.
- Trial merges: 8 live heads (#4628, #4629, #4396, #4186, #4189, #4349, #2772, #5417); conflicts in this README with #4628 and #4629 only.
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed; the note on a bare `import Mathlib` is form only and not raised. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared changes, the folder being unchanged. No id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: changed passages only, 0 passages (the folder did not change), none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched.
- The description's counts of 27 consumer roadmaps, of 84 and 11 citations and of 7 contracts that stay declared were not recounted; its sentences about the other roadmap folders of this pull request were not checked here: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
