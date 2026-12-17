# Review of BraidedFusionWittAndCores (pull request #6418 at 871301d)

**Verdict:** accepted

**Summary.** Accepted: the 38 changed lines repair the one finding of the previous review, since the four inputs of the route of §4.3 (Natale's existence theorem, the generalized Tambara–Yamagami theorem, the Ising braidings with their central charge, and the two central-charge statements for a centre) are now targets with locators, each read in its source and found to state what the README says. One small correction (a section number in DGNO) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The invariance of the central charge under the core construction is in DGNO §6.3, not §6.2

A reader who opens DGNO §6.2 for the second of the two central-charge targets of §4.3 ("unchanged on passing to the neutral component in the core construction (DGNO §6.2)", lines 154–156) finds only the first: §6.2 defines the Gauss sums and the multiplicative central charge and, in Example 6.9, gives `τ⁺(Z(C)) = dim(C)` for a spherical C. The invariance is Theorem 6.16 with Corollary 6.18, `ξ(E′ ⊠_E Vec) = ξ(C)` for an isotropic Tannakian E in a pre-modular C, in §6.3 (DGNO lines 3149, 3245 and 3293, printed p. 68 of the arXiv version).

Cite "DGNO Example 6.9" for the centre and "DGNO Theorem 6.16 and Corollary 6.18" for the invariance, in the sentence, in the Source line of §4.3 (line 165) and in the DGNO entry of the References ("§6.2 for central charge under modularization", line 209). The pull request's description repeats "DGNO §6.2" for both and would follow.

## N01 — The generalized Tambara–Yamagami theorem is cited through another paper's reference number

"the earlier paper cited as [21] in Natale 2017, Theorem 5.5" (lines 137–138 and 164–165) can be resolved only with Natale's bibliography in hand, and the References do not list the paper. It is Natale, Faithful simple objects, orders and gradings of fusion categories, Algebraic & Geometric Topology 13 (2013), Theorem 5.5 (arXiv:1110.1686, same number); naming it and adding the entry would do.

## Previous findings

- R01 — repaired: §4.3 now has "Prove the existence input … (Natale Theorem 3.1 and Corollary 3.2)", the I ⊠ D theorem with its locator, "Prove τ⁺(Z(A)) = dim(A)"; §3.2 has "classify its braidings, prove that they are nondegenerate" (DGNO Appendix B).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 existence input (Natale Theorem 3.1, Corollary 3.2) | Rep(S₃); Ising; Vec_ℤ/3 with a nondegenerate form | Rep(S₃): integral, not pointed, itself Tannakian of dimension 6; Ising: nonintegral, only Tannakian subcategory Vec (I_ad = sVec); third: pointed | holds; integrality is needed, and is stated | none |
| 4.3 nondegenerate with generalized Tambara–Yamagami rules ⇒ I ⊠ D | Ising ⊠ C(ℤ/3,q); Rep(D₄) | first: (X⊠g)(X⊠h) = (1+δ)⊠gh, invertibles only, FPdim X = √2; Rep(D₄): same rules, symmetric, FPdim X = 2 ≠ √2 | holds; nondegeneracy is needed, and is stated | none |
| 3.2 Ising braidings: nondegenerate, central charge a primitive 16th root | I_{ζ,ε}, ζ⁸ = −1, twists 1, −1, εζ⁻¹, d(X)² = 2 | τ⁺ = 1 − 1 + 2εζ⁻¹; √dim = 2; ξ = εζ⁻¹, ξ⁸ = −1; 2 fusion categories × 4 braidings = 8 = number of ζ | holds for both spherical structures | none |
| 4.3 τ⁺(Z(A)) = dim(A), ξ = 1, unchanged on the core | A = Vec_ℤ/2, Z(A) toric code, E = {1,e}; Z(Ising) | twists 1,1,1,−1: τ⁺ = 2 = dim A, ξ = 2/√4 = 1; E′ ⊠_E Vec = Vec, τ⁺ = 1 = 2/dim E; Z(Ising): ξ·ξ⁻¹ = 1 | holds; the invariance is DGNO §6.3 | C01 |

The rows of the previous reviews for statements this change does not touch stand as in the previous review, of `c41bff4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | FiniteQuadraticModuleWittTheory §§1.1, 2.1–2.2 | yes (this pull request) | yes | Witt quotient, prime-primary relations, metric-group dictionary; §2.2 now also needs its §0.1 |
| 3.2 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes (main) | yes | metric groups and TY(ℤ/2,χ,τ) as a fusion category; the braidings are now a target of 3.2 |
| 3.2 | BraidedFusionAndModularData §§3.1, 4.1 | yes (this pull request) | yes | Gauss sums, finite order of twists |
| 3.2 | PivotalSpherical §6.3 | yes (this pull request) | yes | complex comparison only |
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | witnesses, closure, weak integrality, field of definition; the existence theorem is now a target of 4.3 |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | |
| 4.3 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes (main) | yes | as for 3.2 |
| 4.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2 | yes (this pull request) | yes | τ± and nondegenerate centre; τ⁺(Z(A)) = dim(A) is now a target of 4.3 |
| 4.3 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 2.1–2.2, 3.1–3.2 | yes (main) | yes | |
| 4.3 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | |
| 4.3 | PivotalSpherical §§6.3, 6.9 | yes (this pull request) | yes | |

- Source locators checked against the text this round: 9. Natale2017 Theorem 3.1 (line 482), Corollary 3.2 (line 522), the use of [21, Theorem 5.5] (line 665) and the entry [21] (line 970); Natale2013 Theorem 5.5 (line 616, stated for modular C, which a nondegenerate category with these fusion rules is, its simple objects having FPdim² ∈ ℤ); DGNO Corollaries B.12, B.13 and B.16 (lines 4059–4099), Remarks B.22 (line 4187), Example 6.9 (line 3144), Theorem 6.16 and Corollary 6.18 (lines 3245, 3293).
- Seeded sample: of its eleven targets the change touches 3.2 and 4.3, checked above; the others stand as verified in the earlier reviews.
- Cross-roadmap citations resolved: the 11 rows above, on main or at this head; the headings of every cited section were read again at this head, and the changes of FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting, BasedRingsAndFusionGradings and BraidedFusionAndModularData since `c41bff4` remove none of them.
- Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged and elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own ten roadmap folders is changed; the head merges with main without conflict.
- Description read against this head: its paragraph on this repair names the four inputs as §§3.2 and 4.3 now state them (with the section number of C01).

Overlap check: read WeaklyGroupTheoreticalBraidImages, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting); arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2), as the contract now says; core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; 5 passages (the Ising sentence of 3.2, the existence and Tambara–Yamagami sentences and the central-charge sentences of 4.3, the contract sentence) compared with 3 sources (Natale2017, Natale2013, DGNO), none shared; largest share DMNO, 28 of the 47 locators counted in the previous review (this change adds locators to Natale and DGNO only, about six); no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Not verifiable

- none: every text the changed passages cite was read (Natale2013 as arXiv:1110.1686v1, whose Theorem 5.5 carries the number Natale2017 cites from the published version).

## Source issues

- **Misprint** in GreenNikshych2019 at the proof of Proposition 3.10, p. 10: the source says the canonical spherical structure is on the integral category Z(A); it should be the weakly integral (pseudo-unitary) category Z(A), as its preceding clause says; affects nothing.
- **Misprint** in Natale2017 at the proof of Theorem 4.2, p. 15: the source says the adjoint subcategory is pointed by Proposition 4.1 (twice); it should be Theorem 4.1, there being no Proposition 4.1; affects nothing.

## For the human reviewers

- none
