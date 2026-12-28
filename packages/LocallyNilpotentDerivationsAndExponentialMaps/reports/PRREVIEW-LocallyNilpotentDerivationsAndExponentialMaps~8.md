# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the accepted review of `61292a5`, and the current description accounts for its changes against main. The previous description correction is repaired because the two generated goals lists are no longer in the pull request's diff. There are no findings or small corrections and one inherited, nonblocking format note; no question remains for human decision beyond final approval.

## N01 — Untouched text: README References, the Kojima and Saha entries, omit their publication years

In `TauCetiRoadmap/LocallyNilpotentDerivationsAndExponentialMaps/README.md`, References, lines 907 and 919, the two entries still give no year. Both are unchanged from the merge base; completing them belongs to a separate pull request.

## Previous findings

- C01 — repaired: `goals/GRH-items.md` and `goals/LMFDB-items.md` have no diff against the merge base. The description's assertion that only the fingerprint record changes outside roadmap folders now agrees with the head.
- N01 — not repaired: the Kojima entry still gives “Colloq. Math., as cited by Kuroda”; Saha's entry gives an arXiv identifier without a year. Both are untouched base text.

The previous report had no P1 or P2 finding. Its human-review question concerned the two generated lists and no longer applies.

## Verified sound

| statement | instances tried | stated side | computed side | result / change |
|---|---|---|---|---|
| §3.1, named in the current PR description | A = 𝔽₂[x], φ(x) = x + t² | A^φ = algebraic closure of 𝔽₂ in A; A = A^φ[x] | degₜ φ(f) = 2 deg(f) > 0 for nonconstant f; both subalgebras = 𝔽₂; evaluation at x is identity | holds; nontrivial map with D₁ = 0 |
| §3.1, nontriviality hypothesis | A = 𝔽₂[x], φ(x) = x | conclusion applies only when A^φ ≠ A | A^φ = A; algebraic closure = 𝔽₂ ≠ A; hypothesis fails | excluded as required |

The rows for untouched statements stand as in the previous review, of `61292a5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes, on main | yes | additive classification in characteristic p; characteristic-zero clause applies over the fraction field |
| §3.2 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes | polynomial generators for intermediate fields containing a nonconstant polynomial |
| §4.4 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes | polynomial membership in F(f) is composition with f |

- Incremental delta: 0 lines in the folder; README and Suggested.lean are regular files; `core = true` remains present. No section, target, source or layer changed.
- PR prose compared with all 150 changed lines against the merge base: four added headline signatures, one removed duplicate signature, the added additive-polynomial supplier and the retained section ids are accounted for.
- Source locators newly checked: 0; the seeded sample meets no changed passage. No new library signature or one-tactic probe is required by this empty incremental diff.
- Dependency check: `depcheck: 168 roadmaps, 1148 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- The worker's automatic checks and supplier-gap check passed. The targeted build was rerun successfully; direct `lake env lean` elaboration exits 0 with 15 `sorry` warnings only. The standalone gate reports no defect inside this folder.
- Fingerprints: all 26 entries for this folder are identical to those at `61292a5`; 23 editorial and 3 strengthened (§§3.2, 4.2, 4.5), read by the check as recorded.
- Outside changes: 20 files in the other 15 expressly authorized roadmap folders and the fingerprint record; no other file differs from the merge base.
- Filed text: none found.

Overlap check: read AutomorphismsOfTheAffinePlane on main and at #6810, AdditivePolynomialsAndWoundUnipotentGroups §1.1 and PolynomialDecompositionAndRittTheory §2.1. Plane automorphisms and forms belong to the first, additive polynomials to the second, polynomial Lüroth to the third; exponential maps and their invariants belong here. No competing ownership appeared; the overlap report records a clean merge with #6810.

Source independence: changed passages only; 0 roadmap passages changed, so 0 passages were compared with sources this round. Largest share remains Kuroda, 20 of about 59 source mentions, as previously recorded. No layer changed or moved; the previous arrangement comparison stands.

Research link: Layers 4 and 5 are the exponential-map proof of cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic. This rests on the README's motivation and Kuroda §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Filed text

Filed text: none found.

## Not verifiable

- No new item; the previous limitations on paywalled sources remain. No source locator was reopened in this incremental review.

Automatic checks set aside as false positives: the rule against changes outside the authorized roadmap folders prevents unrelated edits from escaping review; the standalone rerun flags 20 files in the other 15 expressly authorized roadmap folders, each assigned a separate review, so these changes do not violate that rule. The worker's scoped checks all passed.

## Source issues

- none

## For the human reviewers

- none

