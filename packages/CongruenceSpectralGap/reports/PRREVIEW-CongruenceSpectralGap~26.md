# Review of CongruenceSpectralGap (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `05a3627`: the folder is identical, and this round read the pull request's title and description, as they stand now, against the head. No finding and no small correction: the title's count of 187, the split 140 + 47, the 29 consumer roadmaps, the file counts (51 README files, fifteen Lean files) and the sentences about this roadmap agree with the head. Two format notes are carried over, neither blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert` and its comparison lemmas (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `05a3627`) had no finding (R) and no small correction. Its other remarks:
- N01 — not repaired: 29 lines of `README.md` still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary and §5.3 (cited by the description's sentence on this roadmap): the parameter bound at m = 3 gives λ ≥ 21/100, at m = 2 only 4/25 | m = 3 and m = 2 in `1/2 − 1/(m²+1)`, with λ = 1/4 − r² | m = 3: 2r ≤ 1/2 − 1/10 = 2/5, r ≤ 1/5, λ ≥ 1/4 − 1/25 = 21/100. m = 2: r ≤ 1/2 − 1/5 = 3/10, λ ≥ 1/4 − 9/100 = 4/25 | agree with the README | none |
| Title and description: "187" closed declarations; "140 … citations" and "47 … closed by statements of the consumer" | `gap:` slugs and "must provide" contracts per README, merge base `5cf9e1b` against head | 935 (README, slug) pairs at base, 755 at head, 180 gone, 0 new; plus 7 unlabelled contracts of GSp4NonregularModularityLifting (19 → 12 "must provide" lines, 3 + 4 in the description); 180 + 7 = 187 = 140 + 47 | agree | none |
| Description: "Citations in 29 consumer roadmaps" | READMEs that lose at least one declaration | 28 lose a `gap:` slug; GSp4NonregularModularityLifting loses unlabelled contracts only; 29 | agree | none |
| Description: "changes 51 README files and fifteen Lean files" | file names changed against the merge base | 51 `README.md`, 15 `Suggested.lean`, nothing else | agree | none |
| Description: `gap:form-rayleigh-core` "closed by §0.4"; "the label leaves the *Needs:* line of §0.4"; contract paragraph "replaced by a sentence naming that route" | §0.4 *Needs:* and the UnboundedOperators contract at head; the README at the merge base | head *Needs:* "§§0.2–0.3; SelfAdjointSpectralTheory SA-E01–SA-E13; UnboundedOperators UO-A01–UO-A03 and UO-D06"; contract sentence names UO-D06, UO-A01–UO-A03, truncation; 0 `gap:` tokens at head, 5 slugs at base | true | none |
| The folder's four other closures (citations of new units) | headings in the two suppliers at this head | AutomorphicFormsOnReductiveGroups §4.7 "Principal-level Maass forms and the adelic Casimir"; AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7, with the titles this README quotes | resolve | none |

The rows for the untouched statements stand as in the previous review, of `05a3627`.

- Change read: 0 lines in the folder since `05a3627`; against the merge base (`5cf9e1b`) the folder differs by 22 insertions and 22 deletions in `README.md`, no heading and no Lean declaration removed or added, no layer removed or retitled.
- Suppliers since `05a3627`: AutomorphicFormsOnReductiveGroups changed in §§2.x and its lists, with no line of §4.7; AutomorphicLFunctionsAndLocalFactors gained AL.4.1.3 and a reference, with AL.3.3.9, AL.3.3.10, AL.3.6.4 and AL.3.9.7 untouched. No section of this folder changed, so there is no citation table this round.
- Source locators checked against the text: 0 this round (no statement changed). Venues read for the scope line: gj78 and katz-gkm from their title pages (gj78 line 9, katz-gkm lines 9–16 and 30).
- Library: pins unchanged (Tau Ceti `f98bd9c`, Mathlib `9a422c5`); `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean` is present at the pin.
- Pull request text: the title and the quoted description, up to its cut, read where they name this roadmap, count the whole change, or describe its files.
- Dependency check: `depcheck: 42 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).
- Other open pull requests on this folder: #2772 and #5417, both reported to merge cleanly with this head.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared, and no statement of the folder changed. No id this README cites is dropped by an open pull request, and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, which §2.1 cites, is also added by #3027 with another subject: the second to merge renumbers its addition and its citations.

Source independence: changed passages only, 0 passages (the folder did not change), compared with 0 sources, none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

Scope: mainstream mathematics — headline: Luo–Rudnick–Sarnak, Geom. Funct. Anal. 5 (1995), DOI resolves to Springer, page not readable; Gelbart–Jacquet, Ann. Sci. ÉNS 11 (1978), read on its Numdam title page; Katz, Annals of Mathematics Studies 116, Princeton 1988, read on its title page; Rudnick–Sarnak, Duke Math. J. 81 (1996), by DOI redirect. No source is the pull request author's.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390), §2.1 (§2.1 pp.391–392, Lemma 2.1 pp.392–394) and §3.3 (Lemma 3.1 p.396); the sentences are untouched. Its venue was taken from its DOI, which resolves to the publisher; the publisher's page asks for a login.
- The description's split of the 140 citations into 107 of new units and 33 of what main or the pins had, its count of 106 new units in 27 supplier roadmaps, its "3 contracts stay declared", and its sentences about the other roadmap folders were not checked here: each folder has a review of its own. What follows the cut of the quoted description was not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
