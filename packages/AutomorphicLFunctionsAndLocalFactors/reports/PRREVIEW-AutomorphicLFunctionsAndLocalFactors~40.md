# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `1aad0c0`: they are the two generated files `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main` and identical to `main`'s copies, so the roadmap's README and `Suggested.lean` are as the previous review read them and there is no finding. The previous round's one small correction is repaired (the description now names LFunctions and ZerosOfLFunctions as roadmaps this one cites for the first time). Three format notes are carried, none blocking. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The description says so. (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check (line 1366) arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet (line 1360) speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `1aad0c0`) had no finding. Its remarks:

- C01 — repaired: the description's notes for review now read "Roadmaps cited for the first time by a supplier: … ZerosOfLFunctions and LFunctions (AutomorphicLFunctionsAndLocalFactors)", and its conflict paragraph names the LFunctions and ZerosOfLFunctions sections added to the Layer AL.3 dependencies.
- N01, N02, N03 — not changed; carried above as format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.1.3.1, `γ=ε·L(1−s,ω⁻¹)/L(s,ω)` (3.26), which the new progress entry cites as "the roadmap's form" | `ω` unramified, `ν(ψ)=0`, `f=1_O`, self-dual `dx`, units of volume 1 | `z(s,ω;1_O)=L(s,ω)`, `f̂=f`, `z(1−s,ω⁻¹;f̂)=L(1−s,ω⁻¹)`; so `γ=L(1−s,ω⁻¹)/L(s,ω)`, `ε=1` | agrees with the Check (line 767) | none |
| AL.1.3.1, (3.29) against `ε(s,ω,ψ)ε(1−s,ω⁻¹,ψ)=ω(−1)` | `ω=1`, `ψ_ϖ` from unramified `ψ` | `ε(s)=q^(−(s−1/2))`, `ε(1−s)=q^(−(1/2−s))`; product `1=ω(−1)` | consistent | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | with `|a|^(ns)`: `3·5·2²·1=60`; with `|a|^s`: `3·5·2=30` | Check true; the source's display has `|a|^(ns)`, `Re(s)>1`, `η` a unitary idele class character (CogdellColumbia lines 262–268, §1.1.3, pages 4–5 of the file) | none |
| Status text: the section ids it names | 21 ids (AL.0.1 … AL.2.1) | each is a heading of the README at this head with the subject the text gives (for example AL.1.2.5 "Local uniqueness: `dim S′(ω) = 1`", AL.1.4 "Canonical archimedean factors") | all resolve | none |

The rows for the untouched statements of the folder stand as in the previous review, of `1aad0c0`.

- Changed passages: none in `README.md` or `Suggested.lean` (the folder's difference from `1aad0c0` is `STATUS.md`, 17 lines replaced by 17, and `PROGRESS.md`, 9 lines added; both files are identical to `main`'s, so the pull request's own change to the folder is still the README's 282 insertions and 8 deletions). No section of the README that cites another roadmap changed, so the table of supplier citations has no row.
- Title and description read against this head (the description as it stands on the pull request, 60,063 characters): 11 units listed for this roadmap, the 11 headings the head adds; the characteristic-zero exception of §§AL.3.1.4, AL.3.3.9, AL.3.3.11 stated; LFunctions and ZerosOfLFunctions named as first cited here; the conflicts with #3027, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 in this README each described. No sentence contradicted.
- Cross-roadmap citations resolved again on `main` at `d2ef351`: LFunctions §0.1 (Average coefficient growth), ZerosOfLFunctions §§0.2, 0.3, 1.2 (The entire completion, Finite order, Stirling on the sector); those two folders and the SmoothRepresentationsOfLocalGroups README did not change since `1aad0c0`.
- Source locators checked against the text: 1 (the seeded sample). The README flags no locator as unverified.
- Dependency check: `depcheck: 28 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- No change outside `TauCetiRoadmap/` in the pull request (the files listed as changed since `1aad0c0` outside the folder come from the merge of `main`).
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII as in the previous rounds (the change touches no statement); nothing shared. No id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none; #2772 and #5417 merge cleanly with this head.

Source independence: changed passages only; the change adds no passage to the README or the Lean file, so 0 passages were compared; 1 locator (CogdellColumbia §1.1.3) was read for the seeded sample and its Check shares no wording with the source. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The printed page numbers "pp.4–5" of the theta-Mellin locator: the copy read carries no printed numbers that I could tell from the file's own page positions (the formula is on the file's pages 4–5); the section number §1.1.3 is confirmed.
- The conflicts of this README with the heads of #3027, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 are taken from the computed overlap of the heads; none was opened this round.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
