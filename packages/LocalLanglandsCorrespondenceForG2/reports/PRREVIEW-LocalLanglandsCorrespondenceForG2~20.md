# Review of LocalLanglandsCorrespondenceForG2 (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: since the previous review the README and `Suggested.lean` of this folder are unchanged; only the generated progress and status files moved, and they are the ones on main. The supplier sections the pull request cites still state what is used here. One inherited small correction and one format note remain, neither blocking, and nothing is left for a human to decide.

## C01 — The 24 inherited supplier contracts still ask for results to be provided

An implementer who follows the supplier contracts in `TauCetiRoadmap/LocalLanglandsCorrespondenceForG2/README.md` (lines 1230–1298) finds 24 results that the named suppliers “must provide”, with no section that states them. All 24 lines are identical to the merge base, so this pull request did not introduce them. In a separate change, state each result at the end of the relevant supplier layer and cite its section, or state it here when it is special to this roadmap.

## N01 — Ten supplier lists on needs and dependency lines carry no section sign

Lines 174, 201, 634, 653, 742, 797, 964 and 978 (“AutomorphicGaloisRepresentationsPartII, AG2.2, AG2.5”) and lines 1124 and 1150 (“SmoothRepresentationsOfLocalGroups, SR.2 and SR.3.3”) would read more safely with a sign, for example “AutomorphicGaloisRepresentationsPartII §§AG2.2, AG2.5”, the form this pull request already gives the AutomorphicLFunctionsAndLocalFactors citations.

## Previous findings

The previous report had no blocking findings.

- C01 — not repaired: the 24 “must provide” lines are unchanged from the merge base; carried above as C01.

## Verified sound

The README, `Suggested.lean` and `metadata.toml` are identical to those at `7ae4c71`. No changed passage of this round cites another roadmap. The table records the citations the pull request changes, each cited section reopened at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3, definition | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Isobaric sums determined by almost all components. |
| §2.3, heart hypothesis | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | No zeros on Re s ≥ 1, applied to each cuspidal summand at s = 1. |
| §2.3, heart hypothesis | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Identifies the global parameter. |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.1.4 | yes | yes | Archimedean factors. |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.R.2 | yes | yes | Archimedean GLₙ parameters. |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | Local L-factor of generic pairs. |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | Local functional equation and γ. |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | Global equation, summand by summand. |
| §3.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Global parameter of σ′. |
| §3.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes, generic pairs | All pairs through the next-but-one row. |
| §3.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes, generic pairs | γ = ε L(1−s, dual)/L(s). |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | All irreducible pairs; no change to that section since `7ae4c71`. |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §AL.1.4 | yes | yes | Archimedean factors. |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §AL.R.2 | yes | yes | Archimedean parameters. |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | Equation for unitary cuspidal summands. |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Global parameter of σ′. |
| §5.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Isobaric form. |
| §6.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | Boundary nonvanishing. |
| §6.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Isobaric form. |
| §8.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | Boundary nonvanishing. |
| §8.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | Bound q^(−1/2) < abs(α) < q^(1/2) at unramified places. |
| §8.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Isobaric form. |
| §10.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Isobaric form. |
| Dependencies of Layers 2, 3, 5, 6, 8 and 10 | AutomorphicLFunctionsAndLocalFactors, the sections above | yes | yes | Each list is the sections its layer uses. |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.2.2 | yes | yes | Unramified factor; sums, tensors, duals and twists. |

No statement changes, so the adversarial row is for the statement that the changed status text cites: the third form deduced in §0.0.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §0.0, third form: semisimple elements of G₂ with equal characteristic polynomial on v are conjugate | t = diag(i, i, −1), t′ = diag(−i, −i, −1) in the long-root SL₃ | on v, both (X⁴−1)(X³+X²+X+1); traces on ℂ³: −1+2i, −1−2i | not SL₃-conjugate; conjugate in G₂ by the duality element, as claimed | none |
| the same, negative control | diag(−1, −1, 1) against 1 | on v: (X−1)³(X+1)⁴ against (X−1)⁷ | polynomials differ, elements not conjugate | none |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

- Source locators checked: 0 new; no locator and no seeded-sample target lies in a changed passage.
- Library declarations: the 6 of `Suggested.lean` are unchanged; the semisimple conjugacy theorem that the status file names is not in the pinned Tau Ceti, so §0.0 owes no line naming it.
- Suppliers changed since `7ae4c71`: the edits to AutomorphicLFunctionsAndLocalFactors touch none of the ten sections cited here; ModularityAndLanglandsExtensions §3.17 changes only its needs line, and its §3.4, whose transfer clause moved to §3.17a, is not cited here.
- Automatic checks at this head: all passed. Run again: dependency check, 70 roadmaps, 263 edges, 0 problems; section check, 0 findings.
- Elaboration of `TauCetiRoadmap/LocalLanglandsCorrespondenceForG2/Suggested.lean`: 3 warnings for `sorry`, nothing else.
- Outside changes: only the fingerprint record; the generated progress and status files equal main's. The title and first description bullet describe this folder's change; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read ExceptionalThetaCorrespondencesForG2, LanglandsParametersAndPacketsDictionary and AutomorphicLFunctionsAndLocalFactorsPartII, scope sections at this head; exceptional theta correspondences belong to the first, general L-parameters and packets to the second, generalized local factors to the third. The change introduces no object and no competing owner.

Source independence: changed passages only; the folder's specification has no changed passage and no source-derived prose was added, so 0 passages were compared. The previous count stands: largest share GS, 92 of 139 locators; no layer was added, removed or reordered.

Research link: The roadmap plans the local Langlands correspondence for split G₂ of Gan–Savin (2023), with the γ-factor characterization of Gan–Savin (GF, 2023), Chenevier's G₂-descent (2019) and the Kret–Shin Galois representations (2023) as inputs; README statement of purpose and GS §§4–5, 12.

Scope: mainstream mathematics — the change adds no section, target or source. The headline source GS is Forum of Mathematics, Pi 11 (2023), read from the DOI line 10.1017/fmp.2023.27 printed on its pages; none of the cited authors is the pull request's author.

## Not verifiable

- Fingerprint comparison: the automatic report could not be made at this head, so the kinds given by the fingerprint-change record were not verified.
- The proof of the semisimple conjugacy theorem that the generated status file reports: it is in a later Tau Ceti than the pinned one, so only its statement was tested.

## Source issues

- none

## For the human reviewers

- none
