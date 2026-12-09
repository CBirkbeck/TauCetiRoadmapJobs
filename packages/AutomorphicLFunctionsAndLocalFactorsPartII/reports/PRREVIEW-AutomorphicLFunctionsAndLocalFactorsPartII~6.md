# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 2cecffc)

**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `70e094a`, together with the pull request's title and description read against this head. The change repairs the earlier small correction on the attribution of Jacquet–Liu's Lemmas 3.2 and 3.3 to Chen and adds Chen's paper to the references; both agree with JL18 p.9 and with the journal's record. The title and description agree with the head for this folder. No finding; one small correction and one format note, both about untouched text and carried from the previous review, neither blocking. The second owner of the local converse theorem (LocalFactorsOfTwistsAndTypes §6.4) stays on record as a deferred finding. Nothing is left for the human reviewers.

## C01 — Untouched text: README §10.2, the *Needs:* line (line 1672) omits the supercuspidal converse theorem its cited proof uses, which §10.8 provides

The support statement of §10.2 cites HEN02 Proposition 1.9 and its proof in §§5.2–5.3. For supercuspidal π that proof (HEN02 §5.3, p.602) uses Théorème 1.4, the supercuspidal local converse theorem, which is the supercuspidal case of §10.8. The *Needs:* line of §10.2 lists §6.6, EndoscopicTransferAndUnitaryTraceComparison §10.29, §5.2, Layer AL.3 and §SR.3.3 only. Since the route of §10.8 does not use §10.2, adding "§10.8 (supercuspidal case)" to that line creates no cycle. This is for a separate pull request.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

106 lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the route of §10.8 reads "(JL18, Lemmas 3.2–3.3, p.9, both quoted there without proof from CHEN06, Lemma 3.1 and Proposition 3.1)", and the references carry a CHEN06 entry.
- C02 — not repaired: untouched text; line 1672 still lists "§6.6; EndoscopicTransferAndUnitaryTraceComparison §10.29 …; §5.2 …; Layer AL.3 …; §SR.3.3" only. Carried as C01 above.
- N01 — not repaired: untouched text; 106 lines with extraction line numbers. Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8 route, agreement on `N α^t P` for `1 ≤ t ≤ n − 1`, as attributed by the changed sentence | JL18 p.9, Lemmas 3.2 and 3.3; n = 2, t = 1 | JL18: Lemma 3.2 = [Ch06] Lemma 3.1, Lemma 3.3 = [Ch06] Proposition 3.1, range 1 ≤ t ≤ n−1, no proofs; README: the same two locators, same range; n = 2 gives heights 0, 1 = NP, NαP | attribution and range agree | none |
| References entry CHEN06 | Crossref record of DOI 10.1016/j.jnt.2005.12.001; JL18 bibliography [Ch06] | both: J.-P. Chen, same title, J. Number Theory 120 (2006), no. 2, 193–205 | entry correct | none |
| §10.8 statement against the description's overlap note | n = 1 and n ≥ 2; central characters | head: `n ≥ 1`, characteristic 0, ranks ≤ max(1, n−1), no central-character hypothesis, Weil–Deligne form; §6.4 on `main`: n ≥ 2, equal central characters | description agrees with both | none |

The rows for the untouched statements stand as in the previous review, of `70e094a`.

- Source locators checked against the text: 2 (JL18 Lemmas 3.2–3.3, printed p.9, JL18 lines 408–414; JL18 bibliography entry [Ch06], JL18 lines 1414–1415). The seeded targets lie outside the changed passages and were not re-read.
- Bibliographic records opened: 1 (Crossref, DOI 10.1016/j.jnt.2005.12.001).
- Cross-roadmap citations resolved: 1 (RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes §6.4 on `main` and at this head: `n ≥ 2`, same central character; it does not cite §10.8, so D01 stands). The changed passages add no cross-roadmap citation.
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.
- Pull request's text against this head: 37 files changed, all `README.md` ("README files only (37); no Lean file changes"); the new-units table sums to 55 units in 12 suppliers and lists §10.8 for this roadmap; the sources note names HEN02 §1.9, JL18 and CHEN06 (Lemma 3.1, Proposition 3.1, cited by locators alone) as the head does; SmoothRepresentationsOfLocalGroupsPartII is cited by this README at the head and not on `main`; Scope and ownership names §10.8; this README does not cite LocalFactorsOfTwistsAndTypes. The part of the description after the cut of the quoted text was not read.
- Record: 11 layers at the merge base, none removed or retitled; changes outside the folder are the pull request's own 36 other folders.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (on `main` and at this head), AutomorphicSpectralTheory (on `main`) and ExceptionalThetaCorrespondencesForG2 (on `main`) as in the previous review; one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. The open pull requests that also change this roadmap's folder merge cleanly or conflict only in other folders.

Source independence: 2 passages compared with 1 source (the changed route sentence and the CHEN06 references entry against JL18 p.9 and its bibliography), changed passages only; none shared beyond the title of the cited paper. Largest share CFK, as in the previous review. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06 (the proofs of JL18 Lemmas 3.2–3.3): paywalled and cited by its locators alone; the locators Lemma 3.1 and Proposition 3.1 were read only as JL18 p.9 gives them.
- CFK22, KAP23, YAM14, GARRETT: cited by locator alone; the change does not touch them.

## Source issues

- none

## For the human reviewers

- none
