# Review of BraidedFusionWittAndCores (pull request #6418 at bbe3114)

**Verdict:** accepted

**Summary.** Accepted: the 21 changed lines make the two repairs the previous review offered, and both are right. The central-charge targets of §4.3 now cite DGNO Example 6.9 for `τ⁺(Z(A)) = dim(A)` and Theorem 6.16 with Corollary 6.18 (§6.3) for the invariance under the core construction, and the generalized Tambara–Yamagami theorem is cited by its own paper, which the References now list; each locator was read in its source. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: "Prove τ⁺(Z(A)) = dim(A) (DGNO Example 6.9) … unchanged on passing to the neutral component in the core construction (DGNO Theorem 6.16 and Corollary 6.18 in §6.3)"; the Source line, the References entry and the description agree.
- N01 — repaired: "(Natale, *Faithful simple objects, orders and gradings of fusion categories*, Theorem 5.5)"; the Source line gives arXiv:1110.1686v1 and the References give Algebraic & Geometric Topology 13 (2013).

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 `τ⁺(Z(A)) = dim(A)`, central charge 1 (DGNO Example 6.9) | A = Vec_ℤ/3: simples (a,χ_b), twist ω^{ab} | τ⁺ = Σ_{a,b} ω^{ab} = 3 + 0 + 0 = 3 = dim A; ξ = 3/√9 = 1 | holds; the example is stated for spherical A, which the README's transported positive structure supplies | none |
| 4.3 central charge unchanged on the core (DGNO Theorem 6.16, Corollary 6.18) | C = Z(Vec_ℤ/3), E = {(0,χ)}; C = Ising ⊠ toric code, E = 1 ⊠ {1,e} | first: E′ = E, fibre Vec, τ⁺ = 1, 1·dim E = 3 = τ⁺(C), ξ = 1 both sides; second: fibre Ising, τ⁺(Ising)·2 = τ⁺(C), ξ = εζ⁻¹ both sides | holds | none |
| 4.3 nondegenerate with generalized Tambara–Yamagami rules ⇒ I ⊠ D (Natale 2013, Theorem 5.5) | Ising ⊠ C(ℤ/3,q); Ising ⊠ Ising | first: (X⊠g)(X⊠h) = (1⊕ψ)⊠gh, invertibles only; second: (X⊠1)(X⊠X) = (1⊕ψ)⊠X, not invertible, and FPdim(X⊠X) = 2 ∉ {1, √2} | holds in both directions on the instances | none |

The rows of the previous reviews for statements this change does not touch stand as in the previous review, of `871301d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | unchanged since `871301d` |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | unchanged since `871301d` |
| 4.3 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes (main) | yes | |
| 4.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2 | yes (this pull request) | yes | changed since `871301d` in §§4.1–4.7 and its contracts only; §§2.3 and 3.1 read again: nondegenerate centre, τ± |
| 4.3 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 2.1–2.2, 3.1–3.2 | yes (main) | yes | |
| 4.3 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | |
| 4.3 | PivotalSpherical §§6.3, 6.9 | yes (this pull request) | yes | unchanged since `871301d` |

- Source locators checked against the text this round: 4. Natale2013 Theorem 5.5 (arXiv:1110.1686v1, line 616: modular C has these fusion rules iff C ≃ I ⊠ B with B pointed modular); DGNO Example 6.9 (line 3144, in §6.2), Theorem 6.16 (line 3245) and Corollary 6.18 (line 3293), both in §6.3 (heading at line 3149), arXiv:0906.0620v3.
- Venue of the added reference: Crossref record of DOI 10.2140/agt.2013.13.1489 gives Algebraic & Geometric Topology 13 (2013), 1489–1511, as the References say.
- Seeded sample: of its eleven targets the change touches 4.3 only, checked above; the others stand as verified in the earlier reviews.
- Cross-roadmap citations resolved: the 7 rows above, each heading found at this head or on main.
- Dependency check: `depcheck: 42 roadmaps, 135 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged and elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own ten roadmap folders is changed; the head merges with main without conflict. The files changed outside this folder since `871301d` are in BraidedFusionAndModularData and CoalgebraFiltrationsAndChevalley, both the pull request's own.
- Description read against this head: its paragraph on this roadmap names the Natale paper by title and gives DGNO Example 6.9 and Theorem 6.16 with Corollary 6.18 in §6.3, as the head does; it says the pull request adds this roadmap, which is so.

Overlap check: read WeaklyGroupTheoreticalBraidImages, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous review, the change adding no object; arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; 3 passages (the Tambara–Yamagami sentence and the central-charge sentence of 4.3, the DGNO entry of the References) compared with 2 sources (Natale2013, DGNO), none shared; largest share DMNO, as counted in the earlier reviews (this change adds locators to Natale2013 and DGNO only); no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Not verifiable

- none: every text the changed passages cite was read (Natale2013 as arXiv:1110.1686v1, DGNO as arXiv:0906.0620v3).

## Source issues

- none

## For the human reviewers

- none
