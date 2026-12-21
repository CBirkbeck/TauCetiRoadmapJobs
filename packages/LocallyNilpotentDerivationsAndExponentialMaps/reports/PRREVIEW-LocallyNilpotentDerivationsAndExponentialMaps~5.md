# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7280 at e36dd50)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The title and description accurately identify the revision, its four added headline signatures and its new supplier. The previous two small corrections and one format note remain, none blocking; nothing further is left for a human to decide.

## C01 — The one-variable multivariate cancellation signature restates the preceding target

In `TauCetiRoadmap/LocallyNilpotentDerivationsAndExponentialMaps/Suggested.lean`, line 196, `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` adds no mathematical work beyond line 190. The following single tactic still closes it at the pins:

```lean
exact nonempty_algEquiv_mvPolynomial_fin_two
  (((MvPolynomial.uniqueAlgEquiv A (Fin 1)).symm.restrictScalars k).trans e)
```

Mark it as a sanity check of the representation, or keep this variant only in README §5.5. This carries forward C01 of the previous review.

## C02 — Four signatures remain unnamed in their README items

The items in `TauCetiRoadmap/LocallyNilpotentDerivationsAndExponentialMaps/README.md`, lines 163, 258, 729 and 732, still omit the names `exists_toAlgHom_eq_taylorExpPolynomial`, `ExponentialMap.isFactoriallyClosed_invariants`, `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` and `nonempty_algEquiv_of_polynomial_algEquiv_of_ufd`. Name these in their respective items so readers can match prose to signatures. This carries forward C02; the mathematical statements are unchanged.

## N01 — Two reference entries omit their years

In `TauCetiRoadmap/LocallyNilpotentDerivationsAndExponentialMaps/README.md`, lines 907 and 919, the Kojima and Saha entries still omit their years. Adding them would complete the references; this carries forward N01.

## Previous findings

- R01 — repaired: the historical missing-headlines finding remains repaired by the four theorems at Suggested.lean lines 84, 128, 139 and 149; these are unchanged since the accepted review.
- C01 — not repaired: the `Fin 1` cancellation variant remains an admitted consequence of the preceding theorem; carried above as C01.
- C02 — not repaired: the four declaration names still do not occur in the README; carried above as C02.
- N01 — not repaired: the Kojima and Saha reference entries still omit years; carried above as N01.

## Verified sound

| statement | instances tried | stated side | computed side | result / change |
|---|---|---|---|---|
| §1.5 additive-polynomial classification, cited by the PR description | Over ℤ: f(t)=2t and t²; over 𝔽₂: f(t)=t+t² | f(s+t)=f(s)+f(t) precisely for the stated forms | Differences: 0, 2st, 0 respectively | Matches the supplier citation; no change |
| §5.5 representation variant, C01 | A=k[u,v]; identify the added variable with w | MvPolynomial (Fin 1) A and A[X] | X 0+2 maps to X+2; the single tactic closes the target, reducing sorry warnings from 16 to 15 | Retain small correction |

Untouched statements' adversarial rows stand as in the previous review of `70d7067`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5; Layer 1 Dependencies; supplier contracts | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes, on main | yes | Prime characteristic criterion; characteristic zero via the fraction field |
| §§3.2 and 4.4 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes | Polynomial generators and membership in the generated subfield |

- Change checked: 0 folder lines since `70d7067`; against the merge base, 137 changed lines, 4 added Lean declarations, no removed declaration or layer, and 1 added supplier heading. PR prose agrees.
- Source locators newly checked: 0; no added or changed source passage. The seeded sample and source checks stand from the previous review.
- Library declaration opened: Mathlib `MvPolynomial.uniqueAlgEquiv`, `Mathlib/Algebra/MvPolynomial/Equiv.lean:62`; the representation probe elaborates.
- Dependency check: `depcheck: 69 roadmaps, 251 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks supplied for this head all pass, including the targeted build and supplier-gap check. Independent gate rerun has zero issues except 19 permitted outside-folder files; the exclusion-aware outside diff is empty.
- Direct elaboration: exit 0, 16 sorry warnings only. No signatures changed; the prior binder checks stand. Core metadata remains `core = true`.
- Fingerprint classifications for this folder agree with the base-to-head changes: editorial entries preserve unit statements; §§3.2, 4.2 and 4.5 are classified strengthened. No unclassified unit of this folder was reported.
- Filed text: none found.

Overlap check: read AutomorphismsOfTheAffinePlane (the sole closest-roadmap entry), AdditivePolynomialsAndWoundUnipotentGroups §1.1 and PolynomialDecompositionAndRittTheory §2.1. Ownership remains: plane automorphisms in the first, additive polynomials in the second, polynomial Lüroth in the third, exponential maps and their invariants here. The consumer's intervening change adds a Serre citation and does not change its uses of this roadmap.

Source independence: changed passages only; 0 new roadmap passages and 0 new source comparisons. Largest share remains Kuroda, 20 of about 59 source mentions, as recorded previously. No layer was added, removed or reordered since `70d7067`; the earlier wording and arrangement checks stand.

Research link: Layers 4 and 5 are the exponential-map proof of cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic. This rests on the README's motivation and Kuroda §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Not verifiable

- No new item. Paywalled-source limitations for untouched text remain as recorded in the previous review; no new source verification is claimed.

Automatic checks set aside as false positives: the rule against changes beyond the roadmap under review prevents unrelated edits from escaping review, but the 19 flagged files belong to other roadmap folders explicitly included in this pull request and assigned separate reviews; excluding those folders and the permitted fingerprint record leaves no unrelated change.

## Source issues

- none

## For the human reviewers

- none
