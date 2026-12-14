# Review of CongruenceSpectralGap (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of 43 changed lines since `a2703e5`: the only change in the folder is the generated `PROGRESS.md` and `STATUS.md`, which arrive with the merge of `main` and are identical to main's; `README.md` and `Suggested.lean` are unchanged, and no supplier section this README cites changed. No finding. One small correction (a sentence of the description about three other pull requests no longer holds against `main` as it is today) and two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — The description's sentence that #4186, #4189 and #4349 merge with main without conflict no longer holds for main as it is now

The description says "#4186, #4189 and #4349 merge with main and with this head without conflict". Trial merges at this head: each of the three (heads `cdb4e53`, `738e6f2`, `eb19bf7`) merges with `bdfdddf` with 0 conflicts and with main as merged into this head (`72435ad`) with 0 conflicts, but with main as it is today (`e803f83`) each has one conflict, in `umbrellas/GRH-targets.md`, a file this pull request does not change. None of the three touches this folder.

The half of the sentence that concerns this pull request is true. The smallest change is to say only that: "#4186, #4189 and #4349 merge with this head without conflict."

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert` and its comparison lemmas (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. The periodization and quotient energy form that the merged status text reports for §0.2 are newer than the pin (no `Periodization.lean` at `f98bd9c`), so §0.2 has nothing to name yet. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `a2703e5`) had no finding (R) and no small correction. Its other remarks:
- N01 — not repaired: 29 lines of `README.md` still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 areas, cited by the merged status text ("π/3 times the index of ±Γ; π/3 at level one, 2π for Γ(2)") | Γ(1); Γ(2) (contains −I) | index 1 → π/3; index of Γ(2) = \|SL₂(ℤ/2)\| = 6 → 6·π/3 = 2π; README Checks of §0.1 say π/3 and 2π | agree | none |
| §4.3 Gauss-power identity and bound, cited by the status text | q=3, k=1, any r | no even nontrivial χ mod 3: left side 0; right side (ψ(r)+ψ(−r))+1 = 2cos(2π/3)+1 = 0; bound 0 ≤ 2·1·3⁰+1 = 3 | identity and bound hold | none |
| §4.1 main term, cited by the status text as a count of pairs (q, χ) | pairs per prime q; dyadic integral | (q−1)/2 − 1 = (q−3)/2 per q, sum ~ (1/2)Σq; (1/2)∫_Q^{2Q} t/log t ~ (1/2)(3/2)Q²/log Q = (3/4)Q²/log Q | agrees with §4.1 and its Check | none |
| Downstream-consumer sentence on PadicDifferentialEquationsAndRigidCohomology RD.6.95 (the one cited supplier whose README changed) | RD.6.95 at head: n fibre variables, rank n+1 | k = n+1 gives q^((k−1)/2) = q^(n/2) = sqrt(q)^n; RD.6.95 heading and text unchanged since `a2703e5` (its changes lie elsewhere) | citation resolves and matches | none |
| Description: "changes 51 README files and eight Lean files" | file names changed against the merge base `72435ad` | 51 `README.md`, 8 `Suggested.lean`, nothing else | agree | none |
| Description: `gap:form-rayleigh-core` closed by §0.4; "the label leaves the *Needs:* line of §0.4" | §0.4 *Needs:* at head; `gap:` tokens in the README | "UO-A01–UO-A03 and UO-D06", no label; 0 tokens | true | none |
| Description: this folder's §§2.0 and 2.1 *Needs:* lines carry main's citation forms and the new AL.3 units | *Needs:* line of Layer 2; headings in AutomorphicLFunctionsAndLocalFactors at head | AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7 are headings; AutomorphicFormsOnReductiveGroups §4.7 and AutomorphicSpectralTheory §7.0b are headings | true | none |
| Description: "#4186, #4189 and #4349 merge with main and with this head without conflict" | trial merges with `bdfdddf`, `72435ad`, `e803f83` | 0, 0, 0 with the head; 0, 0, 0 with `72435ad`; 1, 1, 1 with `e803f83` (all in `umbrellas/GRH-targets.md`) | true for the head, not for today's main: C01 | reword |

The rows for the untouched statements stand as in the previous review, of `a2703e5`.

- Change read: 43 lines in the folder since `a2703e5`, all in `PROGRESS.md` (7 added) and `STATUS.md` (18 replaced), both generated and equal to main's; against the merge base the folder still differs only by 22 insertions and 22 deletions in `README.md`, with no heading and no Lean declaration removed or added. The pull request's live head has since moved to `6cb4af2`; the folder is identical there.
- Suppliers: of the 86 roadmap folders whose README or Lean file changed since `a2703e5`, this README names one, PadicDifferentialEquationsAndRigidCohomology (RD.6.95, untouched). AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, AutomorphicFormsOnReductiveGroups and SmoothRepresentationsOfLocalGroups changed only in generated status files. No changed section of this folder cites another roadmap, so there is no citation table this round.
- Source locators checked against the text: 0 this round (no statement changed; the changed files carry no source locator).
- Library: pins unchanged (Tau Ceti `f98bd9c`, Mathlib `9a422c5`); `ClippedBottom.lean` present, `Periodization.lean` absent under `TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/` at the pin (for N02).
- Pull request text: title and live description (185 lines), read where they name this roadmap, count the whole change, or describe other pull requests against this folder.
- Merges: `main` (`e803f83`), #2772 (`69e4207`) and #5417 (`0cf3975`) merge with this head without conflict.
- Dependency check: `depcheck: 24 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check of this folder passed. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared, and no statement of the folder changed. No id this README cites is dropped by an open pull request, and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, which §2.1 cites, is also added by #3027 with another subject: the second to merge renumbers its addition and its citations (the description says so). SmoothRepresentationsOfLocalGroups §SR.5.4, added by this pull request and by #5277, is not cited by this README.

Source independence: changed passages only, 0 passages (the change is generated status text with no source locator), compared with 0 sources, none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390), §2.1 (§2.1 pp.391–392, Lemma 2.1 pp.392–394) and §3.3 (Lemma 3.1 p.396); the sentences are untouched.
- The description's count of 28 consumer roadmaps and its sentences about the other roadmap folders of this pull request were not checked here: each folder has a review of its own.
- The Tau Ceti declarations that the merged `PROGRESS.md` and `STATUS.md` link (periodization, the energy identity) are newer than the pin and were not opened; the files are generated and equal to main's.

Automatic checks set aside as false positives: run without the list of this pull request's own folders, the check that nothing outside the roadmap folder changes reports the 50 other roadmap folders this pull request revises (53 files); they are the pull request's own, each with a review of its own, and no file outside them changes.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
