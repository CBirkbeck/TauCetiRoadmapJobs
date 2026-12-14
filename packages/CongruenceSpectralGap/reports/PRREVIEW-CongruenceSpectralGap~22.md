# Review of CongruenceSpectralGap (pull request #4856 at a2703e5)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a3c0f35`: the folder is unchanged, and this round read the title and the description as they stand now. Their counts (149 = 128 + 21, 106 units in 27 suppliers, 51 READMEs and eight Lean files), their paragraph on this folder and their sentence on #4186, #4189 and #4349, which the previous review asked for, all hold at this head. No finding and no small correction; two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert` and its comparison lemmas (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `a3c0f35`) had no finding (R). Its other remarks:
- C01 — repaired: the description now reads "#4186, #4189 and #4349 merge with main and with this head without conflict"; no sentence says that they conflict with `main`.
- N01 — not repaired: 29 lines still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.4, equal operator-domain and form-domain Rayleigh infima (the statement the description's paragraph on this folder cites) | multiplication by λ on L²([1,∞)), u=λ^(−1.2) | ∫λ·u²=∫λ^(−1.4)<∞, ∫λ²u²=∫λ^(−0.4)=∞: u in the form domain only; truncation error ∫_R^∞λ^(−1.4)=R^(−0.4)/0.4→0 | the route's truncation step holds where the two domains differ | none |
| Title "Close 149"; "128 gap declarations become ordinary citations: 107 of the new units and 21 of what main or the pins had"; "21 declarations closed by statements of the consumer" | sums | 107+21=128; 128+21=149 | agree | none |
| Description: "106 new units in 27 supplier roadmaps" | the list under "New units", row by row | 27 rows; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4=106 | agree | none |
| Description: "changes 51 README files and eight Lean files" | names of files changed against the merge base `66d1f26` | 51 `README.md`, 8 `Suggested.lean` (the eighth, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, is named), no other file | agree | none |
| Description: "6 contracts stay declared and gain one sentence" | the first bullet of "Gaps that stay declared" | 6 tokens in 5 roadmaps | agree | none |
| Description: `gap:form-rayleigh-core` "is closed by §0.4 … The contract paragraph is replaced by a sentence naming that route, and the label leaves the *Needs:* line of §0.4" | the folder's diff against the merge base; §0.4 and the UnboundedOperators contract at head | merge base: 5 `gap:` tokens; head: 0. §0.4 *Needs:* reads "UO-A01–UO-A03 and UO-D06" with no label; the contract sentence names the truncation route | true | none |
| Description: the four other gaps of this folder become citations of new units | head headings in the suppliers; the "New units" list | AutomorphicFormsOnReductiveGroups §4.7 and AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7 are headings at head and are listed | true | none |
| Description: this folder "was also edited by #4628, on main … each of those lines has this pull request's text with main's citation forms" | *Needs:* lines of §§2.0 and 2.1 at head | both name "AutomorphicLFunctionsAndLocalFactors Layer AL.1 …" and the new AL.3 units; folder unchanged since `a3c0f35` | true | none |
| Description: "#4186, #4189 and #4349 merge with main and with this head without conflict" | the previous review's nine trial merges | 0 conflicts | true (the previous C01, applied) | none |

The rows for the untouched statements stand as in the previous review, of `a3c0f35`.

- Change read: 0 lines in the folder since `a3c0f35`; against the merge base still 22 insertions and 22 deletions in `README.md`, no heading and no Lean declaration removed or added.
- Suppliers changed outside the folder since `a3c0f35` that this README cites: AutomorphicSpectralTheory (three lines, in §§1.10a and 6.24 and its supplier contracts) and SmoothRepresentationsOfLocalGroups (§SR.3.5 and one page locator). The units cited here (AutomorphicSpectralTheory §7.0b "Unitary induction classification", §§0.5b, 0.6–0.7, 1.16a, 4.8; SmoothRepresentationsOfLocalGroups SR.2–SR.3 for induction and SR.5.2 "Segments and their two representations") are untouched; no changed section of this folder cites another roadmap, so there is no citation table this round.
- Source locators checked against the text: 0 this round (no statement changed).
- Library declarations opened: `Set.clippedBottom`, `Set.clippedBottom_eq_sInf_insert` in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean` at the pin (for N02).
- Pull request text: title and live description (184 lines, read in full where they name this roadmap, count the whole change, or describe other pull requests against this folder); the sentences about the other folders were left to those folders' reviews.
- Merge with `main`: no conflict in this folder; `main` has since changed only `PROGRESS.md` and `STATUS.md` there, which this pull request does not touch. #2772 and #5417, which also change this folder, merge cleanly with this head.
- Dependency check: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check of this folder passed (the files changed outside the folder are the pull request's own other folders). Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared, and nothing in the folder changed. No id this README cites is dropped by an open pull request, and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, which §2.1 cites, is also added by #3027 with another subject: the second to merge renumbers its addition and its citations (the description says so).

Source independence: changed passages only, 0 passages (the folder is unchanged), compared with 0 sources, none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390), §2.1 (§2.1 pp.391–392, Lemma 2.1 pp.392–394) and §3.3 (Lemma 3.1 p.396); the sentences are untouched.
- The description's count of 28 consumer roadmaps and its sentences about the other roadmap folders of this pull request were not checked here: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
