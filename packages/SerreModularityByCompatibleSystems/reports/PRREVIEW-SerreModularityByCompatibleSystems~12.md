# Review of SerreModularityByCompatibleSystems (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the citation repairs introduce no mathematical defect, and the previous small correction is repaired. There are no findings, small corrections or format notes. No additional question requires a human decision; the fingerprint classifications could not be independently verified.

## Previous findings

The review of `70f8b4d` had no R-numbered findings.

- C01 — repaired: the Check in `TauCetiRoadmap/SerreModularityByCompatibleSystems/README.md` §S2.2, line 170, now explicitly attributes Definition 2.1 and its bound to Khare–Wintenberger [KW-I], pp. 4–5. The added attribution matches the source.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §S2.2 Check: the good-dihedral bound excludes `q = 5` | `t = q = 5`, other ramified primes and coefficient characteristic at most 3 | Required: `5 > max(3,5,3) = 5`, false. At `t = 13`, `13 > 5`, true. | KW-I Definition 2.1 gives precisely this obstruction. | Attribution repaired. |
| §S2.2 Check: the Dickson step does not itself exclude 5 | Exceptional solvable groups `A₄`, `S₄`; dihedral group of order 10 | `12 mod 5 = 2`; `24 mod 5 = 4`; `10 mod 5 = 0`. | The exceptional orders exclude 5; the dihedral case remains possible. | No mathematical change. |
| §S1.2 lifting input named by the changed citation | `p = 3`, residual representation `1 ⊕ χ̄₃` | `p* = −3`; on `G_{ℚ(√−3)}`, both characters are 1, so the invariant subspace has dimension 2. | Excluded by §12.1's absolute-irreducibility hypothesis; the ordinary branch is separate. | Supplier name made explicit. |

The rows for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| S1.2 | GL2ModularityLifting §§12.1–12.3, 12.5, 8.8, 9.3 and 10.15 | yes, main | yes | Rational lifting and transfer statements; LL/CC hypotheses are explicitly retained by the supplier. |
| S1.2 | CompletedCohomologyAndLocalGlobalCompatibility §§5.4, 5.6, 6.3, 6.5 and 6.6 | yes, main | yes | Breuil–Mézard consequences, locally algebraic vectors, exports and the globalisation audit. |
| S1.2 | PadicLocalLanglandsForGL2Qp §§4.5, 6.1–6.2 and 6.6 | yes, main | yes | Local identities and inequalities in their stated residual cases; §S1.2 separately names the patched inputs. |
| S1.2 | ClassicalSerreModularity §I.1 | yes, this PR | yes | Residually reducible ordinary lifting, with distinguishedness and irreducibility. |
| S1.2 | ClassicalSerreModularity §R33.1.2 | yes, this PR | yes | Local residual globalisations and modular seeds constructed through potential modularity. |
| S1.2 | ClassicalSerreModularity §R33.1.3 | yes, this PR | yes | Twist-two vanishing for number fields at odd primes. |
| S1.2 | ClassicalSerreModularity §I.3 | yes, this PR | yes | Residual links and modularity transfer relative to a lifting hypothesis. |
| S1.2 | ArithmeticGaloisRepresentations Layer 4 | yes, main | yes | Oddness, Dickson's classification and restriction of residual images. |
| S2.2 | ClassicalSerreModularity §R27.1.3 | yes, this PR | yes | Prime-field Chebotarev selection; its prime `p` is this section's `q`. |
| S2.2 | ClassicalSerreModularity §I.3 | yes, this PR | yes | Prescribed lifts and systems through them; this section retains weight two and the auxiliary local type. |

- Sources: 3 locator groups compared with the changed passages: KW-I Definition 2.1, pp. 4–5; DP Theorems 1.4–1.7, pp. 4–5; DP Lemma 2.1, pp. 11–12. Other seeded targets are unchanged.
- Libraries: 3 native carriers opened at the pins: `Field.absoluteGaloisGroup` (Mathlib/FieldTheory/AbsoluteGaloisGroup.lean:44), `Matrix.GeneralLinearGroup` (Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:43), `HeckeRing.GL2.Newform` (TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean:109).
- Supplier citations: all 10 rows resolved; 22 section references and one layer reference, counting the repeated citation of §I.3.
- Automatic checks: all worker checks passed, including the targeted build, dependency, section and supplier-gap checks; no failures set aside. Independent check outputs appear below.
- Elaboration: `Suggested.lean` passed with only four `declaration uses sorry` warnings, at lines 112, 121, 130 and 143. No Lean declaration changed; the prior signature and one-tactic reviews stand.
- Record and description: all 7 layer headings remain; section counts S1/S2/S3/S6/S7 are 6/4/4/5/7, as the description says. Its new attribution sentence matches line 170. No unauthorized outside path changed against the merge base.
- Metadata: `core = true` fits number theory; the metadata addition since `70f8b4d` is inherited from main, with no metadata diff against the merge base.
- Filed text: none found.

Independent dependency check:

```text
depcheck: 152 roadmaps, 795 edges, 0 problem(s)
```

Independent section check:

```text
sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read ClassicalSerreModularity on main, at this head and in #6810/#7280/#7284, and GL2ModularityLifting and SmallRamificationAndAbelianVarietyBaseCases on main and in #6810. Prescribed lifts, good-dihedral primes and globalisations belong to ClassicalSerreModularity; conditional lifting to GL2ModularityLifting; terminal base cases to SmallRamificationAndAbelianVarietyBaseCases. The update adds no object or competing owner. #6810's README for this folder equals main's; it introduces no conflicting repair. The five supplier-id collisions concern other folders reviewed separately.

Source independence: changed passages only; 2 passages compared with 2 sources (DP and KW-I), no borrowed expression. DP has the largest share, 22 of 52 Source-line citations. No layer was added, removed or reordered since `70f8b4d`, so the arrangement comparison was not repeated. The metadata change contains no source material.

Research link: Layers S1–S5 are Dieulefait–Pacetti's simplified proof (2021) of Khare–Wintenberger's theorem (2009); S6 is the strong form (Khare–Wintenberger Theorem 1.2; Khare 2005 for level one); S7 gives their Theorem 10.1(i) and Corollary 10.2(ii), Artin's conjecture for odd two-dimensional representations. Rests on the README and on DP, KW-I and Kh as read.

Scope: mainstream mathematics — Number theory; citation repairs add no targets. Headline sources: Khare–Wintenberger, Invent. Math. 178 (2009); Khare, Duke Math. J. 134 (2006); Dieulefait–Pacetti, RACSAM 117 (2023). Venues verified through publisher/repository records and KW-I's bibliography.

Scope evidence: [Springer verifies KW-I's venue and authors](https://link.springer.com/article/10.1007/s00222-009-0205-7); [Barcelona's repository verifies DP's published version](https://diposit.ub.edu/items/f155e558-2c37-4217-a9bb-27dd8876a210); KW-I reference [24], p. 22, gives Kh's Duke publication. KW-I §10 identifies the compatible-system and Artin applications. The changes add no contributor-devised result; the cited authors are Khare, Wintenberger, Dieulefait and Pacetti, with no attribution to `roed-math`. Native Galois groups, matrix representations and newforms exist at the pins; the intervening arithmetic is assigned to named suppliers.

## Not verifiable

- The fingerprint report could not be produced by the worker; the classification kinds in the PR's record were not audited.
- KW-II, Kh97 and the Skinner–Wiles texts were not reopened; their citations are outside the changed passages, as in the previous review.

## Source issues

- none

## For the human reviewers

- none
