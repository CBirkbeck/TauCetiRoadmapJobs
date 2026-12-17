# Review of HigherGroupoidClassifyingSpaces (pull request #6817 at 4230863)

**Verdict:** needs changes

**Summary.** Two findings block acceptance. Section 2.3 uses the Hopf invariant and the Whitehead bracket on π₂ without a provider, although FourManifolds §2.2 on main already defines both with the same normalisation; and the torsor statement of §2.2 names no source complex and fails when no lift exists. The mathematics checked against the two sources is otherwise sound (edge orientation, coskeletality, the Kan criterion, π₁–π₃, the half-square). There are eight small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — Section 2.3 uses the Hopf invariant and the Whitehead bracket on π₂, which none of its cited sections provides and which FourManifolds §2.2 already owns

An implementer of 2.3 has to "fix an oriented Hopf map η:S³→S² of Hopf invariant +1" and "normalize the Whitehead bracket by the oriented attaching map of the top cell of S²×S²", and the `*Needs:*` line (line 224) sends them to AlgebraicTopology §§4.9, 8.1, 8.2, 8.6. Those four sections are the realization of a product, relative homotopy groups, the Kan/cubical comparison and the sphere normalisation; none of them defines a Hopf invariant, a Hopf map or a Whitehead product (the only mentions of the Hopf map in that README are in 5.5, 8.10 and 8.16). So both objects are named in prose with no owner, and at the same time they are owned on main: FourManifolds §2.2 defines H(f) by the cup square in the mapping cone, takes η to be the class of AlgebraicTopology 8.16's Hopf projection with the sign H(η)=+1, defines [α,β] for α,β∈π₂(X) by the top-cell attaching map of the product-oriented S²×S², and proves `[ι,ι]=2η`, which is exactly the Check "[1,1]=2" at line 229. The pinned Tau Ceti also has the invariant itself, `TauCeti.hopfInvariant` in `TauCeti/AlgebraicTopology/HopfInvariant/Basic.lean`.

The smallest change: add FourManifolds §2.2 (and AlgebraicTopology §8.16 for the Hopf projection) to the `*Needs:*` line of 2.3 and to the supplier contracts, name `TauCeti.hopfInvariant`, and reword 2.3 so that it takes η, H(η)=+1 and the bracket from there. What stays as this roadmap's own target is what FourManifolds does not state: W as precomposition with η on an arbitrary pointed space, W(nx)=n²W(x), W(x+y)−W(x)−W(y)=[x,y], and the identification with the self-braiding.

## R02 (P2) — The torsor statement of 2.2 names no source complex and is false when the lifting obstruction does not vanish

Section 2.2 (lines 199–201) says: "For a fixed lower lift, identify relative lift classes as torsors over the corresponding relative H² and H³". It does not say from which space the maps go, which coefficient system the cohomology has, or that a lift is assumed to exist. Read as written it fails: take π₁=π₂=ℤ/n with trivial action and first k-invariant a generator of H³(ℤ/n;ℤ/n)=ℤ/n. The identity of Bπ₁=P₁ is a "fixed lower lift", it has no lift to P₂, and the empty set is not a torsor over H²(Bℤ/n;ℤ/n)=ℤ/n. With k=0 the same computation gives the intended answer: the lifts form a torsor over ℤ/n. The roadmap that consumes this section (the O₃ and O₄ torsor comparisons of BrauerPicardHomotopyAndExtensionClassification) needs exactly the clause that is missing.

The smallest change is to state the two cases with their data: for a pointed CW complex (X,x₀) and a based map f:X→Pₙ₋₁BB (n=2,3), the set of lifts of f to the next stage, up to homotopy over f and relative to x₀, is empty when the pullback of the k-invariant along f is nonzero, and otherwise is a torsor over Hⁿ(X,x₀;f^*πₙ), the coefficients being the local system of 1.4 pulled back along f. The instance above would serve as a negative-control Check.

## C01 — Every Cegarra–Heredia section number is one too small for arXiv:1203.3664v2

In v2 the introduction is Section 1, so the README's locators point at the wrong places. Section 0.3 cites "Section 1.1 CR1/CR2", which in v2 is the paragraph on the organisation of the paper; the representations with (CR1) and (CR2) are Definition 2.1.1 in Section 2.1, and (CR3)–(CR5) are in Section 2.3. Section 0.1 cites "Sections 1 and 3.6" for the monoidal suspension; it is Section 4.6 (with 4.7 for braided monoidal categories). Section 1.2 cites "Section 4, bicategorical groups and homotopy 3-types"; that is Section 5.7, and the geometric nerve is Definition 5.1.1 with its coskeletality stated right after it. The reference entry ("Sections 1, 3.6–3.7 and 4") would read "Sections 2, 4.6–4.7 and 5".

## C02 — `Suggested.lean` states no theorem, and its two definitions serve no headline

The file holds a structure `MonoidalGroupData` and a definition `triangleMap`, and nothing uses either. `triangleMap` is the projection `(d.product g h).hom` (it closes by `rfl`). `MonoidalGroupData G C` is the data of a monoidal functor from Mathlib's `Discrete G` (monoidal by `Discrete.monoidal`, `Mathlib/CategoryTheory/Monoidal/Discrete.lean`) to `C`: its `unit` and `product` are `Functor.Monoidal.εIso` and `μIso`, and its three equations are that class's associativity and unitality with the `eqToHom`s written out. Neither name appears in the README.

The headline theorems (the nerve of a bicategorical group is a Kan complex with π₁–π₃ as in 1.3 and no higher groups; the classification of based maps of 2.1; W is quadratic and equals the self-braiding) are not statable at the pins, since neither Mathlib nor Tau Ceti has a monoidal bicategory or a nerve of one. The smallest repair is to say that in the module docstring, naming each headline and the missing carrier, and either remove the two definitions or keep them marked as a sanity check stated against `Discrete G` with `Functor.Monoidal`.

## C03 — Section 1.3 transports along arbitrary monoidal biequivalences, but 1.1 gives a map of nerves only for normalized homomorphisms

Line 141 says monoidal biequivalences "induce based homotopy equivalences", while 1.1 proves functoriality of N "for normalized monoidal homomorphisms" only, and 0.2 normalizes the unit data of a bigroupoid, not of a homomorphism. A homomorphism that is not strictly unitary does not send unitary representations to unitary representations, so the map BB→BB′ is not defined by what precedes. Say how it is obtained: for instance, that every monoidal homomorphism between bicategorical groups is replaced by a normalized one up to a specified monoidal transformation (as a target of 0.2), and that a transformation gives a based homotopy.

## C04 — The worked examples point to constructions that no layer contains

The paragraph says the "ordinary categorical-group cases are constructed in the layers" and asks to prove the braided specialisation "using the same nerve". Section 0.2 produces only the discrete-group case and the one-object, one-1-cell case; 1.4 goes the other way (truncation to a categorical group). The bicategorical group with identity 2-cells of a categorical group, and the one-object bicategorical group that is the suspension of a braided categorical group (Cegarra–Heredia, Sections 4.7 and 5.5), are not targets anywhere. Add them to 0.2, or reword the paragraph so that it does not claim they are there.

## C05 — The scope names GrCategoriesAndCrossedModules as consumed, but no section cites it

"It consumes … the categorical-group invariants and crossed-module classification of GrCategoriesAndCrossedModules" (lines 245–247), yet that roadmap is in no `*Needs:*` line and has no entry in the supplier contracts. Either cite what is used (the natural place is 1.4 and 2.2: the categorical-group truncation is an object of that roadmap's Layer 0, and its class in H³(π₁;π₂) from §1.3 there is the first k-invariant), or say that the roadmap is a neighbour and nothing is consumed.

## C06 — Section 2.2 does not relate its truncations to the Postnikov sections of StableHomotopyKTheory §3.18

StableHomotopyKTheory §3.18 already has, for a connected CW complex X, a CW Xₙ with X→Xₙ an isomorphism on πᵢ for i≤n and πᵢXₙ=0 above, with compatible bonding maps. Section 2.2 builds P₁BB and P₂BB from simplicial truncations and cites only §§2.3–2.5 of that roadmap, with a sentence setting aside its abelian tower. One clause would settle ownership: that the maps BB→P₂BB→P₁BB are Postnikov sections in the sense of §3.18, this roadmap adding the explicit model and the k-invariants with local coefficients.

## C07 — The scope does not say how the monoidal bicategories of 0.1 differ from the semistrict monoidal 2-categories of Foams

Foams Layer 3 on main owns semistrict monoidal 2-categories (Gray monoids on a `Bicategory.Strict`). Section 0.1 builds the weak notion on an arbitrary bicategory, which is a different object, but the scope section is silent about it. A sentence there, saying that Foams owns the semistrict carrier and this roadmap the weak one, would keep a reader from taking them for two plans of one object.

## C08 — Sections 1.3, 2.1 and 2.2 state their main results without a locator

The computation of π₁–π₃ in 1.3 is the list in Cegarra–Heredia, Section 5.7 (and ENO, Section 7.1, for the general pattern). The correspondence of 2.1 between simplicial maps from the bar nerve and coherent data is the content of ENO, Theorem 7.7 and the first steps of its proof (Section 7.4). Section 2.2 (k-invariants with local coefficients, and lifts as torsors) cites no source at all and its `*Needs:*` line does not replace one: the twisted obstruction theory of AlgebraicTopology §8.9 gives the obstruction and difference cochains, but the classification of the stages by classes in H³(Bπ₁;π₂) and H⁴(P₂;π₃) is a statement of its own and wants a reference or a stated derivation from §8.9.

## N01 — Library names without namespace or code font

`homotopyGroupMulAction`, `LocalCoefficientSystem ℤ` and `SSet.KanComplex.π` are written as plain words; the first two are `TauCeti.homotopyGroupMulAction` and `TauCeti.LocalCoefficientSystem`.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 coherent tensor | one object, one 1-cell, 2-cells A | tensor and composition both multiply A; Eckmann–Hilton forces A abelian, as 0.2 assumes | consistent | none |
| 0.2 invertibility | discrete G; non-invertible object (ℕ) | G: every object invertible. ℕ: horn (1, ?, 0) in the nerve has no filler | hypothesis needed and present | none |
| 0.3 unitary representations | [1],[2],[3],[4]; discrete G | source Def. 2.1.1: F_a:F_j→F_i, F_{a,b}:F_a⊗F_b⇒F_{ab}; G gives Gⁿ in degree n | agrees; locator wrong | C01 |
| 1.1 nerve, coskeletality | p=4, p≥5 | source: p≥4 determined by boundary, p≥5 every boundary fills; README the same | agrees | C01 |
| 1.2 Kan, πₙ=0 for n≥4 | Σ²A; n=4 | π₃=A≠0; a 4-sphere has degenerate boundary, at most one filler, so trivial | agrees with source §5.7 | C01 |
| 1.3 π₁–π₃ | S₃ discrete; Σ²A | (S₃,0,0); (0,0,A); source list: Ob/∼ tensor, Aut(1)/≅ composition, Aut(1₁) vertical | agrees; hg versus gh fixed by AlgebraicTopology 8.2 | C03, C08 |
| 1.4 actions, truncations | ℤ/2 on ℤ/3 by inversion, k=0 | action on π₂ is inversion; a trivial-action model gives a different system | distinguishes | none |
| 2.1 maps from a bar | G=ℤ/2, B discrete S₃ | based classes: Hom(ℤ/2,S₃) has 4 elements; free classes 2 | based statement correct | C08 |
| 2.2 Postnikov, torsors | π₁=π₂=ℤ/n, k a generator; k=0 | k≠0: lift set empty; k=0: torsor over H²(ℤ/n;ℤ/n)=ℤ/n | false without hypothesis | R02 |
| 2.3 half-square | S²: x=1, n=2, −1 | W(2)=4=1+1+[1,1], [1,1]=2; W(−1)=1; FourManifolds §2.2: [ι,ι]=2η | consistent; owner uncited | R01 |
| Worked example, braided | ℤ/2 with q(1)=−1 | b(1,1)=q(2)/q(1)²=1 trivial, q nontrivial | true; construction not in layers | C04 |
| `triangleMap` | `rfl` | closes | projection | C02 |
| `MonoidalGroupData` | `Discrete G ⥤ C` with `Functor.Monoidal` | `εIso`, `μIso` fill `unit`, `product`; equations are that class's axioms | Mathlib object | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | StableHomotopyKTheory §§1.32–1.33 | yes | yes | bar nerve of a group; groupoid nerves are Kan |
| 1.3 | AlgebraicTopology §4.7 | yes | yes | CW structure on a realization |
| 1.3 | AlgebraicTopology §8.2 | yes | yes | realization-unit theorem; comparison onto the opposite group |
| 1.3 | AlgebraicTopology §8.5 | yes | yes | Whitehead theorem for CW type |
| 1.3 | AlgebraicTopology §8.8c | yes | yes | functorial K(A,n) |
| 1.4 | ClassifyingSpaces §§1.1–1.3 | yes | yes | pointed maps into aspherical spaces, pointed uniqueness |
| 1.4 | ClassifyingSpaces §2.3 | yes | yes | local systems from representations and their transport |
| 2.1 | StableHomotopyKTheory §§1.3, 1.10, 1.30, 1.32 | yes | yes | CW structure, transformation homotopies, comparison with the supplied BG |
| 2.1 | AlgebraicTopology §§4.7, 8.2 | yes | yes | as for 1.3 |
| 2.2 | AlgebraicTopology §5.5 | yes | yes | relative-CW homotopy lifting for Serre fibrations |
| 2.2 | AlgebraicTopology §§8.8c, 8.9, 8.10 | yes | yes | 8.9 covers n-simple fibres with arbitrary base monodromy |
| 2.2 | StableHomotopyKTheory §§2.3–2.5 | yes | yes | fibre, connecting map, long exact sequence |
| 2.2 | ClassifyingSpaces §2.3 | yes | yes | local coefficients on a K(G,1) |
| 2.3 | AlgebraicTopology §§4.9, 8.1, 8.2, 8.6 | yes | partly | product, relative groups and sphere orientation: yes; Hopf invariant and Whitehead bracket: no (R01) |

- Downstream use: the Brauer–Picard classifying space is a connected 3-type with π₁–π₃ computed, 5 clauses: monoidal bigroupoid → 0.1–0.2; nerve → 0.3, 1.1; Kan and vanishing → 1.2; realization and comparison → AlgebraicTopology §§4.7, 8.2; the three groups → 1.3.
- Downstream use: based classes |BG|→BB are coherent G-indexed data (ENO, Theorem 7.7), 4 clauses: BG → StableHomotopyKTheory §§1.30, 1.32; simplicial maps and data → 2.1; homotopies relative to the vertex → 2.1; lifting obstructions and torsors → 2.2, with its hypothesis missing (R02).
- Downstream use: the half-square W equals the self-braiding (ENO, Proposition 7.6), 4 clauses: Hopf map of invariant +1 → no provider cited (R01); Whitehead bracket → no provider cited (R01); braided fundamental groupoid of Ω²BB → 2.3; comparison with unit autoequivalences → 2.3, 1.3.
- Source locators checked against the text: 9 (Cegarra–Heredia: Def. 2.1.1, (CR1)–(CR5), 4.6, 5.1, coskeletality, 5.6, 5.7; ENO: 2.2, 7.1, 7.3 with Proposition 7.6, Theorem 7.7); 4 README locators into Cegarra–Heredia are off by one section.
- Library declarations opened at the pin: `Discrete.monoidal` (Mathlib/CategoryTheory/Monoidal/Discrete.lean), `TauCeti.homotopyGroupMulAction` (TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.lean), `TauCeti.LocalCoefficientSystem` (TauCeti/AlgebraicTopology/LocalCoefficient.lean), `SSet.KanComplex.π` (TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopyGroup.lean), `TauCeti.hopfInvariant` (TauCeti/AlgebraicTopology/HopfInvariant/Basic.lean), `hopfMap` (TauCeti/Geometry/Manifold/Instances/Sphere/Hopf.lean); no monoidal bicategory or tricategory in either library.
- Cross-roadmap citations resolved on main: 14 rows above, all sections present; FourManifolds §2.2, Foams Layer 3 and StableHomotopyKTheory §3.18 read for ownership; GrCategoriesAndCrossedModules read at its open head.
- Dependency check: `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no error and no warning; `#check @MonoidalGroupData` and `#check @triangleMap` keep all binders (G, C, the group, category and monoidal instances); nothing changed.
- The pull request changes nothing outside its two roadmap folders. Its description agrees with this folder at the head (a new roadmap, ten sections, suppliers reused).

Overlap check: read GrCategoriesAndCrossedModules, AdjointFunctorsAndLocalizations (title only), MatesDoubleCategories, StableHomotopyKTheory, FusionExtensionsAndBrauerPicard; Hopf invariant and Whitehead product on π₂: FourManifolds §2.2 (R01); Postnikov sections: StableHomotopyKTheory §3.18 (C06); semistrict monoidal 2-categories: Foams Layer 3, weak ones here (C07); categorical-group invariants: GrCategoriesAndCrossedModules (C05); algebraic Brauer–Picard 2-groups: FusionExtensionsAndBrauerPicard, which leaves classifying spaces out of its scope.

Source independence: 8 passages compared with 2 sources, none shared; largest share Cegarra–Heredia and ENO, 4 each of 8 locators in the layers; contents compared with Cegarra–Heredia (representations, Grothendieck nerve, classifying space, Street nerve): independent, the README omits its Sections 3–4 and adds actions, mapping classes, Postnikov stages and the half-square.

Research link: The targets are the homotopy-theoretic inputs of Etingof–Nikshych–Ostrik (arXiv 2009), Theorem 7.7 and Proposition 7.6, and the statement of Cegarra–Heredia (arXiv 2012), Section 5.7, that bicategorical groups model connected 3-types; README Summary and both sources as read.

## Not verifiable

- none: both cited sources were read in the arXiv versions the README names.

## Source issues

- none

## For the human reviewers

- none
