# Review of HilbertModularVarietiesAndShimuraCurves (pull request #5144 at 0e8b065)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `b1b5dc0`, together with a check of the pull request's title and description against this head. The three changed lines repoint the gluing step of §R18.4.27, its needs line and the supplier table from §1.7 to §1.3 of IntegralHeckeAndGaloisDeterminants, which is the section that states the reconstruction used; both small corrections of the previous review are repaired and the description states the change accurately. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (of `b1b5dc0`) had no finding.
- C01 — repaired: the description now reads "R18.2.19 on Carayol, *Sur la mauvaise réduction des courbes de Shimura*, §§1.4.2, 1.5, 4.1.2, 9.4, 10.1–10.4", and its paragraph on ranges says (iv) is stated "point by point as the Proposition of §10.3 … has it".
- C02 — repaired: the gluing step reads "reconstruct `ρ_T` with §1.3 at the absolutely irreducible residue"; the needs line of §R18.4.27 cites `§4.1`, `§1.3`, `§3a.1`; the supplier table row reads "(§§1.2, 1.3, 3a.1, 4.1)". The repair introduced no new problem: no passage of the README cites §1.7 of that roadmap any longer, so dropping it from the table row is right (§1.2 is still cited by §R18.4.8's needs line, §3a.1 and §4.1 as before).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §R18.4.27, gluing step: `ρ_T` from the determinant over T by IntegralHeckeAndGaloisDeterminants §1.3 | T complete local with finite residue field k, `d=2`, residue `ρ̄` absolutely irreducible | T complete local ⇒ henselian; `ρ̄` absolutely irreducible ⇒ image spans `M₂(k)`, so `D̄` split; §1.3 gives `ρ:T[G]→M₂(T)`, `det∘ρ=D`, unique up to conjugation | hypotheses of §1.3 cover the use | none |
| The same step against the section formerly cited (§1.7) | coefficient ring T local, not a field | §1.7 reconstructs a semisimple representation over an algebraically closed field and builds the generic Cayley–Hamilton algebra; no statement over a local ring | §1.3, not §1.7, is the provider | none (repaired) |
| The same step at a reducible residue (negative control) | `ρ̄=χ₁⊕χ₂` | `D̄` not absolutely irreducible; §1.3 gives no matrix algebra (only a generalized matrix algebra) | excluded: §R18.4.27 is at a non-Eisenstein maximal ideal | none |
| Supplier table row "(§§1.2, 1.3, 3a.1, 4.1)" against every citation of that roadmap in the README | all six lines naming the roadmap | sections cited: §3a.1 (three places), §1.2 (one), §4.1, §1.3, §3a.1 (§R18.4.27); table lists exactly {1.2, 1.3, 3a.1, 4.1} | agrees | none |

The rows of the earlier reviews for §§H1.11, H2.10 and R18.2.19 stand as in the previous review, of `b1b5dc0`: the diff changes none of those statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R18.4.27 | IntegralHeckeAndGaloisDeterminants §1.3 | "1.3 Henselian lifting and generalized matrix algebras" on main, with the unit "Henselian irreducible reconstruction" and the Lean target `Determinant.exists_realization_of_henselian` | yes | a determinant on `A[G]`, A henselian local, residually `det∘ρ̄` with `ρ̄` absolutely irreducible, is `det∘ρ` for `ρ:A[G]→M_d(A)`, unique up to conjugation |
| R18.4.27 | IntegralHeckeAndGaloisDeterminants §4.1, §3a.1 | "4.1 Uniqueness and gluing of continuous determinants", "3a.1 GLₙ Hecke polynomials and Frobenius conventions" | yes | gluing of determinants and uniqueness from Frobenius density; the Hecke polynomial and Frobenius conversion |
| R18.4.27 | ArithmeticLocallySymmetricSpaces ALS.5b.1, ALS.5a–ALS.5b | "Layer ALS.5a", "Layer ALS.5b", "ALS.5b.1 Betti, de Rham and relative Lie algebra cohomology in characteristic zero" | yes | as in the previous review; headings unchanged on main |
| R18.4.27 | AutomorphicSpectralTheory §§4.5–4.7 | 4.5, 4.6, "4.7 Compact quotient discrete spectral specialization" | yes | cocompact case, as the compact curve needs |
| R18.4.27 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.4.5, R16.6.3 | all three headings present | yes | as in the previous review |
| R18.4.27 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28 | all seven headings present | yes | semistability over L′ with weights {0,1} |
| R18.4.27 | Chebotarev (completed), Layer 10 | "Layer 10: Dirichlet-density Chebotarev" | yes | conjugacy density of Frobenius, for uniqueness |

- Source locators checked against the text: 0 new (the changed lines cite no source); the supplier's §1.3 was read in full at its unit "Henselian irreducible reconstruction".
- Cross-roadmap citations resolved on main, 7 rows above (the whole needs line of the changed section): all exist and state what is used.
- The seeded sample: no sampled target's source locator lies in a changed passage; the Theorem of §R18.4.27 is covered by the rows above.
- Description against the head: twelve sections in six READMEs, six README files and no other file in the diff against the base; in this folder the lines that change otherwise than by gaining text at their end are exactly the three the description names (gluing step, needs line, table row). Trial merges: #4172 conflicts with this head in AutomorphicGaloisRepresentationsPartII only, in two places, as the description says; #3925 merges cleanly, as it says. The title still describes the change.
- Dependency check: `depcheck: 30 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged, declares nothing): exit 0, no output. The automatic checks all passed.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SerreWeightAndLevelOptimisation, AutomorphicGaloisRepresentations; nothing shared with the changed passages (the reconstruction is owned by IntegralHeckeAndGaloisDeterminants §1.3 and cited, not restated).

Source independence: changed passages only; the three changed lines alter a section number and add no prose, so no passage was to compare with a source; arrangement not compared, since no layer is added, removed or reordered.

Research link: §H2.10 is the Deligne–Ribet (1980) irreducibility theorem behind their q-expansion principle, on the Deligne–Pappas (1994) model at every prime; §R18.2.19 is Carayol's (1986) congruence relation for Shimura curves, the input to his Galois representations of Hilbert modular forms. This rests on the README's sources [DR80], [DP94], [Car86], [Car86a].

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
