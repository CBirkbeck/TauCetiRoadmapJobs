# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review in which the folder did not change (0 lines since `49e29ba`); this round read the pull request's title and description against the head. Every sentence of the description that concerns this roadmap agrees with what the head shows, and the one change outside the folder that cites this roadmap (AutomorphicSpectralTheory now cites Curve additive analysis as AL.0.6.1) resolves. There is no finding and no small correction; four format notes are carried, none blocking. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations; the description already says that #3027 is rebased on this pull request and takes a free number. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## N04 — One citation of EtaleCohomologyFoundations keeps the range the other six replaced

The prerequisites sentence of AL.3.10.14 (line 2107) still reads "EtaleCohomologyFoundations §§F.0–F.6 and F.10.1–F.10.5", while the *Needs:* lines of AL.3.10.3, AL.3.10.9 and AL.3.10.11–AL.3.10.13 and the Layer AL.3 dependencies list the sections. That supplier has no heading F.0, F.2 or F.4, so the range names its ends only by prefix. The line is the same on `main`; the same list would make the seven citations agree. (Carried.)

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `49e29ba`) had no finding and no small correction. Its remarks:

- N01, N02, N03, N04 — not changed (the folder is identical at this head); carried above as format notes.

## Verified sound

The folder is byte-identical to `49e29ba`. Since that head six READMEs of other folders of the pull request changed; one of them cites this roadmap in a changed line.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AutomorphicSpectralTheory §1.10a (statement and *Needs:*), §6.24 (route and *Needs:*) | AutomorphicLFunctionsAndLocalFactors AL.0.6.1 (Curve additive analysis) | yes, heading "AL.0.6.1 Curve additive analysis" (README line 423); the former id AL.3.10.1 is mapped to it at line 2579 | yes | completions, completion-valued adeles, residue characters, discrete cocompact rational quotient, degree and divisor/Picard comparison |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | with `|a|^(ns)`: `3·5·2²=60`; with `|a|^s`: `3·5·2=30` | Check true; source has `|det g|^s`, `|a|^(ns)η(a)`, `Re(s)>1`, η a unitary idele class character (CogdellColumbia lines 251–268, §1.1.3) | none |
| Description, "85 new units in 26 supplier roadmaps" and the row of this roadmap | the table of new units summed by row | 26 rows; 3+2+3+14+11+1+5+1+1+8+7+1+2+1+2+4+1+1+1+1+1+1+7+2+2+2 = 85; this roadmap's row has 11 ids, the head adds 11 headings with those ids | agrees | none |
| Title, "113 declared supplier gaps" | the description's own counts | 95 declarations become citations + 18 closed by the consumer = 113 | agrees | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `49e29ba`.

Description against the head, sentence by sentence for this roadmap (each read in the README at this head or in its diff against `main`):

- "the exception of the new §§AL.3.1.4, AL.3.3.9 and AL.3.3.11, stated in characteristic zero, to what the Summary and the Conventions say of every local field": the Summary (line 3) and the Conventions (line 37) each carry the exception for the three units; AL.3.1.4, AL.3.3.9 and AL.3.3.11 open with characteristic zero.
- "names §§AL.0.3.1, AL.0.5 and AL.0.6.1" and "AL.0.6.1, the id of its heading, in place of AL.3.10.1, which that roadmap maps there": the three headings exist (lines 278, 386, 423); line 2579 reads "AL.3.10.1 → AL.0.6.1, Curve additive analysis".
- "AL.3.3.11, whose genericity clause says that the irreducible tempered representations of GL_k over a local field of characteristic zero are generic, with AL.3.1.1 (on `main`)": first sentence of AL.3.3.11 ("they are generic"); AL.3.1.1 is a heading of the README on `main`.
- Sources: AL.3.3.9 cites Zelevinsky 1.11, 9.1, §9.3 and Tadić Corollary 6.1 and Proposition 6.2; AL.3.3.10 cites Jacquet–Piatetski-Shapiro–Shalika Theorem 3.1 and Cogdell's Fields lectures, Proposition 6.6 (the multiplicativity of γ, CogdellFields line 2510); AL.3.8.3 cites Leslie §1.5.4; the references gain Zelevinsky, Tadić and Jacquet–Piatetski-Shapiro–Shalika, and Leslie and Cogdell were there on `main`.
- "ZerosOfLFunctions and LFunctions (AutomorphicLFunctionsAndLocalFactors)" as roadmaps cited for the first time: the README on `main` names neither; the head cites LFunctions §0.1 and ZerosOfLFunctions §§0.2–0.3, 1.2.
- "§AL.0.3.1 and the new §AL.0.3.8 give them in positive characteristic": AL.0.3.8 is stated for F nonarchimedean of positive characteristic and rests on AL.0.3.1.
- The table of new units, the absence of removed headings and of Lean changes, the sentences on #3027 (§AL.3.3.8a, a second §AL.3.9.7) and on #4355 agree with the head and with the heads of the open pull requests as indexed.

Counts:

- Source locators checked against the text: 2 (CogdellColumbia §1.1.3, the seeded sample; CogdellFields Proposition 6.6, for the description's sentence); the README flags none as unverified.
- Cross-roadmap citations resolved: 1 changed citation of this roadmap from another folder of the pull request (row above); the folder's own citations stand as resolved at `49e29ba`.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning. No change outside `TauCetiRoadmap/` against the merge base.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII as in the previous rounds (no owned object changed); nothing shared. No cited id is dropped by an open pull request and this one drops none; #2772 and #5417 merge cleanly; #3027, #4628 and #4629 conflict, and the description states the order for each.

Source independence: changed passages only; the folder has no changed passage, so no wording was compared anew; 2 locators read with 2 sources (CogdellColumbia, CogdellFields), none shared. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the heads of #3027, #4628 and #4629 were not trial-merged again; the list of conflicting files was taken from the index of the open heads.
- The description's sentences about the other folders of the pull request were not read here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
