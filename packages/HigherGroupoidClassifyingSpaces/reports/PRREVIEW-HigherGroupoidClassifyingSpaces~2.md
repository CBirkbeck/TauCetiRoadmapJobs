# Review of HigherGroupoidClassifyingSpaces (pull request #6817 at 12fee26)

**Verdict:** needs changes

**Summary.** One finding blocks acceptance: the functoriality of the nerve claimed in §1.1 does not hold for the homomorphisms §0.2 calls normalized, because their push-forward of a unitary representation is not unitary and composition is respected only up to a comparison; §§1.3 and 2.1 and the Brauer–Picard roadmap build on it. Both findings of the previous review are repaired, and the rest of the mathematics checked against the two sources and the suppliers is sound. There are four small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — A homomorphism that §0.2 calls normalized does not send unitary representations to unitary ones, and the nerve is not strictly functorial in such homomorphisms

Section 1.1 (lines 136–137) asks to "Prove all face/degeneracy identities and functoriality for normalized monoidal homomorphisms", and §0.2 (lines 95–96) defines a normalized homomorphism as one "whose unit comparison is an identity". Sections 1.3 (the based map of realizations), 2.1 (naturality) and every transport in BrauerPicardHomotopyAndExtensionClassification rest on this map of simplicial sets, so an implementer needs it to exist.

With the push-forward of Cegarra–Heredia, Lemma 2.6.1(i), a homomorphism H=(H,χ,ι,…) sends a representation F to the one with triangles `H(F_{a,b})∘χ` and unit cells `H(F_i)∘ι`. A unitary representation has `F_{a,1}=r•` and `F_{1,a}=l` (the paragraph after Definition 2.1.1). So `H_*F` has `(H_*F)_{a,1}=H(r•)∘χ_{F_a,I}`, and for it to be unitary this 1-cell must equal `r'•` in the target. Making ι an identity gives `H(I)=I'` and the unit 2-cells, but it only makes `H(r•)∘χ` isomorphic to `r'•` (through the unit modifications of H), not equal to it. Second, even where the map exists, the triangle of `(H'H)_*F` is `(H'H(F_{a,b})∘H'(χ))∘χ'` while that of `H'_*(H_*F)` is `H'(H(F_{a,b})∘χ)∘χ'`; these differ by the composition constraint of H' on a hom-bicategory and an associator. The source accordingly proves only a pseudo-equivalence `H'_*H_* ⇒ (H'H)_*` (Lemma 2.6.1(ii)) and a homotopy `BH'∘BH ≃ B(H'H)` (Theorem 4.2.2(ii)), and obtains its maps of classifying spaces through the Grothendieck nerve, not the geometric one.

The smallest change: in §0.2 define a normalized homomorphism by the equations the nerve needs (`H(I)=I'`, ι an identity, `H(r•_x)∘χ_{x,I}=r'•_{Hx}`, `H(l_x)∘χ_{I,x}=l'_{Hx}`, the unit modifications the canonical coherence cells) and state the replacement lemma for that notion; in §1.1 replace "functoriality" by: a normalized homomorphism induces a simplicial map, identities go to identities, and for composable H, H' a specified simplicial homotopy relative to the vertex joins `N(H')∘N(H)` and `N(H'H)`. The equations at `x=I` are compatible only under the source's convention `r•_I=l_I` (its Section 1.2), which §0.3 should state with the unitary condition. If the stronger replacement cannot be proved, the alternative is the source's route: define the map of realizations through Theorems 4.2.2 and 5.6.1 and say that it is defined up to homotopy.

## C01 — "Monoidal bigroupoid" is used in two senses, and one sentence of §0.2 is true in only one of them

The Summary calls a bicategorical group "a monoidal bigroupoid in which every object is tensor-invertible", as Cegarra–Heredia §5.7 does; the Conventions (lines 35–37) make the two terms synonyms. Section 0.2 (lines 89–90) then says "On a monoidal bigroupoid prove both tensor translations are biequivalences". In the Summary's sense this fails: the discrete monoidal bigroupoid on (ℕ,+) has translation by 1, which misses the object 0. Writing "On a bicategorical group" there, and letting the Conventions define a monoidal bigroupoid without the invertibility of objects, removes the ambiguity.

## C02 — The Summary does not open with the result this roadmap serves

This is a supplier roadmap: its second paragraph says "The Brauer–Picard homotopy roadmap applies these constructions", and the scope section names BrauerPicardHomotopyAndExtensionClassification. The first two sentences would say what that is for, as the files give it: the classification of extensions of a fusion category graded by a finite group by based homotopy classes of maps from BG to the Brauer–Picard classifying 3-type, with its O₃ and O₄ obstructions, stated in BrauerPicardHomotopyAndExtensionClassification, which this roadmap supplies directly.

## C03 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.AT"`. The roadmap builds algebraic topology and higher category theory, and its suppliers AlgebraicTopology and ClassifyingSpaces, with the same topic, carry the key. Add the line `core = true` after the topic.

## C04 — The horns of dimension 5 in §1.2 do not follow from §1.1 alone

Section 1.2 (lines 155–156) says "dimension 4 uses the missing coherence face; higher dimensions use §1.1". For a horn of dimension 5 the missing face is a 4-simplex whose boundary is determined by the five given faces, but §1.1 gives uniqueness in degree 4, not existence: one must show that the five given coherence equations imply the sixth, using that the 2-cells are invertible. From dimension 6 on, §1.1 does suffice. One clause naming this step for dimension 5 would keep the route honest.

## N01 — The published version of Cegarra–Heredia is not named

The reference gives only arXiv:1203.3664v2; the arXiv listing records Algebr. Geom. Topol. 14 (2014), 1997–2064. Adding it, with "numbered as in arXiv v2" as for the other reference, would help a reader.

## Verified sound

Previous findings at this head: R01 (Hopf invariant and Whitehead bracket unowned) repaired: "*Needs:* §§0.2, 1.3–1.4; FourManifolds §2.2; … 8.16", and FourManifolds §2.2 on main defines H, η with H(η)=+1, [α,β] on π₂ and [ι,ι]=2η. R02 (torsor without data) repaired: "Let (X,x₀) be a pointed CW complex … is empty when f*kₙ₊₁≠0", with the negative-control Check. C01 repaired (Definition 2.1.1, §2.3, §§4.6–4.7, Definition 5.1.1, §§5.6–5.7 all found at those numbers). C02 repaired (the file declares nothing and names the four headlines). C03 partly: the replacement by a normalized homomorphism was added, but the notion does not give the map (R01 above). C04–C08 and N01 repaired.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 coherent tensor | one object, one 1-cell, 2-cells A | tensor and composition both multiply A; Eckmann–Hilton forces A abelian; source §4.6 lists (B,⊗,I,a,l,r,π,μ,λ,ρ) | agrees | none |
| 0.2 translations are biequivalences | discrete (ℕ,+); discrete G | ℕ: translation by 1 misses 0. G: bijection | true only with invertible objects | C01 |
| 0.2 normalized homomorphism | H with ι=id, F unitary | (H_*F)_{a,1}=H(r•)∘χ, required r'•; isomorphic, not equal | not unitary | R01 |
| 0.3 unitary representations | [1],[2],[3],[4] | source Def. 2.1.1: F_a:F_j→F_i, F_{a,b}:F_a⊗F_b⇒F_{ab}; (CR3)–(CR5) in §2.3; needs r•_1=l_1 | agrees; convention unstated | R01 |
| 1.1 coskeletality | p=4, p≥5 | source after Def. 5.1.1: p≥4 determined by boundary, p≥5 every boundary fills; README the same | agrees | none |
| 1.1 functoriality | composable H, H' | (H'H(F_ab)∘H'χ)∘χ' against H'(H(F_ab)∘χ)∘χ'; source Lemma 2.6.1(ii): pseudo-equivalence only | not strict | R01 |
| 1.2 Kan, πₙ=0 for n≥4 | Σ²A; horn of dimension 5 | π₃=A≠0, π₄=0; missing 4-face needs sixth equation from five | statement agrees with source §5.7; route incomplete | C04 |
| 1.3 π₁–π₃ | discrete S₃; Σ²A | (S₃,0,0); (0,0,A)=K(A,3) by source §5.5; source list: tensor, horizontal, vertical composition | agrees | none |
| 1.4 categorical group as 2-type | C with identity 2-cells | π₁=objects/≅, π₂=Aut_C(1), π₃=Aut(id_1)=1 | consistent with 1.3 | none |
| 2.1 based maps from BG | G=ℤ/2, B discrete S₃ | based classes: 4 homomorphisms; free classes: 2 conjugacy classes | based statement correct; naturality rests on 1.1 | R01 |
| 2.2 lift classification | π₁=π₂=ℤ/m, k₃ generator; k₃=0 | k≠0: no section, set empty; k=0: torsor under H²(ℤ/m;ℤ/m)=ℤ/m; H³(ℤ/m;ℤ/m)=ℤ/m | agrees; fibre K(πₙ,n) is n-simple, so AlgebraicTopology §8.9 applies | none |
| 2.3 half-square | S²: n=2, −1; ℤ/2 with q(1)=−1 | W(2ι)=2η+[ι,ι]=4η; W(−ι)=η; b(1,1)=q(0)/q(1)²=1, W(1)=−1 | agrees with FourManifolds §2.2 | none |
| Headline: 3-type | as 1.1–1.3 | as above | sound apart from R01 | R01 |
| Headline: Postnikov lifts | as 2.2 | as above | sound | none |
| Headline: W quadratic | (nx)∘η=n(x∘η)+C(n,2)[x,x], [x,x]=2x∘η | n+n(n−1)=n² | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | StableHomotopyKTheory §§1.32–1.33 | yes | yes | bar nerve of a group; groupoid nerves are Kan |
| 1.3 | AlgebraicTopology §§4.7, 8.2, 8.5 | yes | yes | realization CW structure; Kan/cubical comparison onto the opposite group; Whitehead theorem |
| 1.3 | AlgebraicTopology §8.8c | yes | yes | functorial K(A,n) |
| 1.4 | ClassifyingSpaces §§1.1–1.3, 2.3 | yes | yes | pointed maps into aspherical complexes; local systems from representations |
| 2.1 | StableHomotopyKTheory §§1.3, 1.10, 1.30, 1.32 | yes | yes | CW structure, transformation homotopies, comparison with the supplied BG |
| 2.1 | AlgebraicTopology §§4.7, 8.2 | yes | yes | as for 1.3 |
| 2.2 | AlgebraicTopology §§5.5, 8.8c, 8.9, 8.10 | yes | yes | 8.9: lifting version for Serre fibrations with n-simple fibres, arbitrary monodromy, relative pairs |
| 2.2 | StableHomotopyKTheory §§2.3–2.5, 3.18 | yes | yes | 3.18: Postnikov sections of a connected CW complex and bonding maps |
| 2.2 | ClassifyingSpaces §2.3 | yes | yes | local coefficients |
| 2.3 | FourManifolds §2.2 | yes | yes | H by cup square, η with H(η)=+1, [α,β] on π₂(X), [ι,ι]=2η |
| 2.3 | AlgebraicTopology §§4.9, 8.1, 8.2, 8.6, 8.16 | yes | yes | 8.16: the Hopf projection as a Serre fibration |

- Downstream use: the classifying space of a bicategorical group is a connected 3-type with π₁–π₃ computed (Brauer–Picard roadmap, its Layer 1), 5 clauses: monoidal bigroupoid → 0.1–0.2; nerve → 0.3, 1.1; Kan and vanishing → 1.2; realization → AlgebraicTopology §§4.7, 8.2; the three groups → 1.3.
- Downstream use: based classes |BG|→BB are coherent G-indexed data (ENO, Theorem 7.7), 5 clauses: BG → StableHomotopyKTheory §§1.30, 1.32; data and simplicial maps → 2.1; homotopies relative to the vertex → 2.1; obstructions and torsors → 2.2; naturality in homomorphisms of B → 1.1, whose map is not defined as stated (R01).
- Downstream use: W equals the self-braiding (ENO, Proposition 7.6), 4 clauses: η and H → FourManifolds §2.2, `TauCeti.hopfInvariant`; Whitehead bracket → FourManifolds §2.2; braided groupoid of Ω²BB → 2.3; comparison with unit autoequivalences → 2.3, 1.3.
- Source locators checked against the text: 16 (Cegarra–Heredia: Def. 2.1.1, (CR1)–(CR2), (CR3)–(CR5) in §2.3, Lemma 2.6.1, Theorems 4.2.2–4.2.4, §4.6, §4.7, Def. 5.1.1 and the coskeletality after it, Theorems 5.3.1 and 5.6.1, §5.5, §5.6, §5.7 with the minimal complex; ENO: §2.2, §7.1, §7.3 with Proposition 7.6, Theorem 7.7 and Steps 1–5); all at the numbers the README gives.
- Library declarations opened at the pin: `TauCeti.hopfInvariant` (TauCeti/AlgebraicTopology/HopfInvariant/Basic.lean), `TauCeti.homotopyGroupMulAction` (TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.lean), `TauCeti.LocalCoefficientSystem` (TauCeti/AlgebraicTopology/LocalCoefficient.lean), `SSet.KanComplex.π` (TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopyGroup.lean), `CategoryTheory.Pseudofunctor` (Mathlib/CategoryTheory/Bicategory/Functor/Pseudofunctor.lean); no monoidal bicategory, tricategory or nerve of one, and no Whitehead product, in either library.
- Cross-roadmap citations resolved on main: 11 rows above, 30 sections, all present.
- Dependency check: `depcheck: 103 roadmaps, 447 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output; it declares nothing, so there is no signature to compare and no one-tactic probe to run. The four headlines are named in its docstring with the missing carriers, and none is statable at the pins.
- The pull request changes nothing outside its two roadmap folders; its title and description agree with this folder at the head (a new roadmap, ten sections, suppliers reused, a file that declares nothing).
- Filed text: none found.

Overlap check: read GrCategoriesAndCrossedModules, InfinityCategoryFoundations, MatesDoubleCategories, StableHomotopyKTheory, FusionExtensionsAndBrauerPicard, FourManifolds (main and its open revision), Foams; Hopf invariant and Whitehead product on π₂: FourManifolds §2.2, cited; Postnikov sections: StableHomotopyKTheory §3.18, cited; semistrict monoidal 2-categories: Foams Layer 3, distinguished in the scope; the Duskin nerve of a bicategory in InfinityCategoryFoundations §4.3 is the nerve one dimension lower, a different object; nothing has two owners.

Source independence: 8 passages compared with 2 sources, none shared beyond the dozen-word descriptions of π₂ and π₃ that the mathematics forces; largest share Cegarra–Heredia, about 14 of 23 locators; contents compared with Cegarra–Heredia (Sections 2–5): independent, the roadmap omits its Grothendieck and Segal nerves and adds actions, mapping classes, Postnikov stages and the half-square, in the order its dependencies force.

Research link: The targets are the homotopy-theoretic inputs of Etingof–Nikshych–Ostrik (2010), Theorem 7.7 and Proposition 7.6, on extensions of fusion categories, and the statement of Cegarra–Heredia (2014), §5.7, that bicategorical groups model connected 3-types; README Summary and both sources as read.

Scope: mainstream mathematics — Cegarra–Heredia, Algebr. Geom. Topol. 14 (2014), 1997–2064 (journal reference on the arXiv listing) and Etingof–Nikshych–Ostrik, Quantum Topol. 1 (2010), 209–273 (publisher's page) state the headline targets; neither author list contains the pull request's author; the lowest rung is one definition layer above Mathlib's bicategories.

## Filed text

Filed text: none found.

## Not verifiable

- none: both cited sources were read in the arXiv versions the README names.

## Source issues

- none

## For the human reviewers

- none
