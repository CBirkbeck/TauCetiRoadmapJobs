# Review of BrauerPicardHomotopyAndExtensionClassification (pull request #6817 at 4230863)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings (all P2), none about the truth of a stated theorem. Five sections construct again objects that FusionExtensionsAndBrauerPicard already owns on main (the Brauer–Picard and Picard categorical 2-groups, the unit-endomorphism identifications, the assembly of an extension, the crossed braiding); `Suggested.lean` states none of the roadmap's results and what it does state is already proved in the pinned Tau Ceti; and three supplier citations point at sections that do not state what is used. There are three small corrections (source locators) and one format note; the sampled statements agree with ENO and with the degenerate cases computed. One fact is left for the human reviewers.

## R01 (P2) — Five sections construct again what FusionExtensionsAndBrauerPicard owns on main, so the same objects have two owners

An implementer cannot tell which roadmap builds the Brauer–Picard categorical 2-group, and the two texts can drift apart. On main, `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/README.md` says in its scope "This roadmap owns invertible bimodule/Picard categorical 2-groups" (line 288) and states:

- §0.2 (lines 74–83): build the categorical 2-group of invertible bimodules, equivalences and natural isomorphisms; identify autoequivalences of the regular bimodule with invertible central objects and automorphisms of the identity equivalence with kˣ, naturally under conjugation. Here §0.1 "constructs BrPic₂(C)" again (line 82; its *Needs* cites only §0.1 of that roadmap), and §0.2 states the same two identifications and their compatibility with conjugation again.
- §0.3 (lines 89–92): the Picard categorical 2-group of a braided B and its coherent comparison to BrPic(B). Here §0.3 opens "Construct the monoidal bigroupoid Pic₂(B) … and its coherent comparison to BrPic₂(B)".
- §2.1 (lines 149–152), §3.1 (lines 188–190) and §3.2 (lines 200–205): the direct-sum category with its homogeneous products, unit constraints, rigidity, the fusion G-extension with its neutral identification, the inverse extraction of (c, M, α), marked extensions and the action of neutral autoequivalences when markings are forgotten. Here §2.2 assembles E = ⊕ M_g, proves semisimplicity, rigidity and duals and extracts the data back, and §2.5 constructs the change-of-marking action.
- §4.1 (lines 236–237): "Construct the crossed braiding and coherent action from the lift and prove the inverse extraction". Here §3.3 builds the G-action, the crossed braiding and both hexagons, and recovers the module products.

The smallest repair keeps every section and its title and changes what each asks for: take the object from the section above by name, and state only what this roadmap adds. For §0.1: that the 2-group of FusionExtensionsAndBrauerPicard §0.2 satisfies the monoidal-bigroupoid axioms of HigherGroupoidClassifyingSpaces §0.1 (and add §0.2 of that roadmap to the *Needs*). For §0.2: the identification of the interchange braiding with the braiding of Z(C). For §0.3: the bigroupoid structure on the existing Picard 2-group, Out₂, Eq₁, EqBr₁ and the maps between them. For §2.2: the bijection with based homotopy classes, with assembly and extraction cited. For §2.5: the identification of the existing change-of-marking action with the π₁-action on based maps. For §3.3: the comparison of the existing classification with based classes of maps to BPic₂(B). If a statement of that roadmap is too weak for the use made of it here (for instance its 2-group lacks the pentagonator), say so in the item and state the missing part there.

## R02 (P2) — `Suggested.lean` states none of the roadmap's results, and what it states the pinned Tau Ceti already proves

The file is the acceptance test, but an implementer who proved every statement in it would have proved nothing about a classifying space, a homotopy group or an extension. Its seven declarations are algebra on scalar cochains of an arbitrary group, and the pin has them:

- `ScalarAssociator` is a normalized multiplicative 3-cocycle with trivial action: `TauCeti.groupCohomology.IsMulCocycle₃` (in `TauCeti/RepresentationTheory/Homological/GroupCohomology/DegreeThree.lean`) and `TauCeti.GradedObject.TwistingCocycle` (in `TauCeti/CategoryTheory/GradedObject/Twisted/Basic.lean`), whose `cocycle` field is the same five-term equation.
- `scalarCoboundary_pentagon` is `TauCeti.groupCohomology.IsMulCoboundary₃.isMulCocycle₃` for the trivial action. I derived it from that theorem in a separate probe file (define the trivial action, exhibit the coboundary, apply the theorem); it elaborates.
- `changeAssociator` is `IsMulCocycle₃.mul` applied to that coboundary; the gauge statement it stands for is `TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`. As written it is also a `def` whose four proof fields are `sorry` (lines 49–52).
- `hyperbolicSelfBraiding_polarization` closes with one `simp [hyperbolicSelfBraiding, div_eq_iff_eq_mul, mul_comm, mul_left_comm]` (checked by elaboration); it mirrors the ℤ/2 check of §3.4.

The headline theorems (π₁, π₂, π₃ of BBrPic₂(C); W = self-braiding; the bijection of marked extensions with based classes; the identification of c*κ₃ with O₃) are not statable at the pins: the pinned Mathlib and Tau Ceti have no monoidal bicategory, no invertible bimodule categories and no Whitehead product (searched by object). The module docstring names none of them. The repair: remove the five cochain declarations and cite the Tau Ceti ones in `## Exact supplier contracts`; keep the hyperbolic polarization in the README as the Check it already is; and let the docstring say which headlines are not statable and which carrier each lacks, as `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/Suggested.lean` does on main. A file that states nothing for that reason is correct.

## R03 (P2) — Three supplier citations point at sections that do not state what the target uses

A target written as if supplied leaves its implementer with a prerequisite nobody owns.

- §1.3 (*Needs*, line 165) and the contracts (line 402) cite BraidedFusionAndModularData §§0.1–0.2 for "braiding and scalar endomorphism comparisons". On main §0.1 of that roadmap is the centralizer of a fusion subcategory and §0.2 the functor `C ⊠ C^revBraided → Z(C)`; neither mentions the self-braiding of an invertible object or the identification End(Z⊗Z) = k, and the README has no occurrence of "self-braiding". The statement used (q(a) = c(a,a), q(−a) = q(a), q(a+b)/(q(a)q(b)) = c(a,b)c(b,a) on a pointed braided category) is ConcreteFusionCategories §2.1 (lines 146–149 on main). Cite that section; W(−x) = W(x) and the polarization in §1.3 then follow from it and need not be proved again.
- §§1.2, 2.3, 2.4, 3.1 and 3.4 cite CohomologyOfGroups §1.1 for cochains, local systems and Hⁿ(G, −). That section (line 146 on main) is the conjugation map c_g : Hⁿ(H, M) → Hⁿ(gHg⁻¹, M) between subgroups, which none of these five targets uses. Cohomology with a G-module is Mathlib's `groupCohomology`, and the normalized cochains are §6.1, already cited. Drop §1.1 or say what is taken from it.
- §3.3 uses braided G-crossed categories and their crossed hexagons, and cites TensorGroupActionsAndEquivariantization §§0.1–0.2 (actions, and actions on algebra objects). The definition is §3.1 of that roadmap ("Layer 3: braided G-crossed structures", line 396 on main). Add §3.1 to the *Needs* line and to the contracts.

## C01 — The Cegarra–Heredia locators are one section too low

In arXiv:1203.3664v2 the introduction is Section 1 and §1.1 is "The organization of the paper". The References entry (line 413) gives "Sections 1 and 4" for the geometric nerve and the bicategorical-group 3-types; the nerve is §5.1, its comparison with the classifying space Theorem 5.3.1 and Theorem 5.6.1, and bicategorical groups with their π₁, π₂, π₃ are §5.7. The docstring of `ScalarAssociator` gives "Cegarra–Heredia Section 1.1" for the pentagon; the normalized 3-cocycle equation is Example 2.2, and the coherence conditions (CR1), (CR2) are in §2.1. A reader who opens the cited sections finds none of this.

## C02 — Two ENO locators cannot be found in the paper

"formula defGact" (§3.3, line 320) is a label of the TeX source; in the paper it is equation (39), in the proof of Theorem 7.12. "Sections 7.1–7.9" (References, line 411) should read 7.1–7.8: Section 7 of arXiv v2 ends with 7.8.

## C03 — Seven targets carry no locator although ENO has one

§§0.1, 0.2, 0.3, 1.2, 2.1, 2.3 and 2.5 give no source. Where ENO states the content: §0.1, Definition 4.1 and §4.1; §0.2, the proof of Proposition 7.1; §0.3, §§4.3–4.6, Remark 4.14 and §5.5 (the map from Eq to Out); §2.1, Steps 1–5 of the proof of Theorem 7.7; §2.3, §7.5 with Theorems 8.4 and 8.5. §1.2 and §2.5 go beyond ENO (Postnikov stages; marked against free classes); a sentence saying that the statement is this roadmap's, derived from the cited supplier sections, would serve.

## N01 — ENO is cited by its arXiv version only

The paper appeared as Quantum Topol. 1 (2010), 209–273, as FusionExtensionsAndBrauerPicard's References give it; adding that, with "numbered as in arXiv v2", would help.

## Questions for the author

- In §2.4, is the H³(G, kˣ)-torsor meant only for the gauge relation with the product system fixed (as in FusionExtensionsAndBrauerPicard §3.2), or also for the fibre of §2.2's bijection over a fixed class of (c, M)? For based maps the fibration K(kˣ,3) → BBrPic₂(C) → P₂ gives an exact sequence π₁(Map_*(BG, P₂), f) → H³(G, kˣ) → [BG, BBrPic₂(C)]_* → [BG, P₂]_*, and the first group receives H¹(G, π₂); so in the second reading the fibre is a quotient of the torsor. I did not find an example where the map H¹(G, π₂) → H³(G, kˣ) is nonzero, so this is a question, not a remark. The Summary's "precisely the existing algebraic … torsors" would read more safely with the fixed data named.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 BrPic₂(C) | objects, 1-cells, 2-cells against ENO §4.1 | ENO Def 4.1: invertible bimodules, equivalences, isomorphisms; same three levels | agrees; duplicated on main | R01 |
| 0.2 unit endomorphisms | C = Vec | Inv(Z(Vec)) = 1, Aut(id) = kˣ; ENO Prop 7.1 proof gives Z(C) and kˣ | agrees | R01, C03 |
| 0.3 Pic₂, Out₂, Eq₁ | quasi-trivial definition | ENO §4.3: equivalent to C as left module; README: left module regular | agrees | R01, C03 |
| 1.1 π₁, π₂, π₃ of BBrPic₂ | C = Vec; C = Vec_{ℤ/2} | Vec: 1, 1, kˣ. Vec_{ℤ/2}: O(A⊕A*, q) of order 2, group of order 4, kˣ; ENO Prop 7.1 (i)–(iv) | agrees | none |
| 1.2 Postnikov classes | π₁-action on π₃; C = Vec | scalars fixed by k-linear conjugation, action trivial; Vec: P₂ = P₁ = point, κ₃ = 0 | consistent | C03, R03 |
| 1.3 W = self-braiding | W(−x), W(nx), ℤ/2 hyperbolic | 0 = W(x−x) gives [x,x] = 2W(x); W(nx) = nW + n(n−1)W = n²W; q = 1,1,1,−1 and b = χ(b)ψ(a) | agrees with ENO Prop 7.6 | R03 |
| 1.4 other homotopy groups | ENO Props 7.2–7.5 | Out: Out(C), Inv(Z(C)), kˣ; Pic: Pic(B), Inv(B), kˣ; Eq, EqBr: π₂ = Aut⊗(Id), π₃ = 0 | agrees; both source slips real | none |
| 2.1 skeletal data | degrees 1–5 against ENO Thm 7.7 Steps 1–5 | 1: M_g; 2: m_{g,h}; 3: α; 4: pentagon; ≥5 unique | agrees | C03 |
| 2.2 marked bijection | G = 1; C = Vec, G = ℤ/2 | G = 1: one class both sides. Vec, ℤ/2: H³(ℤ/2, kˣ) = μ₂, two classes; [Bℤ/2, K(kˣ,3)]_* has two | agrees | R01 |
| 2.3 O₃ and H² torsor | change by 2-cochain χ; C = Vec | defect ψ ↦ ψ + dχ (ENO §7.5); Vec: π₂ = 1, O₃ = 0, torsor trivial | agrees | C03, R03 |
| 2.4 O₄, H³, quadratic change | Prop 8.15 polarization | O₄(L₁L₂M)O₄(M)/(O₄(L₁M)O₄(L₂M)) = [L₁,L₂]; α ↦ α·θ changes η by dθ | agrees | question |
| 2.5 marking against free homotopy | G = 1; conjugate c | G = 1: singleton under both quotients; based classes map to Hom(G, π₁), free classes to conjugacy classes | Checks true | C03 |
| 3.1 actions | ENO Prop 7.8, Cor 7.9 | 2-skeleton: (F_g, η); 3-skeleton: cocycle condition; O₃ ∈ H³(G, Aut⊗(Id)), H² torsor; any group G | agrees | R03 |
| 3.2 quasi-trivial | ENO §7.7, Remark 7.11 | invertible object in each component ⇔ quasi-trivial; lift to BEq ⇔ Vec_G ⋉ C | agrees | none |
| 3.3 crossed extensions | ENO Thm 7.12, (38), (39) | g(E_h) = E_{ghg⁻¹}; X⊗Y ≅ g(Y)⊗X for X ∈ E_g | agrees | R01, R03, C02 |
| 3.4 controls | Vec; Vec_{ℤ/2} | Vec: BrPic = 1, K(kˣ,3), H³(G,kˣ). ℤ/2: q(0,0) = q(1,0) = q(0,χ) = 1, q(1,χ) = χ(1) = −1 | agrees | none |
| `scalarCoboundary_pentagon` | expand both sides | each side = β(l,m)β(h,lm)β(g,hlm) / (β(ghl,m)β(gh,l)β(g,h)) | true; in the pin | R02 |
| `changeAssociator` fields | g = 1, h = 1, l = 1 | dβ(1,h,l) = β(h,l)β(1,hl)/(β(h,l)β(1,h)) = 1; dβ(g,1,l) = 1; dβ(g,h,1) = 1 | true; `sorry` in a `def` | R02 |
| `hyperbolicSelfBraiding_polarization` | x = (a,χ), y = (b,ψ) | (χψ)(a+b)/(χ(a)ψ(b)) = χ(b)ψ(a) | true; one `simp` | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionExtensionsAndBrauerPicard §0.1 | yes, main | yes | the 2-group itself is its §0.2 (R01) |
| 0.1 | TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1 | yes, main | yes | §2.1: balanced product, associativity, coherence |
| 0.1 | HigherGroupoidClassifyingSpaces §§0.1–0.2 | yes, this pull request | yes | |
| 0.2 | FusionExtensionsAndBrauerPicard §§0.2, 1.1 | yes, main | yes | restated here (R01) |
| 0.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | centre as dual of the regular action |
| 0.2 | HigherGroupoidClassifyingSpaces §2.3 | yes, this pull request | yes | |
| 0.3 | FusionExtensionsAndBrauerPicard §§0.1–0.3 | yes, main | yes | restated here (R01) |
| 0.3 | TensorMoritaAndCentres §2.1 | yes, main | yes | |
| 0.3 | TensorGroupActionsAndEquivariantization §0.1 | yes, main | yes | |
| 0.3 | HigherGroupoidClassifyingSpaces §§0.1–0.2, 1.4 | yes, this pull request | yes | |
| 1.1 | HigherGroupoidClassifyingSpaces §§1.1–1.4 | yes, this pull request | yes | |
| 1.1 | FusionExtensionsAndBrauerPicard §1.1 | yes, main | yes | centre transport |
| 1.2 | HigherGroupoidClassifyingSpaces §§1.4, 2.2 | yes, this pull request | yes | |
| 1.2 | ClassifyingSpaces §2.3 | yes, main | yes | local systems from representations |
| 1.2 | CohomologyOfGroups §§1.1, 6.1 | yes, main | §6.1 yes; §1.1 no | R03 |
| 1.3 | HigherGroupoidClassifyingSpaces §2.3 | yes, this pull request | yes | |
| 1.3 | BraidedFusionAndModularData §§0.1–0.2 | yes, main | no | R03 |
| 1.4 | HigherGroupoidClassifyingSpaces §§1.3–1.4 | yes, this pull request | yes | |
| 1.4 | StableHomotopyKTheory §§1.33–1.34 | yes, main | yes | groupoid nerves, 1-types |
| 2.1 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | |
| 2.1 | FusionExtensionsAndBrauerPicard §§2.1–2.2, 3.1 | yes, main | yes | |
| 2.2 | FusionExtensionsAndBrauerPicard §§2.1, 3.1–3.2 | yes, main | yes | restated here (R01) |
| 2.2 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | |
| 2.2 | TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1 | yes, main | yes | |
| 2.3 | FusionExtensionsAndBrauerPicard §2.2 | yes, main | yes | |
| 2.3 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 2.3 | AlgebraicTopology §8.9 | yes, main | yes | local-coefficient lifting version, n-simple fibres |
| 2.3 | CohomologyOfGroups §§1.1, 6.1 | yes, main | §6.1 yes; §1.1 no | R03 |
| 2.4 | FusionExtensionsAndBrauerPicard §§3.1–3.3 | yes, main | yes | |
| 2.4 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 2.4 | AlgebraicTopology §8.9 | yes, main | yes | |
| 2.4 | CohomologyOfGroups §§1.1, 4.1–4.4, 6.1 | yes, main | §§4.1–4.4, 6.1 yes; §1.1 no | R03 |
| 2.5 | HigherGroupoidClassifyingSpaces §§1.4, 2.1 | yes, this pull request | yes | |
| 3.1 | HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this pull request | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §§0.1–0.2 | yes, main | yes | §0.1 covers braided actions |
| 3.1 | CohomologyOfGroups §§1.1, 6.1 | yes, main | §6.1 yes; §1.1 no | R03 |
| 3.2 | FusionExtensionsAndBrauerPicard §4.2 | yes, main | yes | crossed products C⋊G |
| 3.3 | FusionExtensionsAndBrauerPicard §4.1 | yes, main | yes | restated here (R01) |
| 3.3 | TensorGroupActionsAndEquivariantization §§0.1–0.2 | yes, main | no | crossed structure is its §3.1 (R03) |
| 3.3 | HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this pull request | yes | |
| 3.4 | FusionExtensionsAndBrauerPicard §§1.2, 4.2 | yes, main | yes | |
| 3.4 | ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes, main | yes | |
| 3.4 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 3.4 | CohomologyOfGroups §§1.1, 6.1 | yes, main | §6.1 yes; §1.1 no | R03 |

- Source locators checked against the text: 21 in ENO (arXiv v2; ENO lines 225–250, 847–1023, 1260–1640, 1939–2112), 4 in Cegarra–Heredia (CH lines 285–302, 376–435, 596–604, 2846–2880), 1 in EGNO (§8.27.4, EGNO line 13347).
- Library declarations opened at the pin: `TauCeti.groupCohomology.IsMulCocycle₃`, `IsMulCoboundary₃`, `IsMulCoboundary₃.isMulCocycle₃`, `IsMulCocycle₃.mul`, `TauCeti.GradedObject.TwistingCocycle`, `TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`, `TauCeti.homotopyGroupMulAction`, `TauCeti.homotopyGroupEquivOfPath`.
- Cross-roadmap citations resolved: 44 rows above, 9 roadmaps on main and one in this pull request.
- Dependency check: `depcheck: 42 roadmaps, 151 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; all seven elaborated types were compared with the README, no section binder lost. Two probe files elaborated (the derivation from the pinned theorem; the one-`simp` proof).
- Automatic checks: one hit, a `sorry` inside a `def`, real and part of R02.
- Downstream use: marked G-extensions of C up to marked graded equivalence ↔ [BG, BBrPic₂(C)]_* (README Summary; ENO Theorem 7.7), 6 clauses: fusion C over k → Conventions and FusionExtensionsAndBrauerPicard Conventions; finite G → Conventions; marked extension and its equivalence → Conventions, FusionExtensionsAndBrauerPicard §3.2; BG → HigherGroupoidClassifyingSpaces §2.1; BBrPic₂(C) → §0.1 with HigherGroupoidClassifyingSpaces §§1.1, 1.3; based classes and the bijection → §2.2.
- Downstream use: π₁, π₂, π₃ of BBrPic₂(C) and W(Z) = c_{Z,Z} (ENO Propositions 7.1, 7.6), 4 clauses: the space → §§0.1, 1.1; the three groups → §0.2, HigherGroupoidClassifyingSpaces §1.3; W → HigherGroupoidClassifyingSpaces §2.3; self-braiding scalar → ConcreteFusionCategories §2.1 once cited (R03). Neither statement is statable in Lean at the pins (R02).

Overlap check: read FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (main); the Brauer–Picard and Picard categorical 2-groups, the unit-endomorphism identifications, extension assembly and the crossed braiding are owned by FusionExtensionsAndBrauerPicard (R01); q(a) = c(a,a) and its polarization by ConcreteFusionCategories §2.1; braided G-crossed structures by TensorGroupActionsAndEquivariantization §3.1. No roadmap on main or in the open pull requests searched owns a classifying space of these 2-groups, a geometric nerve of a monoidal bigroupoid or the Whitehead half-square. The four open revisions of FusionExtensionsAndBrauerPicard were searched, not read in full; none drops a cited id.

Source independence: 26 locators and 6 further passages (Conventions on marked extensions, §§1.2, 2.1, 2.3, 3.3, the `ScalarAssociator` docstring) compared with 3 sources, none shared beyond formulas; largest share ENO, 21 of 26 locators; contents compared with ENO: independent. Layers 0–2 merge and split ENO §§4, 6, 7.1–7.5 and add §§1.2 and 2.5, and their order is forced by the *Needs* lines §1.1 → §2.1 → §2.2 → §2.3 → §2.4; §§3.1–3.3 do stand in the order of ENO §§7.6–7.8.

Research link: The headline targets are Proposition 7.1, Proposition 7.6 and Theorems 7.7 and 7.12 of Etingof–Nikshych–Ostrik (2010), with the 3-type model of Cegarra–Heredia (arXiv 2012); EGNO (2015) §8.27.4 records the link to topological field theory. Rests on the README's sources, read at these locators.

## Not verifiable

- The numbering of the published ENO (Quantum Topol. 1, 2010) was not compared with arXiv v2; the README cites v2, which is what was read.

## Source issues

- **Misprint** in ENO at Proposition 7.2(iv), p. 36 of arXiv v2: the source says the higher homotopy groups of the classifying space of the Picard 2-group of C vanish; it should be the classifying space of the 2-group of outer autoequivalences, as in (i)–(iii); affects nothing.
- **Misprint** in ENO at Corollary 7.9(i), p. 39 of arXiv v2: the source says the homomorphism c takes values in the group of autoequivalences of B; it should be of the fusion category C of the statement; affects nothing.

## For the human reviewers

- **Scope.** §§3.1, 3.2, 3.3 of the README stand in the order of ENO §§7.6, 7.7, 7.8, and 21 of 26 locators are to ENO; the other thirteen sections do not map one to one. Recorded as independent; yours to confirm.
