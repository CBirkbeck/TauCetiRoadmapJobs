# Review of CertifiedModularFunctionComputation (pull request #5768 at 540cb16)

**Verdict:** accepted

**Summary.** An incremental re-review of the 96 lines changed since `5a20a6c`: the complex-prefix bridge of §4.3 is moved, word for word, to the end of §4.3, and five missing spaces are restored. Both remarks of the previous review are repaired, the move changes no statement and makes the block's backward pointers correct, the bridge was recomputed on four colour sequences, and the build and the dependency check pass. Accepted; no finding, no small correction, no format note, and nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous report had no finding (R); its two non-blocking remarks are accounted for here.

- C01 — repaired: the bridge now follows §4.3's closing paragraph ("…not ownership of another infinite-product construction.") and precedes §4.4; "Equivalently, coefficient n counts…" again follows the prefix identities; "witness above" (line 1044) is now true.
- N01 — repaired: "neighbourhood of 0", "for ψ at 0" (lines 630–631), "at 0", "at ρ" (lines 735–736), "constant coefficient 1" (line 1042). The optional rewording at line 644 was not taken; nothing is wrong there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.3 complex-prefix bridge (moved, text unchanged): prefix equations for all N, n≤N force A=map(E_b) | b=(1,1,0,…); b_m=m; b=0; b_m=1 for even m only; degrees 0–6, A solved from the equations at N=n | A=1,1,2,2,3,3,4 = E; 1,1,3,6,13,24,48 = E (plane partitions); 1,0,0,… = E; 1,0,1,0,2,0,3 = E | holds in each | none |
| "Strict positivity still requires the independent occupation witness above" | b_m=1 for even m only | odd coefficients of A are 0, so positivity fails without b_1≥1; the witness paragraph now stands before the block | true, pointer correct | none |
| "The integer-series theorem above" / "the preceding stabilized E_b" in the moved block | read at the new place | the headline `natural_coefficients_of_colored_euler_product` and E_b's prefix identities are stated earlier in §4.3 | pointers resolve | none |
| §4.2 spacing edits | diff read | "of0"→"of 0", "at0"→"at 0" (twice), "atρ"→"at ρ"; no other character changed | no statement changed | none |

The rows of the previous review for untouched statements stand as in that review, of `5a20a6c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | QSeriesPartitionsAndMockModularForms §1.4 | yes, on main | yes: formal q-Pochhammer tail as a coefficientwise limit, agreement with every prefix, over any commutative ring | needs line untouched |
| 4.3 | QSeriesPartitionsAndMockModularForms §3.5 | yes, on main | yes: `Nat.Partition.genFun (fun _ _ => 1)` and its identification with the inverse of the positive tail | untouched |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, on main | yes: integral finite q-products before any division | untouched |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, on main | yes: a formal quotient identity specialises on a disc; used only for the separate analytic input | untouched |
| 4.3 bridge (moved) | no other roadmap: this roadmap's E_b and Mathlib | n/a | n/a | internal only |
| 4.2 (spacing only) | QSeriesPartitionsAndMockModularForms §§1.4, 3.5, 8.1, 8.4a | yes, on main | yes, as in the previous review | lines citing them untouched |
| 4.2 (spacing only) | VectorValuedModularFunctions §2.1 | yes, on main ("2.1 Fixed cusp expansion") | yes | untouched |
| 4.2 (spacing only) | VertexOperatorAlgebrasAndTensorCategories §1.1, §§5.1–5.2 | yes, on main (units of Layer 1 and Layer 5) | yes, as in the previous review; not used by the edited sentences | untouched |
| 4.2 (spacing only) | GeometryOfNumbersAndQuadraticArithmetic §4.3; ClassicalArithmeticCompletion §2.31 | yes, on main | heading and statement exist; not used by the edited sentences | untouched |

- Source locators checked against the text: 0. The change adds no locator; of the seeded sample only §4.2 and §4.3 are touched, by a relocation and by spaces.
- Library declarations opened at the pins: 0 new; the change names none that the previous review did not open.
- Cross-roadmap citations resolved again on main: 10 sections of 6 roadmaps, all present.
- Record against the merge base: 0 layers or items removed, 0 ids changed, 1 heading added (the bridge, now at the end of §4.3), 0 Lean declarations changed; nothing changed outside the folder.
- Dependency check: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CertifiedModularFunctionComputation/Suggested.lean`: two `sorry` warnings (lines 45 and 56), nothing else; the file is unchanged since `5a20a6c`, and the three elaborated types still match the README statements.
- Pull request text read against the head: no sentence contradicted. The description states the move and the spacing; README only; `Suggested.lean` and metadata unchanged.
- Another open pull request (the Tau Ceti pin bump) changes this roadmap's files; the two heads merge cleanly, so no order needs stating.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, FiniteLinearConstraintCertificates, VertexOperatorAlgebrasAndTensorCategories (main) and the listed open VectorValuedModularFunctions and CertifiedFourierApproximation as in the previous review; nothing shared, and the change moves text without adding an object.

Source independence: changed passages only: 0 new passages to compare (the change relocates one block unchanged and inserts five spaces), so the previous comparison stands: 3 passages compared with 2 sources (BMR2022, MagnussonRaum2022), none shared; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Per the README's statement of purpose and sources, the roadmap gives exact error bounds for Hejhal's method as formulated by Berghaus, Monien and Radchenko (2022), for vector-valued modular functions, with coefficient consumers tied to Manschot and Moore (2007) and Whalen (2014) Rademacher-type expansions.

## Not verifiable

- none

Automatic checks set aside as false positives: the word "catalogue" at lines 1311 and 1458 is ordinary English ("an exhaustive catalogue", "finite-catalogue theorem") in untouched text, not a leftover of the planning process.

## Source issues

- none

## For the human reviewers

- none
