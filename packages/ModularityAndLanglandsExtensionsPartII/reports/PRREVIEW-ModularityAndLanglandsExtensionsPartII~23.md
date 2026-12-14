# Review of ModularityAndLanglandsExtensionsPartII (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `4afc439`, so this round read the pull request's title and description against the head. They now describe the change to this roadmap correctly, including the choice `K = F(√−1)` for `p = 2` that the previous review asked them to state. No finding; two small corrections (one carried, one on a count in the description) and one carried format note, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: two supplier gaps that `main` already had are still declared

The supplier contracts under GlobalGaloisDeformations (line 2545, used in §12.3) and CompletedCohomologyAndLocalGlobalCompatibility (line 2688, used in §6.9) still describe the tensor Taylor–Wiles prime selection of Newton–Thorne 2026 §4 and the Steinberg-detection inputs of Thorne 2024 only as what a supplier "must provide". No roadmap states them, so an implementer of §§6.9, 12.3 and 12.6 has nothing to cite; the dyadic count that §12.1 (14) prepares for is carried out nowhere for the tensor case.

The repair is the one this pull request applies elsewhere: state each as a new section at the end of the layer its contract names and cite it, or state it here if it is special to this roadmap (as §§9.5–9.6 do for the symmetric-power case). The text predates this pull request and the description says both stay; a separate pull request may do it.

## C02 — The description's paragraph on this roadmap counts three declarations from `main`; there were four

The paragraph ends "Its third declaration from `main`, `drinfeld-steinberg-detection`, stays as it is", after naming `formal-torus-patching` and `tensor-taylor-wiles-primes`. The README on `main` declares four: the fourth, `artinian-crystalline-quotients` (in the *Needs:* lines of §§9.2 and 12.2 and in the contract under FiniteFlatGroupsAndIntegralPadicHodgeTheory), is at this head a citation of the new §R07.4.43. The description says so only through the row of the table of new units, so a reader of the paragraph takes this roadmap to have had three declarations and misses that one of them was closed by a supplier addition.

One clause would do, for instance: "Of its other two declarations from `main`, `artinian-crystalline-quotients` is one of the 26 citations of new units (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43, in §§9.2 and 12.2), and `drinfeld-steinberg-detection` stays as it is."

## N01 — §12.1 (14) says the dyadic count of §12.6 needs `K = F(√−1)`, but the *Needs:* line of §12.6 (line 1437) does not list §12.1; naming it there would let a reader trace the dependence.

## Previous findings

The previous report had no finding; its other remarks are accounted for here.

- C01 (previous) — not repaired: lines 2545 and 2688 still open "What … must provide". Written again as C01.
- C02 (previous) — repaired: the description now says "reduction (11) of §9.1 and reduction (14) of §12.1 take `K = F(√−1)`, a stronger choice than Newton–Thorne make", names ArithmeticGaloisRepresentations §§4.7, 7.7 and ArithmeticGaloisDuality §R02.2.2, and has a note on the CM field.
- N01 (previous) — not repaired: the *Needs:* line of §12.6 reads "§§9.5, 9.6, 12.3, 12.4; GL2ModularityLifting Layers 2, 3, 6; …". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Title: "Close 55 declared supplier gaps" | the description's bullets | `35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55`; the contract kept and the two kept tokens not counted | agrees |
| Description: declarations of this roadmap on `main` | tokens in the README at the merge base and at the head | base: `artinian-crystalline-quotients`, `formal-torus-patching`, `tensor-taylor-wiles-primes`, `drinfeld-steinberg-detection` (4); head: the last two (2) | paragraph says "third": C02 |
| Description: `tensor-taylor-wiles-primes` "now asks only for the tensor case" | contract at line 2545, base against head | the clause on Newton–Thorne II Lemmas 2.7 and 2.9 is gone; the token remains only on the *Needs:* line of §12.3 and in the contract | agrees |
| Description: §§9.5–9.6 use GlobalGaloisDeformations §§5.3–5.4, 5.6; ArithmeticGaloisRepresentations §§4.7, 7.7; ArithmeticGaloisDuality §R02.2.2 | *Needs:* lines of §§9.5, 9.6 | §9.5: §5.6, §7.7, §R02.2.2; §9.6: §§5.3–5.4, §4.7, §R02.2.2 | agrees |
| §9.1 (11), `p = 2`: `q_v ≡ 1 mod 4` implies `v` splits in `F(√−1)` (the statement the description's note cites) | `q_v = 5`; `q_v = 3` | `2² = 4 = −1` in `𝔽_5`; `−1` a non-square in `𝔽_3` | true; converse not claimed |
| Description's note: a `K` outside `F(μ_{2^∞})` forces `2q + 2` generators | residual `≥ 3` with `χ_K · 1` | `3 + 2q − 1 = 2q + 2 > 2q + 1` | agrees with the Check of §9.6 |
| §9.5 sketch: order of `α/β = t^{±2}` | `p^a = 7`, `n ≤ 3`; `p^a = 9`, `n ≤ 4` | `(7 − 1)/2 = 3 ≥ 3`; `(9 − 1)/2 = 4 ≥ 4`; in general `p^a ≥ 2n + 1` | true |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `4afc439`.

- Folder: 0 lines changed since `4afc439`; against the merge base 127 insertions and 63 deletions in the README, no heading, layer or Lean declaration removed, added or retitled.
- Description: read in full (47,476 characters) against the folder's change; the paragraph on this roadmap, the row of the table of new units (§R07.4.43), the note on citations added beyond the gap (PadicHodgeTheory §§3.1–3.2 in §§9.2, 12.2) and the note on the CM field each agree with the head, apart from C02.
- Files changed outside the folder since `4afc439` (AdicCoefficientsAndComparisonsPartII, AutomorphicCongruences, CohomologyComparisonsPartII, EnriquesSurfacesAndIntegralNonexistence): all folders of this pull request, none cited by this README; changes outside the pull request's own 24 folders: none.
- Cross-roadmap citations: none found unresolved on `main` or at the open heads; no changed section, so no citation table is owed.
- Dependency check: `depcheck: 29 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: exit 0; the only warnings are `declaration uses sorry` at lines 103 and 123. Four signatures, none lost a binder.
- Automatic checks: all passed; the two inherited gaps are C01.
- Overlaps: no cited id is dropped or defined only by an open revision; the other open pull requests touching this pull request's folders conflict in AutomorphicCongruences only, which the description states; AlgebraicModuliForArithmeticGeometry §7.10.3, added by three pull requests (the second to merge renumbers its addition and its citations), is not cited here.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; nothing changed in the folder, and as in the previous review nothing shared.

Source independence: changed passages only; no passage changed since `4afc439`, so 0 passages compared; largest share nt26, as on `main`; no layer is added, removed or reordered, so the contents were not compared again.

Research link: §§9.5–9.7 are Lemmas 2.7, 2.9 and Propositions 2.6, 2.8 of Newton–Thorne (2021, part II), the patching behind their symmetric power functoriality for holomorphic modular forms, extended to Hilbert modular forms by Newton–Thorne (2026), which Layers 13–14 state. Rests on nt21b and nt26 as read.

## Not verifiable

- kw09 Lemma 5.10: settled as uncertified; the dyadic construction was read only as GlobalGaloisDeformations §§5.3–5.4 restates it.
- The dyadic count of the tensor case (nt26 Proposition 4.9): no roadmap states its prime selection (C01), so it was not recomputed.

## Source issues

- **Gap** in nt21b at the proof of Lemma 2.9, printed p. 19: the source says the lemma is contained in Khare–Wintenberger's dyadic lemma up to the stronger eigenvalue condition; it should also treat the scalar class of `K/F`, undetected at places split in `K` unless `K ⊂ F(μ_{2^∞})`; affects the proof.

## For the human reviewers

- none
