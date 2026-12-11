# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `c55486b`, and a check of the pull request's title and description against this head. The two changed sentences (the Summary and the Conventions) now name AL.3.1.4 beside AL.3.3.9 and AL.3.3.11 as the statements made in characteristic zero, and those are exactly the three units of the README so restricted; there is no finding. One small correction (the description does not say that this roadmap gains LFunctions and ZerosOfLFunctions as suppliers) and three format notes carried from the previous round, none blocking. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## C01 — The description does not say that this roadmap gains LFunctions and ZerosOfLFunctions as suppliers

A reader of the description learns which sections the pull request adds to this roadmap, and that the Summary and the Conventions gain the characteristic-zero exception, but not that the roadmap now depends on two roadmaps it did not name before. The README on `main` mentions neither LFunctions nor ZerosOfLFunctions; at this head the dependencies of Layer AL.3 (line 2315) read "LFunctions §0.1 and ZerosOfLFunctions §§0.2–0.3 and 1.2 for the Rankin–Selberg analytic card", and the supplier contracts (lines 2693–2701) gain an entry for each. The description states such a change for other roadmaps ("ModularityAndLanglandsExtensions is a new supplier of that roadmap"), and in the part of it I read it says nothing of the kind for this one; its end, after the table of new units, was cut off in the copy I had, so the sentence may stand there.

If it does not, one sentence would do: "AutomorphicLFunctionsAndLocalFactors gains LFunctions (§0.1) and ZerosOfLFunctions (§§0.2–0.3 and 1.2) as suppliers, for the Rankin–Selberg analytic card of the new §AL.3.9.7." Both are on `main` and earlier in the merge order, and the cited sections exist there (LFunctions §0.1 "Average coefficient growth"; ZerosOfLFunctions §0.2 "The entire completion", §0.3 "Finite order", §1.2 "Stirling on the sector").

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check (line 1366) arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet (line 1360) speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `c55486b`) had no finding. Its remarks:

- C01 — repaired: Summary, "…made in characteristic zero, as are the statements on the invariant Whittaker pairing and its Fourier identity"; Conventions, "…and The invariant Whittaker pairing and its Fourier identity (AL.3.1.4), stated in characteristic zero, the setting of its source."
- N01, N02, N03 — not changed; carried above as format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions and Summary: the exceptions to "every local field" are AL.3.3.9, AL.3.3.11 and AL.3.1.4 | every unit of the README whose hypotheses restrict the characteristic | three units open with "characteristic zero": AL.3.1.4 (line 1352), AL.3.3.9 (line 1521), AL.3.3.11 (line 1580); the sentence lists three | exhaustive | none |
| AL.3.1.4 (cited by the changed sentences), unramified value `ϑ(W,W)=vol(GL_k(O_F))L(1,π×π^∨)` | `k=1`, unramified unitary character | `(1−q⁻¹)·(1−q⁻¹)⁻¹=1=|W(1)|²` | holds | none |
| Summary: "which rest on the classification … by segments" attaches to AL.3.3.9 and AL.3.3.11 only | the *Needs:* line of AL.3.1.4 | AL.3.1.4 needs AL.3.1.1, AL.3.1.2, AL.3.2.3, AL.3.3.5, AL.3.3.6, AL.R.1 and no segment classification; the new clause ("as are …") claims only characteristic zero | consistent | none |
| Description, "82 new units in 23 supplier roadmaps" | the table of new units | 3+2+3+14+11+1+5+1+1+8+7+2+1+2+4+1+1+1+1+7+2+2+2 = 82 over 23 rows; this roadmap's 11 are the 11 headings the head adds | agrees | none |
| Description, "the exception of the new §§AL.3.1.4, AL.3.3.9 and AL.3.3.11, stated in characteristic zero, to what the Summary and the Conventions say" | README lines 3 and 37 | both sentences name the three units' subjects | agrees | none |

The rows for the untouched statements of the folder stand as in the previous review, of `c55486b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (the changed sentence) | SmoothRepresentationsOfLocalGroups §SR.5.2 (*modular-generic-segments*) | yes, at this head (heading "SR.5.2 Integral blocks, Whittaker projectives and families"; the target name is in use there) | yes: the classification of generic representations by segments, over finite extensions of `ℚ_p` | the citation itself is unchanged; that README changed since `c55486b` only in SR.5.4–SR.5.5 and its lists |

- Changed passages: 2 sentences (Summary, line 3; Conventions, line 37); no heading, unit, *Needs:* line or Lean statement changed.
- Title and description read against the folder's change (282 insertions, 8 deletions against `main`; 11 headings added, none removed; no Lean declaration changed; no layer removed or retitled): no sentence contradicted; one change unstated in the part read (C01). The 8 old lines changed are the Summary, the Conventions, two *Needs:* lines of group introductions, three dependency lines and the consumers' sentence, each extended by a clause or sentence naming the new units.
- Cross-roadmap citations resolved: 5 (SR.5.2; LFunctions §0.1; ZerosOfLFunctions §§0.2, 0.3, 1.2), on `main` at `ded866e` or at this head.
- Seeded sample (the Check for the theta-Mellin formula): it lies in untouched text, verified in an earlier round; not repeated. The README flags no locator as unverified.
- Dependency check: `depcheck: 28 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- No change outside `TauCetiRoadmap/` in the pull request.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII as in the previous round (their scope does not bear on the two changed sentences); nothing shared. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 2 passages compared with 1 source (the two new clauses against Zhang's setting at (3.2), p.13: a number field's completions), none shared; no locator is added. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The end of the description, after the table of new units: not in the copy read, so C01 is conditional on it.
- The conflicts of this README with the heads of #3027, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 are taken from the computed overlap of the heads; none was opened this round.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
