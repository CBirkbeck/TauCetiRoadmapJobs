# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `53c2e8d`. The change is the merge of `main` into the branch: six *Needs:* lines now name the supplier roadmap before the section ids they cite, word for word as `main` has them, and every id they name exists at this head and states what the unit uses. No statement, heading or Lean declaration changes. No finding; no small correction; one carried format note. One point stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). The description already states the order with #3027. (Carried.)

## Deferred findings

- D01 — stands
- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `53c2e8d`, had no finding and no small correction. Its format note N01 is carried above; its question is carried; nothing in the 12 changed lines bears on either.

## Verified sound

Citations of other roadmaps in the changed passages (each read in the supplier's README at this head; the pull request changes both supplier folders only by additions, and none of the cited headings is among them):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.R.3 (*Needs:*) | ArithmeticLocallySymmetricSpaces §ALS.F.6 | yes: "ALS.F.6 Automorphic forms, constant terms and cusp forms" | yes | the cuspidal automorphic module that AL.R.3 factorizes |
| AL.R.4 (*Needs:*) | SmoothRepresentationsOfLocalGroups Layers SR.2–SR.3 | yes: "Layer SR.2: induction, compact induction and Jacquet functors", "Layer SR.3: admissible complex representations" | yes | normalised induction `i_P σ = Ind(δ_P^{1/2} ⊗ σ)` in SR.2; the Langlands quotient `J_P(τ, ν)` in SR.3 |
| AL.R.4 (*Needs:*) | SmoothRepresentationsOfLocalGroups SR.4 | yes: "Layer SR.4: spherical representations and Satake" | yes | unchanged words, same line |
| AL.3.1.1 (*Needs:*) | SmoothRepresentationsOfLocalGroups Layer SR.3; §SR.5.1 *mirabolic-derivatives*; §SR.5.3 *highest-derivative-adapter* | yes: "SR.5.1 Derivatives" holds the target *mirabolic-derivatives*; "SR.5.3 Coefficient change, Ext and local blocks" holds *highest-derivative-adapter* | yes | both targets lie inside the sections named, before SR.5.4 |
| AL.3.3.5 (*Needs:*) | SmoothRepresentationsOfLocalGroups §SR.5.1, §SR.5.3 | yes, as in the row above | yes | |
| AL.3.7.3 (*Needs:*) | ArithmeticLocallySymmetricSpaces §ALS.F.7, §ALS.5b.1, §ALS.5b.5 | yes: "ALS.F.7 Algebraic weights and cohomological representations at infinity", "ALS.5b.1 Betti, de Rham and relative Lie algebra cohomology in characteristic zero", "ALS.5b.5 Cuspidal cohomology" | yes | the regular algebraic hypothesis and the cohomological model of the finite part |
| AL.3.7.3 (*Needs:*) | AutomorphicFormsOnReductiveGroups §5.7 | yes: "5.7 Fields of rationality and descent" | yes | states exact-field descent of the finite part of a GLₙ representation (Clozel, Propositions 3.1–3.2) and Clozel's rationality theorem for regular algebraic cuspidal GLₙ over a number field (Théorème 3.13), in the cohomological normalization; unchanged words, same line |
| AL.3.10.3 (*Needs:*) | SmoothRepresentationsOfLocalGroups Layers SR.1–SR.4 | yes: the four layer headings SR.1 to SR.4 | yes | smooth representations, induction, spherical parameters |
| AL.3.10.3 (*Needs:*) | ArithmeticGaloisRepresentations Layer 3, §§3.1–3.3 and 3.5 | yes: "3.1 Finite wild image, breaks and the Swan conductor", "3.2 The Artin conductor and its integrality", "3.3 Weil–Deligne and global conductors", "3.5 Induction and the conductor–discriminant formula" | yes | §3.1 covers function-field completions (its Artin–Schreier Check is over `F̄_p((t))`); §3.2 gives the intended signatures *Conductor.artinConductor* `ρ : ℚ` and *Conductor.artinConductorNat* `ρ : ℕ`, with integrality from §3.5; unchanged words, same line |
| AL.3.10.3 (*Needs:*) | ArithmeticGaloisDuality §R02.3.2 | yes: "R02.3.2 Global function fields: class-field inputs" | yes | defines the ideles `J_F`, the idele classes `C_F` and the degree for a global function field, and the reciprocity map of finite Galois extensions compatible with the local reciprocity maps; unchanged words, same line |
| AL.3.10.3 (*Needs:*) | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes: each of the 31 ids is a heading of that README, from "F.0.1 Finite and constructible étale module sheaves" to "F.10.5 Derived coefficient descent along a finite torsor" | yes | scheme cohomology with finite and ℓ-adic coefficients (F.1–F.6) and the Frobenius fixed-point and trace sections (F.10.1–F.10.3); unchanged words, same line |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample; the unit's *Needs:* line is of the kind the diff rewrites) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2^{2·1} = 60`; with exponent s in place of ns: `3·5·2 = 30`; source has `|a|^{ns}` in both the Mellin integral and the section (CogdellColumbia lines 264–267, 279–282) | true; §1.1.3 begins on printed p. 4 and runs to p. 5, with `Re(s)>1` and η a unitary idele class character, as the README states | none |
| AL.3.5.1, central character (same unit) | `g ↦ zg`, substitute `a ↦ az⁻¹` | `|det zg|^s = |z|^{ns}|det g|^s`; the integral gains `|z|^{−ns}η(z)^{−1}`; product `η(z)^{−1}` | true | none |
| AL.3.1.1 as cited through the rewritten line, rank one | `n=1`, U trivial, V a character | `Hom_U(V, ψ) = V*`, dimension 1 | consistent with uniqueness | none |

The rows for the untouched statements stand as in the previous review, of `53c2e8d`.

- The six changed lines are identical to the lines of the README on `main` at the merge base `66d1f26`; against `main` this pull request changes none of them.
- Source locators read against the text: 1 (CogdellColumbia §1.1.3, printed pp. 4–5).
- Supplier headings opened: 12 (ALS.F.6, ALS.F.7, ALS.5b.1, ALS.5b.5; Layers SR.1–SR.4; SR.2.3, SR.5.1, SR.5.3, SR.5.4), with the two named targets of SR.5.1 and SR.5.3.
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged since `53c2e8d`) gave 14 `sorry` warnings and no error or other warning. The diff changes no Lean statement.
- The diff adds, removes or reorders no layer and no heading; against the merge base the head adds 15 headings and removes none, and the 6 layers keep their ids and titles.
- The pull request's text against this head: the table row for this roadmap lists the 15 added units (§AL.0.3.8, §AL.0.3.9, §AL.2.4.2, §AL.3.1.4, §§AL.3.3.9–AL.3.3.11, §AL.3.4.4, §AL.3.6.4, §AL.3.8.3, §AL.3.9.7, §AL.4.2.5, §AL.4.2.6, §AL.5.1.3, §AL.5.3.3), which are the 15 headings added; "README files (51) and seven Lean files" matches the 51 and 7 files changed against `main`; ZerosOfLFunctions and LFunctions are cited by the added text as the description says; the paragraph on #3027 names the two §AL.3.9.7. No sentence about this folder is contradicted.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous review, and for the changed lines ArithmeticLocallySymmetricSpaces and SmoothRepresentationsOfLocalGroups; nothing shared beyond what the previous review records (the changed lines move no ownership). No cited id is dropped by an open pull request and this one drops none.

Source independence: changed passages only; the 6 changed lines are lists of citations of other roadmaps and hold no prose from a source; the 1 sampled passage (the Check of AL.3.5.1) compared with 1 source (CogdellColumbia), nothing shared beyond the formula; the arrangement was not compared again, since the diff adds, removes or reorders no layer.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the heads of #3027, #4628 and #4629 were not trial-merged again; #4628 is now on `main` and merged into this head.
- The description's sentences about the other folders of the pull request were not read here; each folder has its own review.
- The pull request has moved to a later head (`0feb0f4`) since `a3c0f35`; this folder is identical at the two heads, and the description was read as it stands now.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
