# Review of ClassicalSerreModularity (pull request #7280 at cc81feb)
**Verdict:** accepted

**Summary.** Accepted: the four supplier-citation repairs preserve the mathematical statements and resolve to the intended sections. The title and description match this folder's changes, including the overlapping edit in #7284. No findings or small corrections; one carried advisory format note, none blocking; nothing is left for a human to decide.

## N01 — The Grunwald–Wang citation could name the particular unit used

In `TauCetiRoadmap/ClassicalSerreModularity/README.md`, line 336, the citation of ArithmeticGaloisDuality §R02.4.6 could append “Grunwald–Wang with its exact dyadic obstruction,” the supplier's bold unit title. This would distinguish the character-prescription input from the other results in that section; the existing citation is valid.

## Previous findings

The review of `4ba3c23` had no R findings. Its two advisory remarks are accounted for here:

- C01 — repaired: lines 293, 358, 603 and 615 now mark supplier layers explicitly; line 358 names GlobalGaloisDeformations §§6.7–6.8 directly. These references preserve their intended inputs.
- N01 — not repaired: line 336 still cites ArithmeticGaloisDuality §R02.4.6 without the bold unit title; carried above as an optional format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| I.2 Hilbert comparison: trace generation required by the corrected §6.7 citation | Standard S₃ representation over ℤ₅ extended to T = ℤ₅[ε]/(ε²) | Traces on the three classes: 2, 0, −1. Closed trace algebra = ℤ₅; T/ℤ₅ = ℤ₅ε ≠ 0. | Scalar extension fails trace generation, exactly as the supplier requires. | Citation repaired; hypothesis retained. |
| I.2 reconstruction from points: corrected §6.8 citation | T = ℤ₅[ε]/(ε²); all maps to characteristic-zero DVRs | Every point sends ε to 0; their kernel intersection contains ε ≠ 0. | Joint injectivity fails; points cannot establish the nilpotent equation ε = 0. | Citation repaired; reducedness and joint injectivity retained. |

Untouched statements' rows stand as in the previous review, of `4ba3c23`.

All supplier locations below are in the corresponding `TauCetiRoadmap/<name>/README.md` on main. The changed references were compared with their statements; the other citations in those four Needs lines were resolved and their supplied interfaces inspected.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| I.0/controlled-residual-potential-modularity | HilbertModularVarietiesAndShimuraCurves Layer H1 and §§H6.2–H6.5, H6.9 | H1; H6.2–H6.5, H6.9 | yes | Moduli and local inputs; extra local realizations remain owned here. |
| I.0/controlled-residual-potential-modularity | GL2AutomorphicRepresentationsAndTransfer R17.4, R17.5 | Layers R17.4–R17.5 | yes | Solvable base change and automorphic induction. |
| I.0/controlled-residual-potential-modularity | SmallRamificationAndAbelianVarietyBaseCases §§5.0b–5.0c | §§5.0b–5.0c | yes | Controlled weight-two potential modularity; inherited citation. |
| I.0/controlled-residual-potential-modularity | AutomorphicGaloisRepresentations §§3.10–3.14 | §§3.10–3.14 | yes | Hilbert attachment, conventions and irreducibility. |
| I.0/controlled-residual-potential-modularity | SerreWeightAndLevelOptimisation §3.7, §4.2, §4.7 and §§6.6–6.8 | All cited sections | yes | Weight and level branches retain their hypotheses. |
| I.0/controlled-residual-potential-modularity | AlgebraicModularFormsAndSerreWeights Layer 4 | Layer 4 | yes | Local Serre weight. |
| I.0/controlled-residual-potential-modularity | ArithmeticGaloisRepresentations Layer 4 | Layer 4 | yes | Residual image and oddness theory. |
| I.0/controlled-residual-potential-modularity | ArithmeticGaloisDuality R02.4 | Layer R02.4 | yes | Arithmetic duality and local obstruction groups. |
| I.0/controlled-residual-potential-modularity | ClassFieldTheory Layer 13 | Layer 13 | yes | Norm theorems and class fields. |
| I.2/hilbert-fixed-determinant-comparison | GlobalGaloisDeformations Layer R04.3 and §§6.7–6.8 | Layer R04.3; §§6.7–6.8 | yes | Trace generation, determinant and point hypotheses all retained. |
| I.2/hilbert-fixed-determinant-comparison | GlobalGaloisDeformations R04.5 | Layer R04.5 | yes | Taylor–Wiles auxiliary data. |
| I.2/hilbert-fixed-determinant-comparison | ArithmeticGaloisDuality R02.6 | Layer R02.6 | yes | Auxiliary-prime cohomology and patching numerics. |
| I.2/hilbert-fixed-determinant-comparison | DeformationAndDerivedPatchingAlgebra §§5.2–5.8 | §§5.2–5.8 | yes | Patching algebra; arithmetic comparison remains a target here. |
| I.2/hilbert-fixed-determinant-comparison | LocalGaloisDeformationRings Layers 4–5 and §§8.2–8.17 | Layers 4–5; §§8.2–8.17 | yes | Selected local types and their geometry. |
| I.2/hilbert-fixed-determinant-comparison | HilbertModularVarietiesAndShimuraCurves §§R18.3.12–R18.3.15 and R18.3.22 | All cited sections | yes | Integral modules, Hecke ideal and realization. |
| I.2/hilbert-fixed-determinant-comparison | AutomorphicGaloisRepresentations §§3.10–3.14, 4.4, 4.7 and 6.8–6.12 | All cited sections | yes | Attachment and arithmetic Hecke-family conditions. |
| R33.1/rank-two-unitary-irreducibility | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6 | All three layers | yes | AG2.3.1 existence; AG2.6.3 de Rham assertion is unconditional. |
| R33.1/rank-two-unitary-irreducibility | AutomorphicGaloisRepresentations §3.13 | §3.13 | yes | Geometric rank-one characters are Hecke avatars. |
| R33.1/rank-two-unitary-irreducibility | AutomorphicLFunctionsAndLocalFactors AL.3 | AL.3.7.2 | yes | Isobaric multiplicity one retains norm twists. |
| R33.1/rank-two-unitary-irreducibility | ArithmeticGaloisRepresentations Layer 5 | Layer 5 | yes | Recognition by Frobenius polynomials. |
| R33.1/global-arithmetic-action | AutomorphicFormsOnReductiveGroups §§7.4–7.6 | §§7.4–7.6 | yes | Algebraic modular-form modules and coefficient actions. |
| R33.1/global-arithmetic-action | HilbertModularVarietiesAndShimuraCurves §§H6.2–H6.5, H6.9 and R18.3 | H6 sections; Layer R18.3 | yes | Local moduli and quaternionic finite-level modules. |
| R33.1/global-arithmetic-action | AutomorphicGaloisRepresentations §§6.8–6.12 and §6.9 | §§6.8–6.12 | yes | Quaternionic attachment; irreducible residual reconstruction. |
| R33.1/global-arithmetic-action | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6 | All three layers | yes | CM attachment and coefficient-prime comparisons. |
| R33.1/global-arithmetic-action | EndoscopicTransferAndUnitaryTraceComparison §§13.1 and 13.4 | §§13.1, 13.4 | yes | Weak cohomological unitary base change. |
| R33.1/global-arithmetic-action | IntegralHeckeAndGaloisDeterminants Layers 0–1 | Layers 0–1 | yes | Determinant laws and reconstruction. |
| R33.1/global-arithmetic-action | GlobalGaloisDeformations R04.5–R04.6 and Layer G7 | Layers R04.5–R04.6, G7 | yes | Taylor–Wiles and polarized fixed-multiplier problems. |
| R33.1/global-arithmetic-action | LocalGaloisDeformationRings §§3.1–3.10 | §§3.1–3.10 | yes | Hodge/inertial types and potentially semistable quotients. |

- Changed passages: four Needs lines; no theorem, source, layer, section id or Lean declaration added, removed or restated. No seeded source locator changes.
- Supplier audit: 28 citation groups above; the three repaired supplier names remain the same. The Hilbert comparison retains the §6.7 trace-generation and §6.8 reducedness/joint-injectivity hypotheses.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; no failed check set aside.
- Dependency check: `depcheck: 148 roadmaps, 780 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Lean elaboration: `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean` succeeds with only the two expected `sorry` warnings, at lines 81 and 120; no declaration changed, so the earlier binder and padding checks stand.
- Fingerprints: seven units classified editorial; the new edits clarify references without changing requirements. The earlier route repair and Dependencies split retain the classifications checked in the previous review.
- Base diff and PR prose: 11 insertions, 8 deletions, no removed headings or Lean declarations, no new supplier; the description states the extension repair and all four citation repairs. The outside-folder exclusion check is empty; metadata retains `math.NT` and `core = true`.
- Filed text: none found.

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems and GL2ModularityLifting; the change adds no owned object. GlobalGaloisDeformations owns Hecke–Galois data; HilbertModularVarietiesAndShimuraCurves owns the Hilbert moduli inputs; AutomorphicGaloisRepresentationsPartII owns the CM attachment. ClassicalSerreModularity retains its arithmetic applications. The description acknowledges #7284's change on the same Needs line to AL.3.7.2 and says the later merge keeps both changes; the other reported overlaps merge cleanly.

Source independence: changed passages only — four citation lists compared with three supplier READMEs; no source prose or mathematical statement was added. No new comparison with research-source wording was needed. Largest share [KW-II], 20 of 121 locators, carried from the previous review; arrangement unchanged, so the contents comparison was not repeated.

Research link: Layer I states the Skinner–Wiles ordinary lifting theorems (1999), with the abelian-tower construction their proof uses, and Khare–Wintenberger's lifting inputs, which with SerreModularityByCompatibleSystems give Khare–Wintenberger's proof of Serre's conjecture (2009); rests on the README summary and [SW99] §4.6.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam with its printed pages; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Not verifiable

- The description's historical review counts (one blocking and three small points for this folder) cannot be independently reconstructed from the supplied earlier report; the actual changes are described correctly.
- The unchanged Khare–Wintenberger publication venues remain as recorded in the previous review; no changed passage introduces a source or locator.

## Source issues

- none

## For the human reviewers

- none
