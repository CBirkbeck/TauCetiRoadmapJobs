# Review of HigherGroupoidClassifyingSpaces (pull request #6817 at 5e65d96)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The strict normalization equations are gone, §1.3 now builds the maps of classifying spaces for weak monoidal homomorphisms through the Grothendieck nerve and gives a pointed refinement, and the cited source theorems state what the text takes from them. There are three small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — In §1.3 the tracks of the identity and composition homotopies are called constant, where the text's own model makes them null loops

In §1.3 (lines 235–237) the text says of the comparisons at the distinguished vertex: "Their realized tracks are constant, so the homotopies are based." The component there is an identity 1-cell of the bicategory of simplices (Carrasco–Cegarra–Garzón (20): the comparison is the identity on objects). In that bicategory a 1-cell u is seen through the object ([1],u), which differs from ([0],*), and the next paragraph of §1.3 itself says that the path of the identity 1-cell "contracts using the index degeneracy [1]→[0]": a null loop, not a constant path. Whether the track is literally constant depends on how the homotopy attached to a transformation is realized, which the README does not fix.

The conclusion is unaffected. It would be safer to say that the tracks are null relative to their endpoints and that the relative homotopy extension step of the following paragraph makes the homotopies based, exactly as for a monoidal transformation.

## C02 — The "product comparison in the proof of Theorem 4.2.3" is not in that proof

In §1.3 (lines 250–251): "The product comparison in the proof of Theorem 4.2.3 is a homotopy equivalence." The source's proof applies the classifying space to the cylinder T×[1] and writes the result as the product of the classifying space of T with that of [1], with no map named and no argument (Cegarra–Heredia, arXiv v2, end of the proof of Theorem 4.2.3, p. 31). An implementer who opens the proof finds nothing to formalize. The sentence is true, but it is this roadmap's own step: say so in the closing paragraph of §1.3, which lists what the pointed refinement adds to the source, and name the map (the pair of projections) and a route, for instance through the geometric nerve, where unitary representations into a product are pairs of representations.

## C03 — "Kan simplicial truncations" in §2.2 does not say which model is meant, and one of the two is already on main

In §2.2 (lines 350–356) the Postnikov maps are built "as Kan simplicial truncations", and "what this section adds is the explicit simplicial model". Two models fit. One is the nerve of the categorical-group and group truncations of §1.4. The other is the quotient of the Kan complex N(B) that identifies simplices with the same faces of dimension at most n; AlgebraicTopology §8.20 on main defines that quotient for every Kan complex and proves that it is Kan, that the quotient map is an isomorphism on πᵢ for i≤n, that higher groups vanish, and that the first stage is the nerve of the fundamental groupoid. The two models differ as simplicial sets (the first identifies isomorphic 1-cells, the second only parallel 2-cells with equal boundary) and are both Postnikov sections, so no stated result changes.

Say which is meant. If it is the nerve of the truncations of §1.4, one clause suffices. If it is the quotient, cite AlgebraicTopology §8.20 on the `*Needs:*` line of §2.2 and under the AlgebraicTopology supplier contracts, and drop "Prove the retained homotopy groups" for the stages, since §8.20 states it.

## N01 — §1.3 carries four results on one `*Needs:*` line

Section 1.3 now holds the computation of π₁–π₃, the classifying-space maps of monoidal homomorphisms, their pointed refinement and the comparison with the realization of the nerve. The first needs neither AlgebraicTopology §4.5 nor §4.9. Sections of their own for the later three would let the homotopy groups be scheduled without them.

## Questions for the author

- In §1.3 the formulas for the induced map on π₂ and π₃ are to be verified "on the degree 1–3 representatives". The comparison of Theorem 5.3.1 is a zigzag through a bisimplicial set; is the intended route to identify the classes of degree 2 and 3 across each leg of the zigzag, as the text does for edges, or to deduce them from π₁ and naturality? I could not tell from the text, and the source does not treat based classes.

## Previous findings

- R01 (the strengthened normalization equations admit no homomorphism) — repaired. The equations are removed. §0.2 now reads "On homomorphic representations use the push-forward and its identity and composition comparisons in Cegarra–Heredia Lemma 2.6.1", and keeps the indiscrete model as a Check; §1.1 no longer asserts maps of nerves; §1.3 constructs the maps "through the classifying space of the suspension" and transports them by Theorems 5.3.1 and 5.6.1; §2.1 uses "postcomposition with the based classifying-space map of §1.3". This is the route the previous review asked for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 coherent tensor; suspension of a monoidal transformation | one object, one 1-cell, 2-cells A; transformation between maps of discrete G | A abelian by Eckmann–Hilton; vertex component the unit, so track is the unit edge | consistent with 1.3 | none |
| 0.2 Check (indiscrete ℕ) | a∘b=a+b+1, identity 0, tensor constant 0 | 0∘0=1; H(0)∘χ=H(0)+χ+1≥1; target unitor 0 | Check true, separates comparison from equality | none |
| 0.2 translations | discrete (ℕ,+); discrete S₃ | ℕ: 1+ℕ misses 0; S₃: g⁻¹(gx)=x | hypothesis present | none |
| 0.3 unitary representations | [1]…[4]; discrete G | source Def. 2.1.1: F_a:F_j→F_i, F_(a,b):F_a⊗F_b⇒F_ab; degree n gives Gⁿ | agrees | none |
| 1.1 nerve, coskeletality | p=4, p≥5 | source after Def. 5.1.1: p≥4 determined by boundary; p≥5 every boundary fills | agrees | none |
| 1.2 Kan, πₙ=0 for n≥4 | Σ²A; 5-horn | π₃=A, π₄=0; alternating sum of six face defects 0, five zeros force sixth | agrees with source §5.7 | none |
| 1.3 π₁–π₃ | discrete S₃; Σ²A | (S₃,0,0); (0,0,A); source §5.7: tensor, horizontal, vertical composition | agrees | none |
| 1.3 map C(H) | arrow over a:[q]→[p], fibre y→a*x | source (16): F_q then θ:F_q a*x→a*F_p x; README the same order | agrees | none |
| 1.3 basepoint and comparison homotopies | vertex ([0],*) | N₀ discrete, so degree-0 components are identities; (20),(21) identity on objects | based up to a null loop | C01 |
| 1.3 cylinder track | θ:F⇒G, edge (1_*,1→0) | source: x↦Gx⊗θ_p, so G(1_*)⊗θ_*; discrete G: gF(x)=G(x)g, track g | agrees; Check true | C02 |
| 1.3 relative extension | pair (X×I, X×{0,1}∪{x₀}×I) | CW pair; AlgebraicTopology §4.5 gives the cylinder extension property | applies | none |
| 1.4 actions, categorical group as 2-type | ℤ/2 on ℤ/3 by inversion; identity 2-cells | action inversion; π₃=Aut(id)=1 | consistent with 1.3 | none |
| 2.1 based maps from BG | G=ℤ/2, B discrete S₃ | based classes 4 homomorphisms; free classes 2 | based statement correct | none |
| 2.2 lift classification | π₁=π₂=ℤ/m, k₃ generator; k₃=0 | H³(ℤ/m;ℤ/m)=ℤ/m, no lift; H²=ℤ/m, torsor | agrees | none |
| 2.2 stages | N of a group; Γ(A[2]) | quotient model: P₁=K resp. point; categorical model the same up to equivalence | two models, both sections | C03 |
| 2.3 quadratic operation | S²: n=2, −1; ℤ/2 with q(1)=−1 | W(2ι)=2η+[ι,ι]=4η; W(−ι)=η; b(1,1)=q(0)/q(1)²=1, W(1)=−1 | agrees with FourManifolds §2.2 | none |
| Headline: 3-type | as 1.1–1.3 | as above | sound | none |
| Headline: maps from BG | as 2.1, naturality through 1.3 | as above | sound | none |
| Headline: Postnikov lifts | as 2.2 | as above | sound | none |
| Headline: W quadratic | (nx)∘η=n(x∘η)+C(n,2)[x,x], [x,x]=2x∘η | n+n(n−1)=n² | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | TauCetiRoadmap.StableHomotopyKTheory §§1.32–1.33 | yes | yes | bar nerve of a group; groupoid nerves are Kan |
| 1.3 | TauCetiRoadmap.AlgebraicTopology §4.5 | yes | yes | cylinder homotopy extension; homotopy inverses for pairs of closed cofibrations |
| 1.3 | TauCetiRoadmap.AlgebraicTopology §§4.7, 4.9 | yes | yes | CW structure of a realization; realization of a product |
| 1.3 | TauCetiRoadmap.AlgebraicTopology §§8.2, 8.5, 8.8c | yes | yes | Kan/cubical comparison, Whitehead theorem, functorial K(A,n) |
| 1.4 | TauCetiRoadmap.ClassifyingSpaces §§1.1–1.3, 2.3 | yes | yes | pointed maps and uniqueness; local coefficients |
| 2.1 | TauCetiRoadmap.StableHomotopyKTheory §§1.3, 1.10, 1.30, 1.32 | yes | yes | CW structure, transformation homotopies, comparison with the supplied BG |
| 2.1 | TauCetiRoadmap.AlgebraicTopology §§4.7, 8.2 | yes | yes | as for 1.3 |
| 2.2 | TauCetiRoadmap.AlgebraicTopology §§5.5, 8.8c, 8.9, 8.10 | yes | yes | Serre lifting, K(A,n), relative obstruction theory, representability |
| 2.2 | TauCetiRoadmap.StableHomotopyKTheory §§2.3–2.5, 3.18 | yes | yes | fibre sequences; 3.18 states existence of Postnikov sections and bonding maps |
| 2.2 | TauCetiRoadmap.ClassifyingSpaces §2.3 | yes | yes | local coefficients |
| 2.3 | FourManifolds §2.2 | yes | yes | Hopf invariant, η, Whitehead product on π₂, [ι,ι]=2η |
| 2.3 | TauCetiRoadmap.AlgebraicTopology §§4.9, 8.1, 8.2, 8.6, 8.16 | yes | yes | 8.16: the Hopf projection |

- Downstream use: the classifying space of a bicategorical group is a connected 3-type with π₁–π₃ computed (BrauerPicardHomotopyAndExtensionClassification, its uses of §§1.3–1.4), 5 clauses: monoidal bigroupoid → 0.1–0.2; nerve → 0.3, 1.1; Kan and vanishing → 1.2; realization → AlgebraicTopology §§4.7, 8.2; the three groups → 1.3.
- Downstream use: based classes BG→BB are coherent G-labelled data (ENO, Theorem 7.7), 5 clauses: BG → StableHomotopyKTheory §§1.30, 1.32; data and simplicial maps → 2.1; homotopies relative to the vertex → 2.1; obstructions and torsors → 2.2; naturality in monoidal homomorphisms → 1.3.
- Downstream use: W equals the self-braiding (ENO, Proposition 7.6), 4 clauses: η and H → FourManifolds §2.2, `TauCeti.hopfInvariant`; Whitehead product → FourManifolds §2.2; braided groupoid of the double loop space → 2.3; comparison with unit autoequivalences → 2.3, 1.3.
- Source locators checked against the text this round: 17 (Cegarra–Heredia: Lemma 2.6.1, Theorems 3.1.1, 3.1.2(i)–(iii), Definition 4.2.1, Theorems 4.2.2, 4.2.3 with its cylinder, 4.2.4, Definition 5.1.1 and the coskeletality after it, Theorems 5.3.1 and 5.6.1, §5.7 with the minimal complex; Carrasco–Cegarra–Garzón: (16), (17), (20), (21), Proposition 5.5, Theorem 5.7; ENO: §2.2, §7.1, §7.3 with Proposition 7.6, Theorem 7.7), all at the numbers the README gives. The locators of §§0.1, 0.3 and 2.3 unchanged since the second review stand as read there.
- Library at the pin: no monoidal-bicategory structure, geometric nerve or Whitehead product on homotopy groups is declared in Mathlib or Tau Ceti (searched by object); `TauCeti.hopfInvariant`, `TauCeti.homotopyGroupMulAction`, `TauCeti.LocalCoefficientSystem`, `SSet.KanComplex.π` as opened in the second review.
- Cross-roadmap citations resolved on main: 12 rows above, 31 sections, all present. Dependency check: `depcheck: 154 roadmaps, 796 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed, the targeted build and the supplier-gap check included. `Suggested.lean` elaborates with no output and declares nothing, so there is no signature to compare and no one-tactic probe to run; its docstring names the four headlines and the missing carriers, none statable at the pins.
- The pull request changes nothing outside its two roadmap folders. Its title and description agree with this folder at the head: a new roadmap of ten sections, the route of §1.3 through the Grothendieck nerve, the pointed refinement, a Lean file that declares nothing. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read GrCategoriesAndCrossedModules, MatesDoubleCategories, StableHomotopyKTheory, FusionExtensionsAndBrauerPicard, AdjointFunctorsAndLocalizations, and by object InfinityCategoryFoundations (Duskin nerve of a bicategory, a different object from the nerve of a monoidal bicategory) and AlgebraicTopology §8.20 (Postnikov sections of Kan complexes: owner AlgebraicTopology, see C03); nothing else shared.

Source independence: 9 passages compared with 3 sources; the only shared wording is the names of the three homotopy groups in the Summary (about eleven consecutive words with Cegarra–Heredia §5.7, forced by the objects); largest share Cegarra–Heredia, 14 of 24 author-named citations; contents compared with Cegarra–Heredia (representations, Grothendieck nerve, classifying space, geometric nerve): independent, the layers being coherence, nerve and homotopy groups, mapping and Postnikov theory.

Research link: The targets are the homotopy-theoretic inputs of Etingof–Nikshych–Ostrik (2010), Theorem 7.7 and Proposition 7.6, on extensions of fusion categories, and the statement of Cegarra–Heredia (2014), §5.7, that bicategorical groups model connected 3-types; README Summary and both sources as read.

Scope: mainstream mathematics — Cegarra–Heredia, Algebr. Geom. Topol. 14 (2014), 1997–2064 (journal reference on the arXiv listing) and Etingof–Nikshych–Ostrik, Quantum Topol. 1 (2010), 209–273 (publisher's page) state the headline targets; neither author list contains the pull request's author; the lowest rung is one definition layer above Mathlib's bicategories.

## Filed text

Filed text: none found.

## Not verifiable

- The construction of the homotopy attached to a transformation of bicategory homomorphisms (Carrasco–Cegarra–Garzón, *Nerves and classifying spaces for bicategories*, Theorem 7.1) was not read: the README does not cite it, so whether the tracks of C01 are literally constant in that construction is open.
- The journal data of Carrasco–Cegarra–Garzón (Adv. Math. 226 (2011), 419–483) were not checked on the publisher's page; the mathematical locators were checked in arXiv v3.

## Source issues

- **Gap** in Cegarra–Heredia (arXiv:1203.3664v2) at the proof of Theorem 4.2.3, p. 31: the source treats the classifying space of the cylinder tricategory as the product with the unit interval without naming a comparison or proving it an equivalence; it should state and justify that comparison; affects the proof.

## For the human reviewers

- none
