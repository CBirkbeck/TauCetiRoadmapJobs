# Review of HopfologicalAlgebra (pull request #6879 at 01aecac)
**Verdict:** accepted

**Summary.** The previous finding is repaired: the antipode-square docstring now gives the correct nonvanishing criterion and distinguishes fixing one element from being the identity on the algebra. The six-line repair introduces no new finding; there are no small corrections or format notes. The checks and elaboration pass, and no additional question remains for human reviewers before final approval.

## Previous findings

- R01 — repaired: `TauCetiRoadmap/HopfologicalAlgebra/Suggested.lean`, lines 365–368, now says “`S²(x) ≠ x` exactly when `Q ≠ 1` and `x ≠ 0`” and explicitly limits the consequence of `Q = 1` to this element.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Antipode identities in the changed docstring | General grouplike `K`, skew-primitive `d`, `Kd = QdK` | `S(dK⁻¹) = K(−K⁻¹d) = −d`; `S²(x) = K⁻¹d = Q⁻¹x` | agrees with §7.3a and the signature | none |
| Corrected biconditional | Any field and vector `x` | `S²(x) − x = (Q⁻¹ − 1)x`; nonzero iff both factors are nonzero; `Q⁻¹ − 1 ≠ 0 ↔ Q ≠ 1` | both directions; scalar criterion proved in Lean | repaired |
| Zero-element boundary | `H = ℚ[t,t⁻¹]`, `K = t`, `d = 0`, `Q = 2` | `x = 0`, `S²(x) = 0`, `Q⁻¹x = 0`; biconditional: false ↔ false; `S² = id` | previous counterexample now covered | repaired |
| Unit-parameter boundary | `H = 𝔽₂[t]`, primitive `d = t`, `K = 1`, `Q = 1` | `x = t`, `S²(x) = t = Q⁻¹x`; biconditional: false ↔ false, although `x ≠ 0` | characteristic two also covered | none |
| Nontrivial Taft specialization | Sweedler algebra over `ℚ`, `Q = −1`, independent generator `x` | `S²(x) = −x = Q⁻¹x`; `−x − x = −2x ≠ 0`; biconditional: true ↔ true | implies `S² ≠ id` | none |
| Fixing the chosen element does not fix the whole algebra | Sweedler algebra over `ℚ`; choose `K = 1`, `d = 0`, `Q = 1` | Chosen `x = 0` is fixed; independent Taft generator `y` satisfies `S²(y) = −y ≠ y` | revised final sentence is correct | repaired |

Untouched statements and their adversarial rows stand as in the previous review, of `6ea6287`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3b, dependent on 7.3a | QuantumGroups §8.5 | yes, on main | yes | `TauCetiRoadmap/QuantumGroups/README.md`, lines 1564–1610: finite Hopf modules, right duals through `S`, left duals given bijectivity of `S` |

- Source locators rechecked: 2, EGNO Example 5.5.6 and Exercise 5.5.7(i), printed p. 100; the example supplies the Taft witness, the exercise the skew-primitive antipode formula.
- Pinned library declarations opened: 2, `smul_eq_zero` and `smul_left_inj`, `Mathlib/Algebra/Module/Torsion/Free.lean`, lines 117 and 209; scalar cancellation supplies the corrected criterion.
- Signatures: fresh `#check @name` for all 33 actual declarations succeeded; the relevant signature retains its field, Hopf-algebra and three element hypotheses, matching §7.3a. All non-comment Lean text is identical to `6ea6287`.
- Elaboration: `Suggested.lean` succeeds with only 14 `sorry` warnings; the separate proof of the scalar biconditional succeeds without warnings or admissions.
- Automatic checks at this head: all passed, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Independently rerun outputs: `depcheck: 62 roadmaps, 219 edges, 0 problem(s)`; `sections: 0 finding(s) against 1c16f8e45459 (CYCLE, UNRESOLVED and HELD block)`.
- Record and scope: no README, metadata, declaration, supplier or fingerprint-record changes since `6ea6287`; the five editorial classifications still pass. No changes outside the folder except its authorized fingerprint record against the PR base.
- PR title and description agree with the head: they describe the extension of §§7.3a–7.3b, the corrected docstring, unchanged statements and the retained supplier; earlier numerical controls are explicitly historical.

Overlap check: no object or ownership changes; the prior audit of HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, StablePeriodicCurved and ExteriorBosonizationTensorCategories stands as in `6ea6287`. The current overlap report lists no conflicting edits or dropped cited ids.

Source independence: changed passages only; 1 docstring compared with 1 source at 2 locators, EGNO Example 5.5.6 and Exercise 5.5.7(i), with no copied expression. EGNO supplies 2 of 2 locators rechecked; arrangement unchanged, so the prior contents comparison stands.

Research link: Hopfological algebra after Khovanov (2016) and Qi (2014), used by Khovanov–Qi (2015) and Laugwitz–Qi (2022) for categorification at roots of unity; the change relates Qi's Taft presentation to that of Etingof–Gelaki–Nikshych–Ostrik (2015). Rests on the README's references and the two sources read.

Scope: mainstream mathematics — the change adds the Taft presentation of Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205 (2015), Example 5.5.6 (title page and example read), compared with that of Qi, Compos. Math. 150 (2014), §2 (arXiv v2 read); no source of the author's own.

## Not verifiable

- none within the incremental review.

## Source issues

- none

## For the human reviewers

- none
