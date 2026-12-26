# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7280 at cc81feb)
**Verdict:** accepted

**Summary.** Accepted: the 13-line update repairs both previous small corrections without changing the mathematical targets. The PR description accurately records the retained signatures and the removed representation variant. No findings or small corrections remain; one inherited format note concerns untouched reference entries and belongs in a separate pull request. Nothing further is left for a human to decide.

## N01 — Untouched text: README References, lines 907 and 919, omit two publication years

In `TauCetiRoadmap/LocallyNilpotentDerivationsAndExponentialMaps/README.md`, the Kojima and Saha entries still omit their years. These entries are unchanged from the merge base; adding the years would complete them in a separate pull request, not this repair.

## Previous findings

- R01 — repaired: Suggested.lean lines 84, 128, 139 and 149 retain the four headline signatures that repaired the historical omission.
- C01 — repaired: the redundant `Fin 1` cancellation signature is absent; README §5.5 retains its statement, and the retained polynomial cancellation theorem implies it.
- C02 — repaired: README lines 163, 258 and 732 name the three retained signatures; the fourth signature was removed.
- N01 — not repaired: References lines 907 and 919 still omit the years; these unchanged base entries are recorded above as an inherited format note.

## Verified sound

| statement | instances tried | stated side | computed side | result / change |
|---|---|---|---|---|
| §1.3 Taylor expansion, newly named | A=ℚ[x], D=∂/∂x; also D=0 | φ(x²)=x²+2xt+t²; invariants=ker D | D(x²)=2x, D²(x²)=2, D³(x²)=0; coefficients x²,2x,1; D=0 gives φ(a)=a | Name matches retained theorem |
| §2.1 factorial closedness, newly named | A=𝔽₂[x,y], φ(y)=y+t, φ(x)=x | Nonzero invariant products have invariant factors | x(x+1)=x²+x is invariant; φ(y(y+1))−y(y+1)=t²+t≠0 | Positive and negative controls agree |
| §5.5 factorial-surface cancellation, newly named | A=A′=ℂ[u,v]; e fixes u,v and sends w to w+u | trdeg A=trdeg A′=2; A≅A′ | e⁻¹(w)=w−u; both composites send w to w; identity on u,v gives conclusion | Name and hypotheses match |
| §5.5 removed representation signature | A=k[u,v]; unique variable mapped to Polynomial.X | MvPolynomial (Fin 1) A≅A[X] | X 0+2 maps to X+2 and back; composing equivalences closes the former signature in one tactic | README statement preserved |

Untouched statements' adversarial rows stand as in the previous review of `e36dd50`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5; Layer 1 Dependencies; supplier contracts | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes, on main | yes | Prime-characteristic criterion and ℚ-algebra case; use the fraction field in characteristic zero |
| §3.2 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes | Polynomial generators and polynomial membership |
| §4.4 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes | Same polynomial Lüroth inputs |

- Change checked: 13 lines since `e36dd50`; three names added and one redundant signature removed. Against the merge base: 150 changed lines, four added signatures, one removed signature, no removed layer; PR prose records these changes and the added supplier.
- Source locators checked: CrachiolaMakarLimanov2005 §2, printed p. 4, and Lemma 2.1(a), printed p. 5; these cover the changed passages in the seeded sample (§§1.3 and 2.1). No source or mathematical statement was added.
- Pinned library declarations opened: `Derivation.taylorExpPolynomial` and `Derivation.coeff_taylorExpPolynomial`, `TauCeti/RingTheory/Derivation/TaylorExp.lean:119,147`; `MvPolynomial.uniqueAlgEquiv`, `Mathlib/Algebra/MvPolynomial/Equiv.lean:62`.
- Automatic checks supplied for this head all pass, including the targeted build and supplier-gap check; the exclusion-aware outside-folder diff is empty. Metadata has `core = true`.
- Independent check outputs: `depcheck: 145 roadmaps, 741 edges, 0 problem(s)`; `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration and the scratch probe exit 0, with 15 sorry warnings only; all 20 declarations were printed with `#check @name`. The three newly named signatures retain their required binders; the removed corollary's one-tactic proof elaborates.
- Fingerprints: 26 classified units, none unclassified; the three updated editorial entries (§§1.3, 2.1, 5.5) preserve their base statements. Other classifications stand as previously reviewed.
- Filed text: none found.

Overlap check: read AutomorphismsOfTheAffinePlane on main and in #6810 (the sole closest-roadmap entry), AdditivePolynomialsAndWoundUnipotentGroups §1.1 and PolynomialDecompositionAndRittTheory §2.1. Owners remain plane automorphisms, additive polynomials and polynomial Lüroth respectively; exponential maps and their invariants belong here. The consumer names the retained cancellation theorem, not the removed variant.

Source independence: changed passages only; two passages compared with one source, CrachiolaMakarLimanov2005, with no copied prose. The third README edit adds an existing Lean name only. Largest share remains Kuroda, 20 of about 59 source mentions, as recorded previously. No layer was added, removed or reordered; the earlier arrangement check stands.

Research link: Layers 4 and 5 are the exponential-map proof of cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic. This rests on the README's motivation and Kuroda §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Not verifiable

- No new item. Earlier limitations on paywalled sources remain; no fresh verification of the unchanged factorial-surface cancellation source is claimed.

## Source issues

- none

## For the human reviewers

- none
