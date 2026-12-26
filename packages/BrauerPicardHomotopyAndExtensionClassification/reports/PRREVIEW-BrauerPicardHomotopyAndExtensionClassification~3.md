# Review of BrauerPicardHomotopyAndExtensionClassification (pull request #6817 at a1c7fc6)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: §2.5 now defines the action of π₁(Y) on based classes `[X,Y]_*` by homotopy extension, with its well-definedness argument and the orbit bijection, and the H² and H³ torsor statements carry the hypotheses O₃(c)=1 and O₄(c,M)=1 with the empty case. There are two small corrections and one format note, none blocking; the one matter for a human is the note on arrangement carried from the previous review.

## C01 — §2.5 refers to "the ordered-edge adapter of §1.1", and §1.1 states none

In the second paragraph of §2.5 (line 331) the loop represented by an invertible bimodule L is taken "under the ordered-edge adapter of §1.1". §1.1 proves the isomorphism π₁BBrPic₂(C)≅BrPic(C) and names no adapter; the ordered-edge and opposite-group adapter on π₁ is recorded in HigherGroupoidClassifyingSpaces §1.3, and the Conventions only say to pin it. Since the formula c′(g)=[L]c(g)[L]⁻¹ depends on exactly this convention, a reader should be sent to where it is fixed: "under the ordered-edge adapter of HigherGroupoidClassifyingSpaces §1.3, through the isomorphism of §1.1".

## C02 — The general action on `[X,Y]_*` shares one section and one Needs line with the fusion-specific comparison

The first paragraph and a half of §2.5 are point-set homotopy theory for any CW complex X with a 0-cell and any path-connected Y; they rest only on AlgebraicTopology §4.5. The remainder is the comparison with change of marking and needs §§0.3, 1.1–1.2, 2.1–2.2 and FusionExtensionsAndBrauerPicard §§1.1, 3.2. §3.1 uses only the general action ("apply the basepoint-track action of §2.5 to the corresponding action 2-type") yet its *Needs* line now cites §2.5, so the classification of tensor actions is scheduled behind marked extension assembly, which it does not use. The author may prefer to give the action and its orbit bijection a section of their own, at the end of Layer 2 and needing only AlgebraicTopology §4.5, with §2.5 and §3.1 citing it, and a sentence that the statement is general topology whose natural home is AlgebraicTopology's layer on cofibrations.

## N01 — The orbit bijection has a printed source

The bijection from the orbit set of π₁(Y,y) on `[X,Y]_*` to `[X,Y]`, for X a CW complex with base 0-cell and Y path-connected, is Hatcher, *Algebraic Topology*, Proposition 4A.2; §2.5 cites Hatcher only for homotopy extension (Proposition 0.16, p. 15, which is correct). Citing 4A.2 beside it would give the statement a locator.

## Filed text

Filed text: none found.

## Verified sound

Previous findings at this head. R01 (the action on based classes defined nowhere): repaired; "define the basepoint-track action of π₁(Y,y) on [X,Y]_* here … Set [γ]·[f]=[H(−,1)]" (lines 308–312), with independence of choices, the orbit bijection, the sphere comparison, and the *Needs* line now citing AlgebraicTopology §4.5 in place of the library action. R02 (torsors without vanishing hypotheses): repaired in all four places; "form an H²(G,Inv(Z(C))) torsor when O₃(c)=1 and are empty otherwise" (Summary, lines 11–15; §2.3, lines 262–264; §2.4, lines 285–288; supplier contract, lines 481–483). C01: repaired ("unit and associativity (2-cocycle) equations", line 373). C02: repaired ("pp. 35–36", line 206). C03: repaired (`core = true`). N01: repaired (journal reference added).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 monoidal-bigroupoid coherence of BrPic₂(C) | cell levels against ENO Def 4.1, §4.1 (pp. 22–24) | invertible bimodules, equivalences, isomorphisms on both sides; the 2-group cited from FusionExtensionsAndBrauerPicard §0.2 | agrees | none |
| 0.2 unit endomorphisms | C = Vec | Inv(Z(Vec)) = 1, Aut(id) = kˣ; ENO Prop 7.1 proof: dual of C over C⊠C^rev is Z(C) | agrees | none |
| 0.3 Pic₂, Out₂, Eq₁→Out₂ | F ↦ C_F on products | C_F⊠_C C_G ≅ C_{FG}: a homomorphism, not an anti-homomorphism; ENO §5.5 p. 32 has ξ: Eq→Out | agrees | none |
| 1.1 π₁, π₂, π₃ | Vec; Vec_{ℤ/2} | Vec: 1, 1, kˣ. Vec_{ℤ/2}: O(A⊕A*,q) of order 2, group of order 4, kˣ; ENO Prop 7.1(i)–(iv), p. 35 | agrees | none |
| 1.2 Postnikov classes | C = Vec; π₁ on π₃ | Vec: P₂ = P₁ = point, both classes 0; k-linear conjugation fixes scalars | consistent | none |
| 1.3 W = self-braiding | W(−x), W(nx), ℤ/2 hyperbolic | W(nx)=W(x)^(n²); q = 1, 1, 1, −1; polarization χ(b)ψ(a); ENO Prop 7.6, p. 36 | agrees | none |
| 1.4 other homotopy groups | ENO Props 7.2–7.5 | 7.2 starts p. 35, 7.3–7.5 on p. 36; Eq, EqBr: π₂ = Aut⊗(Id), π_{≥3} = 0; both printed slips real | agrees | none |
| 2.1 skeletal data | degrees 1–5, ENO Thm 7.7 Steps 1–5 (pp. 37–38) | 1: M_g; 2: m_g,h; 3: α; 4: pentagon; ≥5 unique | agrees | none |
| 2.2 marked bijection | G = 1; C = Vec, G = ℤ/2 | G = 1: one class each side. Vec, ℤ/2: H³(ℤ/2,kˣ) = μ₂, two classes; [Bℤ/2,K(kˣ,3)]_* has two | agrees | none |
| 2.3 O₃, sign of change of products, H² torsor | ENO §8.4 formula; O₃(c) ≠ 1 | ENO: T̄′ = L̄_{fg,h}L̄_{f,g}ρ_f(L̄_{g,h})⁻¹L̄_{f,gh}⁻¹T̄; (dL)(f,g,h)=ρ_f(L_{g,h})L_{fg,h}⁻¹L_{f,gh}L_{f,g}⁻¹; factor = (dL)⁻¹, so χ = −L. O₃ ≠ 1: empty (Thm 8.4), README: empty | agrees | none |
| 2.4 O₄, H³ torsor | ENO (60); O₄(c,M) ≠ 1 | ν′/ν = λ_{g,h,k}λ_{fg,h,k}⁻¹λ_{f,gh,k}λ_{f,g,hk}⁻¹λ_{f,g,h} = dλ; O₄ ≠ 1: no coherent α (Thm 8.8), README: empty; Thm 8.9 on p. 48 | agrees | none |
| 2.5 action on [X,Y]_* | well-definedness square; left action; X = Y = BS₃; G = 1 | data on bottom ∪ sides ∪ {x₀}×I², top edge is a based homotopy since the track family is endpoint-fixed; p*q = q.trans p gives (γδ)·f = γ·(δ·f); Hom(S₃,S₃): id ≠ conj by a 3-cycle, same orbit; G = 1: singleton | correct | C02 |
| 2.5 direction of conjugation | f′∘α against f∘α | f′α ≃ γ̄·(fα)·γ as paths, which is [γ][fα][γ]⁻¹ under p*q = q.trans p; README: c′(g)=[L]c(g)[L]⁻¹ | agrees | C01 |
| 2.5 change of marking against conjugation by C_F | L = C_F, left and right factors | C_F⊠_C M ≅ M with left action through F⁻¹ (x⊠m ↦ F⁻¹(x)·m is balanced); M⊠_C C_F⁻¹ ≅ M with right action through F⁻¹; marking i∘F⁻¹ gives the same; (F·(G·i)) = i∘(FG)⁻¹, a left action | agrees | none |
| 2.5 orbit bijection | hypotheses against Hatcher Prop 4A.2 | Hatcher: (Z,z₀) a CW pair, target path-connected; README: 0-cell x₀, Y path-connected | agrees | N01 |
| 3.1 actions | ENO Prop 7.8, Cor 7.9 (p. 39); degree 3; torsor for based classes | one equation on three elements; obstruction in H³(G,Aut⊗(Id)), H² torsor; based maps into Bπ₁ have contractible components, so based classes over c equal vertical classes | agrees | C02 |
| 3.2 quasi-trivial | ENO §7.7, Prop 7.10, Remark 7.11 (p. 40) | invertible object in each component ⇔ quasi-trivial; lift to BEq ⇔ Vec_G⋉C | agrees | none |
| 3.3 crossed extensions | ENO Thm 7.12, (38), (39), p. 41 | g(E_h) = E_{ghg⁻¹}; X⊗Y ≅ g(Y)⊗X for X ∈ E_g | agrees | none |
| 3.4 controls | Vec; Vec_{ℤ/2} | Vec: BrPic = 1, K(kˣ,3), H³(G,kˣ). ℤ/2: q = 1, 1, 1, χ(1) = −1 | agrees | none |
| Summary torsor sentences | c with O₃(c) ≠ 1; (c,M) with O₄ ≠ 1 | README: empty in both cases; ENO Thms 8.4, 8.8: no product system, no coherent associator | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionExtensionsAndBrauerPicard §§0.1–0.2 | yes, main | yes | inverses; the 2-group |
| 0.1 | TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1 | yes, main | yes | balanced products |
| 0.1 | HigherGroupoidClassifyingSpaces §§0.1–0.2 | yes, this pull request | yes | |
| 0.2 | FusionExtensionsAndBrauerPicard §0.2 | yes, main | yes | |
| 0.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 0.2 | HigherGroupoidClassifyingSpaces §2.3 | yes, this pull request | yes | interchange braiding |
| 0.3 | FusionExtensionsAndBrauerPicard §§0.1–0.3 | yes, main | yes | |
| 0.3 | TensorMoritaAndCentres §2.1 | yes, main | yes | |
| 0.3 | TensorGroupActionsAndEquivariantization §0.1 | yes, main | yes | actions of any discrete group |
| 0.3 | HigherGroupoidClassifyingSpaces §§0.1–0.2, 1.4 | yes, this pull request | yes | |
| 1.1 | HigherGroupoidClassifyingSpaces §§1.1–1.4 | yes, this pull request | yes | |
| 1.1 | FusionExtensionsAndBrauerPicard §1.1 | yes, main | yes | centre transport |
| 1.2 | HigherGroupoidClassifyingSpaces §§1.4, 2.2 | yes, this pull request | yes | |
| 1.2 | ClassifyingSpaces §2.3 | yes, main | yes | |
| 1.2 | CohomologyOfGroups §6.1 | yes, main | yes | |
| 1.3 | HigherGroupoidClassifyingSpaces §2.3 | yes, this pull request | yes | |
| 1.3 | ConcreteFusionCategories §2.1 | yes, main | yes | q(−a)=q(a), polarization c(a,b)c(b,a) |
| 1.4 | HigherGroupoidClassifyingSpaces §§1.3–1.4 | yes, this pull request | yes | |
| 1.4 | StableHomotopyKTheory §§1.33–1.34 | yes, main | yes | groupoid nerves, 1-types |
| 2.1 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | |
| 2.1 | FusionExtensionsAndBrauerPicard §§2.1–2.2, 3.1 | yes, main | yes | |
| 2.2 | FusionExtensionsAndBrauerPicard §§2.1, 3.1–3.2 | yes, main | yes | assembly, extraction |
| 2.2 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | |
| 2.2 | TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1 | yes, main | yes | |
| 2.3 | FusionExtensionsAndBrauerPicard §2.2 | yes, main | yes | "given one such product system … torsor over H²" |
| 2.3 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | empty case and torsor from an existing lift |
| 2.3 | AlgebraicTopology §8.9 | yes, main | yes | |
| 2.3 | CohomologyOfGroups §6.1 | yes, main | yes | |
| 2.4 | FusionExtensionsAndBrauerPicard §§3.1–3.3 | yes, main | yes | §3.2: "both obstructions zero", fixed-product gauge |
| 2.4 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 2.4 | AlgebraicTopology §8.9 | yes, main | yes | |
| 2.4 | CohomologyOfGroups §§4.1–4.4, 6.1 | yes, main | yes | |
| 2.5 | AlgebraicTopology §4.5 | yes, main | yes | homotopy extension for CW inclusions and base 0-cells; the cylinder form for ({0,1}×X)∪(I×A) |
| 2.5 | FusionExtensionsAndBrauerPicard §§1.1, 3.2 | yes, main | yes | centre transport; neutral autoequivalences acting on markings |
| 2.5 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | based classes [BG,BB]_* and coherent data |
| 3.1 | HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this pull request | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §§0.1–0.2 | yes, main | yes | |
| 3.1 | CohomologyOfGroups §6.1 | yes, main | yes | |
| 3.2 | FusionExtensionsAndBrauerPicard §4.2 | yes, main | yes | |
| 3.3 | FusionExtensionsAndBrauerPicard §4.1 | yes, main | yes | |
| 3.3 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 3.1 | yes, main | yes | §3.1 crossed hexagons |
| 3.3 | HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this pull request | yes | |
| 3.4 | FusionExtensionsAndBrauerPicard §§1.2, 4.2 | yes, main | yes | |
| 3.4 | ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes, main | yes | |
| 3.4 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 3.4 | CohomologyOfGroups §6.1 | yes, main | yes | |

- Source locators checked against the text: 36 in ENO arXiv v2 (ENO lines 847–1022, 1248–1262, 1274, 1376–1630, 1798–1830, 1909–1955, 2022–2031, 2058), among them the new Theorem 8.9, p. 48; Hatcher Proposition 0.16 on printed p. 15 and Proposition 4A.2; the four Cegarra–Heredia locators are unchanged since the previous review and were not reopened; EGNO §8.27.4 not opened (motivation only).
- Library declarations opened at the pin: `TauCeti.homotopyGroupMulAction` and `TauCeti.homotopyGroupTransport` (transport along a path from x to y, covariant in concatenation), `FundamentalGroup.mul_def` (p * q = q.trans p), the sphere comparison in `TauCeti/Topology/MappingSpace/Sphere/Unbased.lean`, the homotopy-extension declarations AlgebraicTopology §4.5 names, `TauCeti.groupCohomology.IsMulCocycle₃`, `TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`, `TauCeti.hopfInvariant`; no monoidal bicategory, invertible bimodule category, Brauer–Picard 2-group or Whitehead product at either pin (searched by object).
- Cross-roadmap citations resolved: 46 rows above, 9 roadmaps on main and one in this pull request.
- Dependency check: `depcheck: 148 roadmaps, 758 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the two roadmap folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with no output; it declares nothing, so there is no signature to compare and no one-tactic probe to run. The four headlines its docstring names as not statable lack the carriers it lists.
- Filed text: none found.
- Downstream use: marked G-extensions of C up to marked graded equivalence ↔ [BG,BBrPic₂(C)]_* (Summary; ENO Theorem 7.7), 7 clauses: fusion C over k → Conventions; finite G → Conventions; marked extension and its equivalence → Conventions, FusionExtensionsAndBrauerPicard §3.2; BG → HigherGroupoidClassifyingSpaces §2.1; BBrPic₂(C) → §§0.1, 1.1; based classes and the bijection → §2.2; unmarked and free variants, the acting group on based classes → §2.5.
- Downstream use: π₁, π₂, π₃ of BBrPic₂(C) and W(Z) = c_Z,Z (ENO Propositions 7.1, 7.6), 4 clauses: the space → §§0.1, 1.1; the three groups → §0.2, HigherGroupoidClassifyingSpaces §1.3; W → HigherGroupoidClassifyingSpaces §2.3 with FourManifolds §2.2; self-braiding scalar → ConcreteFusionCategories §2.1. Neither is statable in Lean at the pins, as the module docstring says.

The pull request's text: the title and description agree with the head (a new roadmap of sixteen sections beside a sibling of ten, both Lean files declaring nothing, the §2.5 action named as the pull request's own with Hatcher Proposition 0.16, the pins as in the manifest); no sentence is contradicted.

Overlap check: read FusionExtensionsAndBrauerPicard (Layers 0–4 and scope), ConcreteFusionCategories and TensorGroupActionsAndEquivariantization (scope and the cited sections), all on main; the Brauer–Picard and Picard categorical 2-groups, O₃/O₄, extension assembly and change of marking are owned by FusionExtensionsAndBrauerPicard and cited here; q(a)=c(a,a) by ConcreteFusionCategories §2.1; braided G-crossed structures by TensorGroupActionsAndEquivariantization §3.1. A search of main and of the open heads for a classifying space of these 2-groups, the Whitehead half-square, or an action of π₁(Y) on [X,Y]_* finds this pull request only (AlgebraicTopology has the orbit statement for spheres alone).

Source independence: 38 locators and 6 further passages (Conventions on marked extensions, §§1.2, 2.3, 2.5 first paragraph, 3.1, the module docstring) compared with 3 sources, none shared beyond formulas; largest share ENO, 36 of 39 in-text locators; contents compared with ENO: independent. Layer 0 draws on ENO §§4, 5.5 and 7.2 together, §§1.2 and 2.5 are the roadmap's own, the order §1.1 → §2.1 → §2.2 → §2.3 → §2.4 is forced by the *Needs* lines; §§3.1–3.3 stand in the order of ENO §§7.6–7.8.

Research link: The headline targets are Propositions 7.1 and 7.6 and Theorems 7.7 and 7.12 of Etingof–Nikshych–Ostrik (2010), on the 3-type model of Cegarra–Heredia (2014); the obstruction classes are those of ENO Theorem 1.3, used throughout the classification of graded fusion categories. Rests on the README's sources, read at these locators.

Scope: mainstream mathematics — Etingof–Nikshych–Ostrik, Quantum Topol. 1 (2010), 209–273 (EMS), carries every headline; Cegarra–Heredia, Algebr. Geom. Topol. 14 (2014), 1997–2064, the nerve model. Venues verified from Crossref records in the previous round; no cited work is the pull request author's.

## Not verifiable

- The numbering of the published ENO (Quantum Topol. 1, 2010) was not compared with arXiv v2; the README cites v2, which is what was read.
- That the sphere case of the §2.5 action equals the pinned action was checked for the direction of transport and the multiplication convention only, not proved.

## Source issues

- **Misprint** in ENO at Proposition 7.2(iv), p. 36 of arXiv v2: the source says the higher homotopy groups of the classifying space of the Picard 2-group of C vanish; it should be the classifying space of the 2-group of outer autoequivalences, as in (i)–(iii); affects nothing.
- **Misprint** in ENO at Corollary 7.9(i), p. 39 of arXiv v2: the source says the homomorphism c takes values in the group of autoequivalences of B; it should be of the fusion category C of the statement; affects nothing.

## For the human reviewers

- **Scope.** §§3.1, 3.2, 3.3 of the README stand in the order of ENO §§7.6, 7.7, 7.8, and 36 of 39 in-text locators are to ENO; the other thirteen sections do not map one to one. Recorded as independent; yours to confirm.
