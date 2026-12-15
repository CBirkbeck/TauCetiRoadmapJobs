# Review of CongruenceSpectralGap (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`: the folder is identical, and this round read the pull request's title and description against the head. No finding and no small correction: the previous correction is repaired, and the title's count, the file counts and the sentences about this roadmap agree with the head. Two format notes are carried over, neither blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert` and its comparison lemmas (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `bdfdddf`) had no finding (R). Its other remarks:
- C01 — repaired: the description now reads "#4186, #4189 and #4349 merge with this head without conflict"; trial merges of their heads (`cc61efe`, `0358ca1`, `0c278c5`) with `05a3627` give 0 conflicts each.
- N01 — not repaired: 29 lines of `README.md` still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.4 (cited by the description): operator-domain and form-domain Rayleigh infima agree on nonzero mean-zero vectors, by spectral truncation | Δ = multiplication by n on ℓ²(ℕ≥1), u_n = n^(−1.2) | Σn·n^(−2.4) = Σn^(−1.4) < ∞ (form domain); Σn²·n^(−2.4) = ∞ (not operator domain); truncation tail Σ_{n>R}(1+n)n^(−2.4) ≈ 2.5·R^(−0.4) → 0 | truncations converge in form norm; quotients converge | none |
| Description: `gap:form-rayleigh-core` "closed by §0.4"; "the label leaves the *Needs:* line of §0.4"; contract paragraph replaced by a sentence naming the route | §0.4 *Needs:* and the UnboundedOperators contract at head; README at the merge base | head: "§§0.2–0.3; SelfAdjointSpectralTheory SA-E01–SA-E13; UnboundedOperators UO-A01–UO-A03 and UO-D06"; contract sentence names UO-D06, UO-A01–UO-A03, truncation; 0 `gap:` tokens (5 at base) | true | none |
| Title and description: "154" closed declarations; "129 … citations" and "25 … closed by statements of the consumer" | (README, slug) pairs of `gap:` tokens, merge base `72435ad` against head | 1032 at base, 878 at head, difference 154; 129 + 25 = 154; 107 + 22 = 129 | agree | none |
| Description: "changes 51 README files and twelve Lean files" | file names changed against the merge base | 51 `README.md`, 12 `Suggested.lean`, nothing else | agree | none |
| Description: the four other closures of this folder are among the citations of new units (New units list: AutomorphicFormsOnReductiveGroups §4.7; AutomorphicLFunctionsAndLocalFactors §§AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7) | headings in the two suppliers at head | §4.7 "Principal-level Maass forms and the adelic Casimir"; AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7 are headings with the titles this README quotes | resolve | none |
| Description: "#4186, #4189 and #4349 merge with this head without conflict"; #3027 adds another §AL.3.9.7 | trial merges with `05a3627` | 0, 0, 0 conflicts; #2772 (`69e4207`), #5417 (`0cf3975`) and `main` (`c690ce3`) also 0 | true | none |

The rows for the untouched statements stand as in the previous review, of `bdfdddf`.

- Change read: 0 lines in the folder since `bdfdddf`; against the merge base the folder differs by 22 insertions and 22 deletions in `README.md`, no heading and no Lean declaration removed or added, no layer removed or retitled.
- Suppliers: AutomorphicLFunctionsAndLocalFactors, AutomorphicFormsOnReductiveGroups and UnboundedOperators are unchanged since `bdfdddf`. No section of this folder changed, so there is no citation table this round.
- Source locators checked against the text: 0 this round (no statement changed).
- Library: pins unchanged (Tau Ceti `f98bd9c`, Mathlib `9a422c5`); no declaration opened anew.
- Pull request text: title and live description (187 lines, about 64,900 characters) read where they name this roadmap (the closure by §0.4, the list of READMEs whose lines main's citation revision also changed, the shared-folder line), count the whole change, or describe other pull requests against this folder.
- Dependency check: `depcheck: 29 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared, and no statement of the folder changed. No id this README cites is dropped by an open pull request, and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, which §2.1 cites, is also added by #3027 with another subject: the second to merge renumbers its addition and its citations (the description says so). SmoothRepresentationsOfLocalGroups §SR.5.4, added by this pull request and by #5277, is not cited by this README.

Source independence: changed passages only, 0 passages (the folder did not change), compared with 0 sources, none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390), §2.1 (§2.1 pp.391–392, Lemma 2.1 pp.392–394) and §3.3 (Lemma 3.1 p.396); the sentences are untouched.
- The description's counts of 106 new units, 27 supplier roadmaps and 28 consumer roadmaps, and its sentences about the other roadmap folders of this pull request, were not checked here: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
