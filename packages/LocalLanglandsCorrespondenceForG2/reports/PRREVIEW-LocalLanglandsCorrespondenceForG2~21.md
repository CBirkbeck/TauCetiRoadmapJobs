# Review of LocalLanglandsCorrespondenceForG2 (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, the one supplier it cites that moved since then (ModularityAndLanglandsExtensions) still states what is used here, and the title and description agree with this folder's change at this head. One inherited small correction and one format note remain, neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: the 24 supplier contracts of `TauCetiRoadmap/LocalLanglandsCorrespondenceForG2/README.md`, lines 1230–1298, still ask for results to be provided

An implementer who follows the supplier contracts finds 24 results that the named suppliers “must provide”, with no section that states them. None of these 24 lines is added or altered by this pull request (its diff against the merge base adds no such line), so this is for a separate pull request: state each result at the end of the relevant supplier layer and cite its section, or state it in this roadmap when it is special to it.

## N01 — Supplier lists on needs and dependency lines carry no section sign

Lines 174, 201, 634, 653, 742, 797, 964 and 978 (“AutomorphicGaloisRepresentationsPartII, AG2.2, AG2.5”) and lines 1124 and 1150 (“SmoothRepresentationsOfLocalGroups, SR.2 and SR.3.3”) would read more safely with a sign, for example “AutomorphicGaloisRepresentationsPartII §§AG2.2, AG2.5”, the form this pull request already gives the AutomorphicLFunctionsAndLocalFactors citations on the same lines.

## Previous findings

The previous report had no finding (no R item); its two other remarks are accounted for here.

- C01 — not repaired: the 24 “must provide” lines, 1230–1298, are identical to the merge base; carried above as C01, for a separate pull request.
- N01 — not repaired: the unsigned lists stand as they were; carried above as N01.

## Verified sound

The folder's files at this head are byte-identical to those at `b41d2ab` (the diff between the two heads over the folder is empty). Outside the folder, four READMEs changed since `b41d2ab`; this roadmap cites only one of them, ModularityAndLanglandsExtensions, where the change adds five sentences to the proof route of §3.4 (not cited here) and writes out a roadmap name on the needs line of §3.8 (statement unchanged). No section of this folder changed in this round; the table below re-resolves, at this head, the citations of the one supplier that moved and of the sections the pull request's own lines cite.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | ModularityAndLanglandsExtensions §3.8 | yes | yes | Discrete global parameters; generic means every b_i = 1. Statement unchanged since `b41d2ab`; only its needs line was reworded. |
| §2.3 | ModularityAndLanglandsExtensions §§3.17, 3.25, 5.1 | yes | yes | Headings present at this head; no line of these sections changed since `b41d2ab`. |
| §§2.3, 3.1, 3.11, 5.3, 6.5, 8.2, 10.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Strong multiplicity one for isobaric sums; file unchanged since `b41d2ab`. |
| §§2.3, 6.5, 8.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | Boundary nonvanishing. |
| §§2.4, 3.10, 3.11 | AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.2.3, AL.3.3.2, AL.3.6.2 | yes | yes | Archimedean factors and parameters, local factor, local and global functional equations. |
| §8.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | Strict bound for unitary generic unramified representations of GL_n; see the row below. |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | Analytic factors for segments and Langlands quotients; file unchanged since `b41d2ab`. |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.2.2 | yes | yes | Unramified Euler factor and functorial operations. |

No statement changed, so the adversarial row is for a statement that the pull request's changed text cites: the use of the Satake bound in the route of §8.1.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §8.1 route: with q^(−1/2) < abs(λ_i) < q^(1/2), no root of Spin₇ takes the value q^(±1) on s̃ | B₃ roots: 6 short λ_i^(±1), 12 long λ_i^(±1)λ_j^(±1), total 18; q = 2, abs(λ) = (1.4, 1.4, 1) | short: 1.4 < 2; long: 1.96 < 2 and 1/1.96 > 1/2; general: abs of a long value lies strictly in (q⁻¹, q) | holds; uses strictness of the bound, which §AL.3.3.8 states | none |
| the same, control at the boundary | abs(λ₁) = abs(λ₂) = q^(1/2) (excluded by the bound) | long root value λ₁λ₂ can equal q; the principal series is then reducible | the strict inequality is what the argument needs, and is what is cited | none |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

- Source locators checked: 0 new; the folder has no changed passage, so no seeded-sample target lies in one.
- Library declarations: the 6 of `Suggested.lean` are unchanged; none opened anew.
- Cross-roadmap citations resolved at this head: 14 section ids in 3 suppliers (the table above), all found.
- Automatic checks at this head: all passed. Run again: dependency check, `depcheck: 156 roadmaps, 899 edges, 0 problem(s)`; section check, `sections: 0 finding(s)` (no CYCLE, UNRESOLVED or HELD line).
- Elaboration of `TauCetiRoadmap/LocalLanglandsCorrespondenceForG2/Suggested.lean`: 3 warnings for `sorry`, nothing else.
- Outside changes: beyond the roadmap folders the pull request names as its own, only its fingerprint-change record. `metadata.toml` has `core = true`.
- Pull request text against this folder's change (20 lines replaced, all citations of AutomorphicLFunctionsAndLocalFactors narrowed from Layer AL.3 or AL.4 to sections, plus one added citation of EndoscopicTransferAndUnitaryTraceComparison §10.29 in §3.10): the title and the first bullet describe it; “Some supplier summaries still cite whole layers” matches the contract line that keeps “Layer AL.3”; no section, declaration or supplier is removed or added, so nothing is left unstated.
- Filed text: none found.

Overlap check: read ExceptionalThetaCorrespondencesForG2, LanglandsParametersAndPacketsDictionary and AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared: exceptional theta correspondences belong to the first, general L-parameters and packets to the second, generalized local factors to the third, and this round changes no object. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage since `b41d2ab`, so 0 passages were compared. The previous count stands: largest share GS, 92 of 139 locators; no layer was added, removed or reordered.

Research link: The roadmap plans the local Langlands correspondence for split G₂ of Gan–Savin (2023), with the γ-factor characterization of Gan–Savin (GF, 2023), Chenevier's G₂-descent (2019) and the Kret–Shin Galois representations (2023) as inputs; README statement of purpose and GS §§4–5, 12.

Scope: mainstream mathematics — the change adds no section, target or source. The headline source GS is Forum of Mathematics, Pi 11 (2023), read from the DOI line 10.1017/fmp.2023.27 printed on its pages; none of the cited authors is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint comparison: the automatic fingerprint report could not be made at this head, so the kinds given by the pull request's fingerprint-change record were not verified.
- The description's sentences about other roadmap folders and about the merge order with other pull requests were not checked here; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
