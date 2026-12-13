# Review of CongruenceSpectralGap (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `6844336`: the *Needs:* lines of §§2.0 and 2.1 now name AutomorphicLFunctionsAndLocalFactors Layer AL.1 in the form `main` uses, and every citation on both lines resolves to a section that states what is used. The description was rewritten and its counts (139, 106 units in 27 suppliers, 51 READMEs and seven Lean files) and its paragraph on this folder hold at this head. No finding; one small correction, on a single sentence of the description about three other open pull requests, and two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — The description says #4186, #4189 and #4349 conflict with `main`; at their live heads they do not

A reader planning the merge order is told that three pull requests must first be reconciled with `main`. Under "Notes for review" the description says "#4186, #4189 and #4349 conflict with `main` itself."

Trial merges of the live heads (#4186 `3ff8657`, #4189 `0f69c91`, #4349 `7af3054`) with `main` at `923ab9f` and at `be44b35` give no conflict for any of the three, and none with this head either; GitHub reports all three as mergeable. The rest of what the previous review asked for is in place: the description now says that #4396 and #4628 are on `main`, that #4629 conflicts with this pull request in two READMEs (ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII, which the trial merge with `1fc077c` confirms, with none in this folder), and that the *Needs:* lines of §§2.0 and 2.1 here carry this pull request's text with main's citation form.

The text that would be right: "#4186, #4189 and #4349 merge with `main` and with this head without conflict."

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `6844336`) had no finding (R). Its other remarks:
- C01 — partly repaired: the description now has #4396 and #4628 on `main` and #4629 conflicting in two READMEs; "#4186, #4189 and #4349 conflict with `main` itself" is still stale; written again above.
- N01 — not repaired: 29 lines still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.0 *Needs:* line, changed clause "AutomorphicLFunctionsAndLocalFactors Layer AL.1 rank-one local functional equation and explicit epsilon factors" | headings of Layer AL.1 at this head; the Check of §2.0 at m=1 | AL.1.3.2 states `Z(f̂,χ⁻¹,1−s)=γ·Z(f,χ,s)`; AL.1.3.5 gives explicit ε. §2.0: |τ(χ)q^(−1/2)|=√q/√q=1; m=2: q²/q²=1 | resolves; consistent | none |
| §2.1 *Needs:* line, changed clause "AutomorphicLFunctionsAndLocalFactors Layer AL.1 Canonical archimedean factors" | heading AL.1.4 and unit AL.1.4.2 | `Γ_R(s)=π^(−s/2)Γ(s/2)`, `L_R(s,sgn^a|·|^t)=Γ_R(s+t+a)`: the gamma factor A of §2.1 is a product of these | resolves | none |
| Both changed lines against `main` | diff of the folder against `main` and against `6844336` | 2 insertions, 2 deletions since `6844336`; the two clauses now read as on `main`; folder against the merge base still 22/22, no heading or declaration changed | the change is the adoption of main's citation form | none |
| Description: "139" in the title; "121 gap declarations become ordinary citations"; "18 declarations closed by statements of the consumer" | sum | 121+18=139 | agree | none |
| Description: "106 new units in 27 supplier roadmaps" | the table of new units, row by row | 27 rows; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4=106 | agree | none |
| Description: "README files (51) and seven Lean files" | names of files changed against the merge base | 51 `README.md`, 7 `Suggested.lean`, no other file; 51 folders | agree | none |
| Description: this folder's `gap:form-rayleigh-core` closed by §0.4; the four other contracts cited | the folder's diff against the merge base | 0 `gap:` tokens; §0.4 *Needs:* without the label; AutomorphicFormsOnReductiveGroups §4.7 and AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7 all in the description's table and present as headings | true | none |
| Description: "#4186, #4189 and #4349 conflict with `main` itself" | trial merges of `3ff8657`, `0f69c91`, `7af3054` with `main` (`923ab9f`, `be44b35`) and with this head | 0 conflicts in all nine merges | stale | C01 |
| Description: #4629 "conflicts with this pull request in two of them" | trial merge of `1fc077c` with this head | conflicts in ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII only | true | none |

The rows for the untouched statements stand as in the previous review, of `6844336`.

Supplier citations of the two changed *Needs:* lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.9 | yes | yes | block factors and positivity of the self-pair factor |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.10 | yes | yes | unramified twists, principal-series multiplicativity, conductor-one twists |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.6.4 | yes | yes | nonnegative coefficients and positive residue |
| §2.0 | AutomorphicSpectralTheory §7.0b, Unitary induction classification | yes | yes | bold unit inside §7.0b; finite places, characteristic zero |
| §2.0 | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes | yes | Layers SR.2 and SR.3 |
| §2.0 | SmoothRepresentationsOfLocalGroups SR.5.2, Segments and their two representations | yes | yes | bold unit inside SR.5.2 |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3 (four titled units) | yes | yes | AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.6.1 |
| §2.0 | AutomorphicLFunctionsAndLocalFactors Layer AL.1 rank-one local functional equation and explicit epsilon factors | yes | yes | AL.1.3.2 and AL.1.3.5; changed clause |
| §2.1 | AutomorphicLFunctionsAndLocalFactors AL.3.9.7 | yes | yes | the Rankin–Selberg analytic card, prime twists of a self-pair |
| §2.1 | AutomorphicLFunctionsAndLocalFactors AL.3 (titled units) | yes | yes | AL.3.4.2, AL.3.2.3, AL.3.3.1, AL.3.6.1–AL.3.6.3, AL.3.9.4 |
| §2.1 | AutomorphicLFunctionsAndLocalFactors Layer AL.1 Canonical archimedean factors | yes | yes | AL.1.4 and AL.1.4.2; changed clause |
| §2.1 | AutomorphicFormsOnReductiveGroups §2.6 | yes | yes | explicit GL₂ modules and the generic unitary dual |

- Change read: 4 lines (2 insertions, 2 deletions) in `TauCetiRoadmap/CongruenceSpectralGap/README.md` since `6844336`; `Suggested.lean` unchanged. The files changed outside the folder since then come from the merge of `main` and from the pull request's own other folders.
- Source locators checked against the text: 0 this round (the changed clauses carry no source locator, and no sampled target's statement changed).
- Library declarations opened: `TauCeti.LSeries.wienerIkehara`, named on the changed line of §2.1, in `TauCeti/NumberTheory/LSeries/WienerIkehara/SharpCutoff.lean` at the pin.
- Cross-roadmap citations resolved: 12 rows above, against the suppliers at this head.
- Pull request text: title and live description (188 lines) read where they name this roadmap, count the whole change or describe other pull requests' conflicts with it; the sentences about the other folders were left to those folders' reviews.
- Trial merges: live heads of #4186, #4189, #4349, #4629, #2772 and #5417 with `main` and with this head; in this folder no conflict with any.
- Dependency check: `depcheck: 35 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check of this folder passed; the count of files changed outside the folder is the pull request's own other folders. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared changes, the change being two citation clauses. No id this README cites is dropped by an open pull request, and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, which §2.1 cites, is also added by #3027 with another subject: the second to merge renumbers its addition and its citations (the description says so).

Source independence: changed passages only, 2 passages (the two citation clauses), which carry no source wording, compared with 0 sources, none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390), §2.1 (§2.1 pp.391–392, Lemma 2.1 pp.392–394) and §3.3 (Lemma 3.1 p.396); the sentences are untouched.
- The description's counts of 28 consumer roadmaps, of 104 and 17 citations and of 6 contracts that stay declared were not recounted; its sentences about the other roadmap folders of this pull request were not checked here: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
