# Review of LocalLanglandsCorrespondenceForG2 (pull request #4856 at fc900a8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `a3c0f35`: accepted, with no finding. The one finding of the previous review is repaired: §§2.3 and 8.1 no longer use the Steinberg vanishing of MetaplecticAutomorphicForms §3.45b as an unconditional fact, and derive it for the parameters of §2.0 from part (a) of the lower-tower-parameters contract, by an argument that is correct (a parameter `1 ⊕ Λ²φ_τ` has a fixed vector, `Sym⁶` has none). The citations of Arthur's local classification and of SmoothRepresentationsOfLocalGroupsPartII now have one form each and all resolve. Two small corrections remain, neither blocking; nothing is left for a human to decide.

## C01 — The README still declares 24 supplier contracts that no supplier states, and one of them now also carries the Steinberg vanishing of §§2.3 and 8.1

All 24 are on `main`; this head adds none. They are, by supplier: ExceptionalThetaCorrespondencesForG2 (spin-pole-global-converse, split-steinberg-theta-cuspidality, cubic-jordan-global-theta, cubic-period-global-theta, real-exceptional-theta-parameters); ModularityAndLanglandsExtensions (so8-spinor-norm-twist, classical-discrete-packets, classical-packets-parabolic-induction, classical-packets-cuspidal-support, symplectic-packets-central-character, symplectic-steinberg-generic-parameter, pgsp6-lower-tower-xu-packets); MetaplecticAutomorphicForms (pgsp6-lower-tower-parameters, pgsp6-pgso8-induction-principle, pgsp6-pgso8-complex-theta, pgsp6-pgso8-archimedean-generic-theta, pgsp6-pgso8-global-generic-theta, pgsp6-similitude-rallis); and one each on EndoscopicTransferAndUnitaryTraceComparison (cubic-global-jacquet-langlands), AutomorphicLFunctionsAndLocalFactorsPartII (pgsp6-shahidi-spin-factor), SmoothRepresentationsOfLocalGroupsPartII (relative-generic-isolation), AutomorphicFormsOnReductiveGroups (poincare-weak-containment), AutomorphicSpectralTheory (automorphic-plancherel-density) and AutomorphicGaloisRepresentationsPartII (kret-shin-gspin-galois).

The repair for each is the one this pull request made for the contracts it closed: state it in the supplier as a new section at the end of the named layer and cite that section, or state it in this roadmap when it is special to it. Since this head, part (a) of pgsp6-lower-tower-parameters is what the cuspidality of the similitude lift in §2.3 (second statement, line 408) and §8.1 (line 953) rests on, so it would be the first to state: until MetaplecticAutomorphicForms has it as a section, Layers 2, 5 and 8 rest on a statement written only in this README's supplier contracts (line 1260).

## C02 — The description does not say how this roadmap now obtains the Steinberg vanishing, nor that its citations of Arthur's local classification moved

The description says of MetaplecticAutomorphicForms that "§3.45b takes as a hypothesis a local Langlands parametrization of `Sp₆(F)`", and names LocalLanglandsCorrespondenceForG2 only among the READMEs whose lines `main` also changed. A reader is not told that this roadmap does not meet that hypothesis and instead derives the vanishing, in §§2.3 and 8.1, from part (a) of its lower-tower-parameters contract with the Steinberg Check of §2.0; nor that every citation of ModularityAndLanglandsExtensions §3.15 became EndoscopicTransferAndUnitaryTraceComparison §11.0g, with a new entry for §11.0g in the supplier contracts.

Would add one sentence, for instance: "In LocalLanglandsCorrespondenceForG2, §§2.3 and 8.1 derive the vanishing of the lift of the Steinberg representation to split PGO₆ from part (a) of the pgsp6-lower-tower-parameters contract and the parameter Sym⁶ of §2.0, without the hypothesis of MetaplecticAutomorphicForms §3.45b; Arthur's local classification is cited as EndoscopicTransferAndUnitaryTraceComparison §11.0g throughout, and sections of SmoothRepresentationsOfLocalGroupsPartII by the numbers of their headings."

## Previous findings

- R01 — repaired: line 408 now reads "for the parameters of §2.0 it follows instead from part (a) of the pgsp6-lower-tower-parameters contract", with the argument written out; §8.1 (line 953) refers to it; both *Needs:* lines name §2.0, §11.0g and the contract.
- C01 (previous) — repaired: no line cites ModularityAndLanglandsExtensions §3.15; the fifteen lines cite EndoscopicTransferAndUnitaryTraceComparison §11.0g, "§3.15(c)" became "the tempered packets of … §11.0g", and the supplier contracts list §11.0g (line 1252).
- C02 (previous) — not repaired: the 24 declared contracts stand; written again as C01.
- N01 (previous) — repaired: sections are cited as "SmoothRepresentationsOfLocalGroupsPartII §1.10", "§4.7" and so on; `SRU.1`, `SRU.3`, `SRU.4` remain only as names of that roadmap's layers, which is what its headings call them.

## Verified sound

| Statement | Instances tried | Values computed | Other side | Result |
| --- | --- | --- | --- | --- |
| §2.3, second statement, and §8.1: lift of St of PGSp₆ to split PGO₆ is zero, from contract part (a) | φ_τ arbitrary into SL₄(ℂ); φ_τ = S₄; φ_τ = sum of four characters | dim of WD-fixed vectors in `1 ⊕ Λ²φ_τ`: ≥ 1 always; S₄ gives `1 ⊕ 1 ⊕ S₅`, value 2; characters give ≥ 1 | Sym⁶ = S₇ on W_F × SL₂ with W_F trivial: weights 6, 4, …, −6, irreducible, fixed vectors 0 | 1 ≠ 0: holds; invariant under SO₇(ℂ)-conjugacy |
| Same: St of PGSp₆ restricted to Sp₆ is St of Sp₆ | PGSp₆(F) = B(F) · image of Sp₆(F) | each induced representation in the alternating sum restricts to the one of Sp₆; 8 standard parabolics on both sides | README line 408 and MetaplecticAutomorphicForms §3.45b say the same | holds |
| Same: no circle through Layer 8 | GS, proof of Theorem 12.3 | first bullet (lower tower, p. 36) uses no global argument; Lemma 12.5 (p. 37) enters only the second bullet | contract part (a) restates the first bullet; §9.1 *Needs:* names no Layer 8 | no cycle |
| §2.0, changed clauses → EndoscopicTransferAndUnitaryTraceComparison §11.0g | Sp₂ = SL₂, bounded parameter with component group C₂; split SO₈ | SL₂ packet of 2 members, stable character their sum, so its expansion in characters determines the packet; SO₈ packets are outer orbits | §11.0g: packets of bounded parameters tempered, multiplicity-free, partition the tempered dual; stable linear form; outer quotient kept | holds |
| §§1.4–1.6 → SmoothRepresentationsOfLocalGroupsPartII §§1.10, 3.8, 3.10, 4.7, 4.8 (labels only changed) | G₂, PGSp₆, PGL₂ | split ranks 2, 3, 1; §4.7 applies to 2 and 3, the Check of §1.6 excludes 1 | headings 1.10, 3.8, 3.10, 4.7, 4.8 exist with the cited titles | holds |
| `griess_conjugacy`, `spin7_not_acceptable`, `spin7_not_acceptable_weilGroup` (Lean, unchanged) | elaborated at this head | three `declaration uses sorry` warnings at lines 124, 143, 158; no error | README §§0.0, 0.7, 0.8 unchanged | holds |

The rows of the previous review for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read: packets of bounded parameters, tempered dual |
| 1.3 | AutomorphicFormsOnReductiveGroups, Layers 0 and 4 | yes | yes | Layer 0 (smooth adelic functions, convolution) and Layer 4 (cuspidal realizations) exist; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| 1.3 | AutomorphicFormsOnReductiveGroups, the poincare-weak-containment contract | no section | no | a declared contract, not a section: C01 |
| 1.3 | SmoothRepresentationsOfLocalGroupsPartII §§1.1, 1.10 | yes | yes | §1.1 read: weak containment by coefficients on compacta; §1.10 read: isolated and weakly contained in a Hilbert sum is a summand |
| 1.4 | ExceptionalThetaCorrespondencesForG2, Layer 9 (§§9.1, 9.4–9.6) | yes | yes | read: conjugacy of embeddings of a fixed D; supercuspidal relative embedding; St a summand of L²(G_D\G₂); SU₂-periods of compact G₂ |
| 1.4 | ExceptionalThetaCorrespondencesForG2, Layer 10 (§§10.4, 10.5) | yes | yes | read: quaternion period gives a nonzero lift; cuspidal from a Steinberg place or a regular real weight |
| 1.4 | SmoothRepresentationsOfLocalGroupsPartII §§1.10, 4.7, 4.8 | yes | yes | read: §1.10 with its product form (p-adic factors and a compact factor); Steinberg isolated in rank ≥ 2; supercuspidals isolated, compact centre |
| 1.5 | ExceptionalThetaCorrespondencesForG2, Layer 8 (§§8.1–8.8) and Layer 10 (§10.6) | yes | yes | §8.3 Howe duality for the three pairs and the lift tables exist; §10.6 read: generic global nonvanishing for split G₂ |
| 1.5 | SmoothRepresentationsOfLocalGroupsPartII §§3.8, 3.10 | yes | yes | read: generic irreducibles are standard modules (quasi-split, characteristic zero); discrete series isolated in the tempered dual |
| 1.5 | SmoothRepresentationsOfLocalGroupsPartII, the relative-generic-isolation contract | no section | no | a declared contract, not a section: C01 |
| 1.5 | SmoothRepresentationsOfLocalGroupsPartII §4.7 | yes | yes | read: used in the Check for δ = St, rank two |
| 1.5 | SmoothRepresentationsOfLocalGroups, SR.2 | yes | yes | Layer SR.2 (induction, Jacquet functors): heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| 1.6 | SmoothRepresentationsOfLocalGroupsPartII §§1.7, 1.10, 4.7 | yes | yes | read: Fell topology and isolated points; the summand theorem in its relative form; Steinberg isolated, ranks 2 and 3 |
| 1.6 | SmoothRepresentationsOfLocalGroupsPartII, the relative-generic-isolation contract | no section | no | a declared contract, not a section: C01 |
| 1.6 | AutomorphicFormsOnReductiveGroups, Layer 2 (§§2.4, 2.18, 2.21) | yes | yes | read: §2.18 the constant C_G and unitary modules that are discrete series; §2.21 isolation in the unitary dual and a generic member, for split G₂ and PGSp₆ |
| Layer 1 Dependencies | AutomorphicFormsOnReductiveGroups, Layers 0, 2 (§§2.4, 2.18, 2.21) and 4 | yes | yes | as in the rows of 1.3 and 1.6; its contract is C01 |
| Layer 1 Dependencies | AutomorphicSpectralTheory, Layer 6 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 1 Dependencies | ModularityAndLanglandsExtensions §§3.17, 3.19, 3.27 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35`; its contract is C01 |
| Layer 1 Dependencies | SmoothRepresentationsOfLocalGroups, SR.2 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 1 Dependencies | SmoothRepresentationsOfLocalGroupsPartII, Layers SRU.1, SRU.3, SRU.4 | yes | yes | the three layer headings carry these names; this label is what the diff changed |
| Layer 1 Dependencies | ExceptionalThetaCorrespondencesForG2, Layers 8–10 | yes | yes | as in the rows of 1.4 and 1.5 |
| Layer 1 Dependencies | GlobalQuadraticForms §6.3 | yes | heading only | Hasse–Minkowski isometry; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 1 Dependencies | GL2AutomorphicRepresentationsAndTransfer R17.1.5 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| 2.0 | SmoothRepresentationsOfLocalGroups, SR.3.3 | yes | yes | heading read: tempered representations and the Langlands classification, which that section states conditionally; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| 2.0 | EndoscopicTransferAndUnitaryTraceComparison §§10.30, 11.0g | yes | yes | §11.0g read: partition of the tempered dual, stable linear form, outer quotient; §10.30 the GL_n correspondence |
| 2.0 | ModularityAndLanglandsExtensions §3.25 | yes | yes | read: members of generic L-packets of classical groups are irreducible standard modules |
| 2.0 | ModularityAndLanglandsExtensions, the classical-discrete-packets and classical-packets-cuspidal-support contracts | no section | no | a declared contract, not a section: C01 |
| 2.0 | ExceptionalThetaCorrespondencesForG2, Layer 0 (§0.7, Complex local parameters) | yes | yes | read: parameters W_F × SL₂(ℂ) → Ĝ, tempered and discrete defined |
| 2.3 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read: tempered L-packet of a bounded localization; parametrization behind the Steinberg Check of §2.0 |
| 2.3 | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | yes | read: generic means every b_i = 1; localizations and their packets; standard modules; image of the generic transfer with total trivial central character |
| 2.3 | MetaplecticAutomorphicForms §§3.10, 3.34, 3.41, 3.45b | yes | yes | §3.45b read: conditional, and the README says so and does not rely on its hypothesis; §§3.10, 3.34, 3.41 read: first occurrence, similitude Howe duality, generic lift nonzero |
| 2.3 | MetaplecticAutomorphicForms, the pgsp6-pgso8-complex-theta, archimedean-generic-theta, global-generic-theta, similitude-rallis and lower-tower-parameters contracts | no section | no | a declared contract, not a section: C01; the last now carries the Steinberg vanishing |
| 2.3 | AutomorphicLFunctionsAndLocalFactors, AL.3 | yes | yes | AL.3.6.3 boundary nonvanishing and AL.3.7.2 strong multiplicity one for isobaric sums exist |
| 2.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | read: Weil groups and archimedean parameters |
| Layer 2 Dependencies | ReductiveGroups, Layer 9 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 2 Dependencies | SpinRepresentations, Layer 8 | yes | heading only | triality for Spin₈, in RepresentationTheory/SpinRepresentations; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 2 Dependencies | OrthogonalSpinGroups, Layers 1–2 | yes | heading only | spinor norm; a completed roadmap; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 2 Dependencies | MetaplecticAutomorphicForms §§3.10, 3.34, 3.41, 3.45a, 3.45b | yes | yes | as in the row of 2.3; §3.45a (quadratic twists) heading resolved; its contracts are C01 |
| Layer 2 Dependencies | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | yes | as in the row of 2.3; its contracts are C01 |
| Layer 2 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§10.30, 11.0g | yes | yes | as in the row of 2.0 |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors, AL.1.4, AL.R.2, AL.3 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactorsPartII, the pgsp6-shahidi-spin-factor contract | no section | no | a declared contract, not a section: C01 |
| Layer 2 Dependencies | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | as in the row of 2.3 |
| Layer 2 Dependencies | SmoothRepresentationsOfLocalGroups, SR.3.3 | yes | yes | as in the row of 2.0 |
| Layer 2 Dependencies | SmoothRepresentationsOfLocalGroupsPartII §§4.7, 5.5 | yes | yes | §5.5 is a bold-label unit inside §5.3; its contract is C01 |
| Layer 2 Dependencies | ExceptionalThetaCorrespondencesForG2, Layer 0 (§§0.1, 0.7) and Layer 1 (§1.6) | yes | heading only | §0.7 read; §§0.1 and 1.6: heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 3 Dependencies | ExceptionalThetaCorrespondencesForG2, Layer 1, Layers 5–10 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35`; its contracts are C01 |
| Layer 3 Dependencies | ModularityAndLanglandsExtensions §§2.43, 3.8, 3.17, 3.25, 5.1 | yes | yes | §2.43 heading resolved; the others as in the row of 2.3; its contracts are C01 |
| Layer 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§4.7a, 10.29–10.31, 11.0g | yes | yes | §11.0g read; the other headings resolved; its contract is C01 |
| Layer 3 Dependencies | SmoothRepresentationsOfLocalGroups, SR.2–SR.3 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 3 Dependencies | SmoothRepresentationsOfLocalGroupsPartII §1.10 | yes | yes | as in the row of 1.3 |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors, AL.1.4, AL.R.2, AL.3 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactorsPartII §§10.0, 10.8 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 3 Dependencies | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | as in the row of 2.3 |
| Layer 3 Dependencies | AutomorphicGaloisRepresentationsPartII, AG2.2, AG2.5, AG2.6 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 3 Dependencies | ClassFieldTheory, Layers 5 and 10 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 3 Dependencies | BorelRegulators §3.1 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 5 Dependencies | ModularityAndLanglandsExtensions §§3.17, 3.25 | yes | yes | as in the row of 2.3; its contracts are C01 |
| Layer 5 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| Layer 5 Dependencies | AutomorphicFormsOnReductiveGroups §§2.18, 2.21 | yes | yes | as in the row of 1.6 |
| Layer 5 Dependencies | AutomorphicGaloisRepresentationsPartII, AG2.2, AG2.5 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35`; its contract is C01 |
| Layer 5 Dependencies | Chebotarev, Layer 10 | yes | heading only | Dirichlet-density Chebotarev, a completed roadmap; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors, AL.3 | yes | yes | as in the row of 2.3 |
| Layer 5 Dependencies | MetaplecticAutomorphicForms §3.41 | yes | yes | as in the row of 2.3; its contract is C01 |
| Layer 5 Dependencies | ExceptionalThetaCorrespondencesForG2, Layers 8 and 10 | yes | yes | as in the rows of 1.4 and 1.5 |
| Layer 6 Dependencies | ModularityAndLanglandsExtensions §§3.19, 3.27, 5.1 | yes | yes | §5.1 read; §§3.19, 3.27 headings resolved; its contracts are C01 |
| Layer 6 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors, AL.3 | yes | yes | as in the row of 2.3 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactorsPartII, the pgsp6-shahidi-spin-factor contract | no section | no | a declared contract, not a section: C01 |
| Layer 6 Dependencies | AutomorphicFormsOnReductiveGroups §§2.18, 2.21 | yes | yes | as in the row of 1.6 |
| Layer 6 Dependencies | ExceptionalThetaCorrespondencesForG2, Layers 8 and 10 | yes | yes | as in the rows of 1.4 and 1.5; its contract is C01 |
| 8.1 | MetaplecticAutomorphicForms §§3.10, 3.41, 3.42, 3.45b | yes | yes | §3.45b as in the row of 2.3; §3.42 read: dichotomy between the two towers, first occurrence at PGO₆ |
| 8.1 | MetaplecticAutomorphicForms, the pgsp6-similitude-rallis, pgsp6-pgso8-archimedean-generic-theta and pgsp6-lower-tower-parameters contracts | no section | no | a declared contract, not a section: C01 |
| 8.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 8.1 | ModularityAndLanglandsExtensions §§3.8, 3.17 | yes | yes | as in the row of 2.3 |
| 8.1 | ModularityAndLanglandsExtensions, the symplectic-steinberg-generic-parameter contract | no section | no | a declared contract, not a section: C01 |
| 8.1 | AutomorphicLFunctionsAndLocalFactors, AL.3, AL.3.3.8 | yes | yes | AL.3.3.8 read: q^(−1/2) < |α_i| < q^(1/2) for unitary generic unramified representations of GL_n |
| 8.1 | SmoothRepresentationsOfLocalGroupsPartII §§5.4, 5.5 | yes | yes | read: irreducibility criterion for adjoint G; generic iff the unramified principal series is irreducible; split, adjoint, quasi-simple |
| Layer 8 Dependencies | MetaplecticAutomorphicForms §§3.10, 3.41, 3.42, 3.45b | yes | yes | as in the row of 8.1; its contracts are C01 |
| Layer 8 Dependencies | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | yes | as in the row of 2.3; its contracts are C01 |
| Layer 8 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors, AL.3 (including AL.3.3.8) | yes | yes | as in the row of 8.1 |
| Layer 8 Dependencies | SmoothRepresentationsOfLocalGroupsPartII §§5.4, 5.5 | yes | yes | as in the row of 8.1 |
| Layer 8 Dependencies | AutomorphicGaloisRepresentationsPartII, AG2.2, AG2.5 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35`; its contract is C01 |
| Layer 8 Dependencies | Chebotarev, Layer 10 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 9 Dependencies | SpinRepresentations, Layer 6 | yes | heading only | the low-dimensional exceptional isomorphisms; heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 9 Dependencies | MetaplecticAutomorphicForms §§3.34, 3.42 | yes | yes | as in the rows of 2.3 and 8.1; its contracts are C01 |
| Layer 9 Dependencies | ModularityAndLanglandsExtensions §3.5 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35`; its contract is C01 |
| Layer 9 Dependencies | SmoothRepresentationsOfLocalGroups, SR.2–SR.3 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Layer 9 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§10.30, 10.31, 11.0g | yes | yes | §11.0g read; §§10.30, 10.31 headings resolved |
| Notes on the sources | SmoothRepresentationsOfLocalGroupsPartII §§1.9–1.10 | yes | yes | §1.10 read |
| Scope and ownership | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read: only the tempered dual is partitioned into packets |
| Scope and ownership | ModularityAndLanglandsExtensions, Layer 3 (§§3.5, 3.8, 3.17, 3.19, 3.25, 3.27), §§2.43, 5.1 | yes | yes | headings resolved; §§3.8, 3.17, 3.25, 5.1 read |
| Scope and ownership | AutomorphicGaloisRepresentationsPartII, AG2.6 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Scope and ownership | SmoothRepresentationsOfLocalGroups, SR.2–SR.3 | yes | heading only | heading resolved; the citation is untouched by the diff and stands as read at `a3c0f35` |
| Scope and ownership | SmoothRepresentationsOfLocalGroupsPartII, Layers SRU.1, SRU.3, SRU.4 and §§5.4, 5.5 | yes | yes | read |
| Exact supplier contracts | EndoscopicTransferAndUnitaryTraceComparison §§10.30, 10.31, 11.0g | yes | yes | the new contract entry for §11.0g agrees with the section as read |
| Exact supplier contracts | SmoothRepresentationsOfLocalGroupsPartII §§1.1, 1.7–1.10, 3.8, 3.10, 4.7, 4.8, 5.4, 5.5 | yes | yes | read, except §§1.8, 1.9 (headings) |
| Exact supplier contracts | MetaplecticAutomorphicForms §3.45b | yes | yes | read |
| Exact supplier contracts | ExceptionalThetaCorrespondencesForG2; ModularityAndLanglandsExtensions; MetaplecticAutomorphicForms: the declared contracts | no section | no | a declared contract, not a section: C01 |

- The change since `a3c0f35` in the folder: 67 lines of `README.md`, no heading, layer or Lean declaration added or removed; 11 layers kept. Files changed outside the folder since then lie in eight other roadmap folders of this pull request; in ModularityAndLanglandsExtensions the changed lines are in §§2.15, 2.17, 3.2, 3.3 and its supplier contracts, none cited here.
- Source locators checked against the text: GS Lemma 12.5 and proof, pp. 37–38 (GS line 1574); GS §§12.2–12.3, pp. 34–36 (lines 1454, 1479); GS proof of Theorem 12.3, first bullet, p. 36 (line 1521). 3 places. Of the seeded sample only §1.3 lies in a changed passage, and the change there is one section label; its locators stand as read at `a3c0f35`.
- Supplier sections opened at this head: MetaplecticAutomorphicForms §3.45b and its consumers line; EndoscopicTransferAndUnitaryTraceComparison §11.0g; ModularityAndLanglandsExtensions, the Scope sentence on §§3.12 and 3.15. 30 further cited headings resolved. For the table above, the cited sections of the seven changed numbered sections (1.3–1.6, 2.0, 2.3, 8.1) were also read at this head in AutomorphicFormsOnReductiveGroups, SmoothRepresentationsOfLocalGroupsPartII, ExceptionalThetaCorrespondencesForG2, ModularityAndLanglandsExtensions, MetaplecticAutomorphicForms and AutomorphicLFunctionsAndLocalFactors; rows marked "heading only" were resolved by heading.
- Library declarations opened: none; the change alters no Lean text.
- Automatic checks: every check passes. Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings, no error. Nothing outside the pull request's own roadmap folders changes.
- Overlaps: one other open pull request (#5417) changes this folder and merges cleanly; no id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Overlap check: read ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII and ModularityAndLanglandsExtensions; three objects are shared, each with one owner: the real unitarity bound and isolation for very regular discrete series (AutomorphicFormsOnReductiveGroups §§2.18, 2.21, cited here), the generic local converse theorem for GL_n (AutomorphicLFunctionsAndLocalFactorsPartII §10.8, cited here) and Arthur's local classification (EndoscopicTransferAndUnitaryTraceComparison §11.0g, now cited here under that id throughout). Nothing else is shared.

Source independence: changed passages only; 2 passages (the added derivation in §2.3 and its reference in §8.1) compared with 1 source (GS, proof of Lemma 12.5 and proof of Theorem 12.3), none shared: GS asserts the vanishing in a clause, the README's argument by fixed vectors is its own; largest share GS, 93 of 138 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the roadmap plans the local Langlands correspondence for G₂ of Gan–Savin (2023) with its gamma-factor characterization (Gan–Savin 2023), built on the exceptional theta correspondences of Gan–Savin (2021), Chenevier–Gan (2023), Kret–Shin (2023) and Harris–Khare–Thorne (2019); rests on the README summary and sources GS, GF, HD, CG, KS, HKT.

## Not verifiable

- Atobe–Gan, Appendix B and Proposition 6.1: not among this roadmap's sources and not read; nothing in this report rests on them, since §§2.3 and 8.1 no longer use the hypothesis of MetaplecticAutomorphicForms §3.45b.
- Griess and SpV are recorded as uncertified; only untouched text cites them.

## Source issues

- none

## For the human reviewers

- none
