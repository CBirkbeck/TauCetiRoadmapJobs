# Review of BraidedFusionWittAndCores (pull request #6418 at c41bff4)

**Verdict:** needs changes

**Summary.** Needs changes: the ten changed lines repair the needs line of §4.3, the missing spaces and the description, but the one finding of the previous review stands, since the route of §4.3 is word for word what it was and still rests on four results that no target, cited section or locator provides. There are no small corrections and no format notes; nothing is left for a human to decide.

## R01 (P2) — The route of §4.3 still uses four results that no target, cited section or locator provides

An implementer of §4.3 has the two classification theorems as targets but not what their proofs stand on, and one cited supplier does not contain what it is cited for. Lines 119–153 of the README are unchanged since the previous review, and the suppliers as they are at this head still do not state any of the four.

(a) Natale's Theorem 4.1 is proved from her Theorem 3.1 (an integral weakly group-theoretical braided fusion category is pointed or contains a nontrivial Tannakian subcategory) and Corollary 3.2 (its Γ-anisotropic form, with a Tannakian subcategory of prime dimension): the proof invokes them at Natale2017 lines 599, 612 and 620. The second paragraph of §4.3 (lines 126–136) lists the ingredients of the induction without this existence theorem. FusionArithmeticAndLifting §§0.1–0.3 state towers, closure, weak integrality and descent; its §1.2 proves group-theoreticalness from a symmetric K with `(K′)_ad ⊆ K` and treats the nilpotent case only; its new §0.4 is about nilpotent categories.

(b) "the multiplicity-free generalized Tambara–Yamagami step" (lines 130–131) is, in the proof of Natale's Theorem 4.2, a theorem of another paper: a nondegenerate braided category with generalized Tambara–Yamagami fusion rules is I ⊠ D (Natale2017 lines 662–667, her reference [21], Theorem 5.5). §4.3 gives it neither a statement nor a locator, and ConcreteFusionCategories §§3.1–3.2 construct and classify TY(A,χ,τ) as fusion categories only.

(c) "an Ising braided category" and "an Ising factor has primitive sixteenth-root charge" (lines 122, 149–150): ConcreteFusionCategories §§3.1–3.2, cited for them, has no braiding on TY(ℤ/2), and its reference list says of Siehler's paper "braiding classification is not a target here". No section of BraidedFusionAndModularData or FusionArithmeticAndLifting at this head states the Ising braidings, their nondegeneracy or their Gauss sums either. §3.2 uses "Ising braidings" in the same way.

(d) "Its multiplicative central charge is 1 and is unchanged by the core construction" (lines 147–148): BraidedFusionAndModularData §3.1 defines τ± for a modular category and proves τ⁺τ⁻ = dim; §2.3 makes the centre factorizable and, for spherical categories over ℂ, modular. Neither states τ⁺(Z(A)) = dim(A), and no cited section states that τ⁺/√dim is unchanged on passing to the neutral component of the de-equivariantization. Green–Nikshych assert both inside the proof of Proposition 3.10, by reference to DGNO §6.2 (GreenNikshych2019 lines 425–428).

Smallest change: make each a target of §4.3 (or, for (c), of §3.2) in one sentence with its hypotheses and locator: Natale Theorem 3.1 and Corollary 3.2; the generalized Tambara–Yamagami theorem with its locator in Natale's earlier paper; the braidings on an Ising fusion category with their nondegeneracy and central charge (DGNO Appendix B); and the two central-charge statements with their locators in DGNO §6. The citation of ConcreteFusionCategories then reads "for the Ising fusion category TY(ℤ/2,χ,τ)".

## Previous findings

- R01 — not repaired: lines 119–153 are unchanged ("the multiplicity-free generalized Tambara–Yamagami step"; "Its multiplicative central charge is 1 and is unchanged by the core construction"); raised again as R01 above.
- C01 — repaired: the needs line of §4.3 now reads "BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2", matching the supplier contract.
- C02 — repaired: the description now says "Its weakly group-theoretical core and pointed-centre classifications consume the stated fusion-arithmetic, grading and centre-nondegeneracy suppliers."
- N01 — repaired: "Section 4.3", "Theorem 1.1 and Theorems 4.1–4.2" and "Proposition 3.10" have their spaces, in the README and in the module docstring.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 "The centre is nondegenerate, hence this crossed grading is faithful" (needs line now cites BraidedFusionAndModularData §§1.2, 2.3) | Z(Vec_ℤ/2) with E=Rep(ℤ/2)={1,e}; contrast C=E=Rep(ℤ/2) | centre: E∩C′=Vec, FPdim D=4/2=2, support ℤ/2, core FPdim 4·1/2²=1; contrast: E∩C′=E, FPdim 2·2/4=1, support {e} | faithful exactly when E∩C′=Vec; §2.3 with §1.2 gives C′=Vec for a centre | none |
| 4.3 central charge excludes Ising for a centre (R01 d) | Z(Ising)≃Ising⊠Ising^rev; a pointed factor; one Ising factor | ξ(Z)=ξ·ξ⁻¹=1; pointed ξ⁸=1; Ising ξ primitive 16th root, so ξ(P⊠I)≠1 | statement true; its two inputs are not supplied | R01 |
| 4.3 integral ⇒ pointed core, with Natale Theorem 3.1 as input (R01 a) | C=Rep(S₃); C=Ising | Rep(S₃): Tannakian, core Vec, pointed; Ising: only Tannakian subcategory Vec, core Ising, FPdim σ=√2 | statement true; integrality needed | R01 |

The rows of the previous reviews for statements this change does not touch stand as in the previous review, of `ce8b216`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | towers and witnesses, closure, weak integrality, field of definition; not Natale Theorem 3.1 (R01 a) |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | square-class grading with integral neutral component |
| 4.3 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes (main) | partly | metric groups yes; TY(ℤ/2) only as a fusion category (R01 b, c) |
| 4.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2 | yes (this pull request) | partly | §2.3 factorizable centre, §1.2 trivial transparent centre; central charge of a centre not stated (R01 d) |
| 4.3 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 2.1–2.2, 3.1–3.2 | yes (main) | yes | |
| 4.3 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | |
| 4.3 | PivotalSpherical §§6.3, 6.9 | yes (this pull request) | yes | canonical positive structure over ℂ |

- Source locators checked against the text this round: 5 passages for R01 (Natale2017 lines 599, 612, 620 and 662–667; GreenNikshych2019 lines 425–428). The four locators the diff respaces (Natale Theorems 1.1, 4.1–4.2; Green–Nikshych Proposition 3.10) were verified in the previous review and their numbers are unchanged.
- Cross-roadmap citations resolved: the 7 rows above, on main or at this head; §§1.2 and 2.3 of BraidedFusionAndModularData read at this head (lines 97–118 and 143–156).
- Suppliers changed since `ce8b216` and read for R01: BraidedFusionAndModularData (new text in 4.1 and §§4.4–4.6), FusionArithmeticAndLifting (new §0.4), BasedRingsAndFusionGradings (new §§3.4–3.6), PivotalSpherical (braided pivotalization): none states (a)–(d).
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding. Its docstring's statement that the §4.3 headline is not statable stands as in the previous review.
- No file outside the pull request's own ten roadmap folders is changed.
- Description read against this head: its paragraph on this roadmap agrees with §§4.1–4.3 and the contracts.

Overlap check: read WeaklyGroupTheoreticalBraidImages, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting); arithmetic Witt quotient, its relations and the metric-group dictionary: FiniteQuadraticModuleWittTheory; categorical injection and Ising comparison: here (§3.2); core classification and pointed core of a centre: here (§4.3), consumed by WeaklyGroupTheoreticalBraidImages; closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the diff changes no prose beyond a needs line and four respaced locators, so 0 new passages were compared; largest share DMNO, 28 of 47 locators, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

## Not verifiable

- Natale's earlier theorem on generalized Tambara–Yamagami fusion rules (her reference [21], Theorem 5.5) was not opened; R01 (b) rests on Natale2017's own citation of it.

## Source issues

- **Misprint** in GreenNikshych2019 at the proof of Proposition 3.10, p. 10: the source says the canonical spherical structure is on the integral category Z(A); it should be the weakly integral (pseudo-unitary) category Z(A), as its preceding clause says; affects nothing.
- **Misprint** in Natale2017 at the proof of Theorem 4.2, p. 15: the source says the adjoint subcategory is pointed by Proposition 4.1 (twice); it should be Theorem 4.1, there being no Proposition 4.1; affects nothing.

## For the human reviewers

- none
