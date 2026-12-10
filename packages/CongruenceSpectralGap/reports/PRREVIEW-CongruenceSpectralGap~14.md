# Review of CongruenceSpectralGap (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cb1d41f` (0 lines), so this round read the pull request's title and description against this head. The description now names #4629 beside the seven other pull requests that edit the *Needs:* lines of §§2.0 and 2.1, and trial merges with all nine open pull requests that touch this README agree with what it says. No finding and no small correction; two format notes carried over, neither blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 30 lines

§2.0 (lines 327 and 329), the AL.3.6.4/AL.3.3.9 contract paragraph (line 908), the Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 4.2a–4.2b and 5.3–5.5, three supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough, so the "line N" parts can go. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`): the definition, the three API facts and the first Check of §0.5. An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `cb1d41f`) had no finding (R). Its other remarks:
- C01 — repaired: the description now reads "CongruenceSpectralGap is also edited by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629", with #4628 and #4629 named for the *Needs:* line of §2.1 as well.
- N01 — not repaired: the 30 "line N" citations are unchanged (the README is byte-identical to `cb1d41f`); written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.0 logarithmic coefficient (1/a)Σₕp^(eah)·abs(Σ zⱼ^(ea))² ↔ AutomorphicLFunctionsAndLocalFactors AL.3.3.9(iii) | unitary character (n=1, e=1, s=0) | z=p^(−1/2): (1/a)·p^a·p^(−a)=1/a; −log(1−T) has coefficient 1/a | agree | none |
| same | Steinberg of GL₂ (n=2, s=0) | z=p^(−1): (1/a)(p^a·p^(−2a)+p^(2a)·p^(−2a))=(1/a)(p^(−a)+1); log of ((1−T)(1−T/p))^(−1) gives (1/a)(1+p^(−a)) | agree | none |
| same | unramified unitary GL₂, Satake roots α, β | zⱼ=p^(−1/2)αⱼ: (1/a)·abs(α^a+β^a)²; direct: (1/a)(α^a+β^a)·conj(α^a+β^a) | agree; AL.3.3.9 states the same sum with c for a | none |
| §2.0 supercuspidal factor (1−T^e)^(−1) ↔ AL.3.3.9(i) | e=2 | coefficients 1,0,1 in degrees 0,1,2; −log(1−T²)=T²+T⁴/2+…, so logarithmic coefficients 0,1 in degrees 1,2: nonnegative, not strictly positive | agree with AL.3.3.9's second Check | none |
| Description: "each of those heads conflicts with this one there" (§2.0 *Needs:*) | three-way merge of this README, the merge-base README and the README at each of #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 | one conflict each at line 348 (§2.0 *Needs:*) for the first six; two for #4628 and #4629, lines 348 and 370 (§2.1 *Needs:*); #2772 merges cleanly | description true | none |
| Description: "README files (37) and four Lean files"; no change outside roadmap folders | file list of the change against the merge base | 37 `README.md`, 4 `Suggested.lean`, 0 files outside `TauCetiRoadmap/` | description true | none |

The rows for the untouched statements stand as in the previous review, of `cb1d41f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5a | AutomorphicFormsOnReductiveGroups §4.7 | yes, "4.7 Principal-level Maass forms and the adelic Casimir" | yes, as earlier reviews read it | supplier README unchanged since `cb1d41f` |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.9 | yes | yes: block factors, the sum-of-squares logarithm, constant coefficient 1 (read this round) | generic unitary, characteristic zero; covers ℚ_p |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.10 | yes | yes, as earlier reviews read it | unchanged since `cb1d41f` |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.6.4 | yes | yes, as earlier reviews read it | unchanged since `cb1d41f` |
| §2.1 | AutomorphicLFunctionsAndLocalFactors AL.3.9.7 | yes | yes, as earlier reviews read it | unchanged since `cb1d41f` |

- Change read: 0 lines in the folder since `cb1d41f`; against the merge base 38 lines of `README.md` (19 in, 19 out), no heading, layer or Lean declaration removed, retitled or added.
- Files changed outside the folder since `cb1d41f`: seven, in ArithmeticLocallySymmetricSpaces, AutomorphicSpectralTheoryPartII, GL2ModularityLiftingPartII, LevelOneAutomorphicFormsForClassicalGroups and ReductiveGroupsPartIII. Only ArithmeticLocallySymmetricSpaces is cited here (ALS.F.6, at its line 629); its one changed hunk is in ALS.0.1 (line 828 on), which this roadmap does not cite. AutomorphicFormsOnReductiveGroups, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and AdelicAlgebraicGroups are unchanged since `cb1d41f`.
- Pull request text: title and live description (89 lines, same head) read against the folder's change; the sentences that name this roadmap (the conflict bullets for it, for #4628 and for #4629) checked by nine trial merges; the new-units table lists §4.7, AL.3.3.9–AL.3.3.11, AL.3.6.4 and AL.3.9.7, all present under those ids at this head. The description has no summary block.
- Cross-roadmap citations resolved: 5 (table above) plus ALS.F.6; the citation resolver lists none as found nowhere.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed; one contract inherited from `main` stays declared (form-rayleigh-core on UnboundedOperators, line 876), untouched by this pull request.
- Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).
- Source locators: none in changed lines (there are none); the sampled targets fall in no changed passage.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and MaassForms as in the previous review; nothing changed in what they share with this roadmap. The principal-level isometry, its constant and its component action are owned by AutomorphicFormsOnReductiveGroups §4.7 and cited in §0.5a; the measure match with §0.1 and the closed-operator domains are owned here.

Source independence: changed passages only, 0 compared (the folder has no changed passage since `cb1d41f`). Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched.
- The description's sentences about other roadmap folders of this pull request were not checked here; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
