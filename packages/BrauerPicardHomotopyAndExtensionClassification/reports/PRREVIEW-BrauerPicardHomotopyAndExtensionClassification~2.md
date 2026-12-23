# Review of BrauerPicardHomotopyAndExtensionClassification (pull request #6817 at 12fee26)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings (both P2). §2.5 rests on an action of π₁ on based homotopy classes of maps out of BG that no section, supplier or pinned declaration defines (the Tau Ceti action it names is on homotopy groups only), and the two torsor statements of the Summary and of §§2.3–2.4 lack the vanishing hypotheses that ENO and FusionExtensionsAndBrauerPicard carry. The three findings of the previous review are repaired. There are three small corrections and one format note; nothing is left for a human beyond the note on arrangement.

## R01 (P2) — The action on based classes of maps that §2.5 is about is defined nowhere, and the library action its Needs line names is a different one

§2.5 asks to identify the change of marking "with the action on based maps" and to "prove the general based-to-free homotopy orbit formula using the full π₁=BrPic(C) action" (lines 297–301). Both statements are about an action of π₁(BBrPic₂(C)) on the set `[BG, BBrPic₂(C)]_*`. An implementer finds no such action to state them with. The *Needs* line gives "Tau Ceti basepoint transport and `TauCeti.homotopyGroupMulAction`" (lines 309–310); at the pin that instance is `MulAction (FundamentalGroup X x) (HomotopyGroup N X x)` (in `TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.lean`), an action on π_n, and the pinned orbit theorem `TauCeti.homotopyGroup_mem_orbit_iff_exists_homotopyAlong` with `TauCeti/Topology/MappingSpace/Sphere/Unbased.lean` is the based-to-free comparison for maps out of spheres only. The two roadmap sections cited do not supply it either: HigherGroupoidClassifyingSpaces §1.4 constructs the π₁-actions on π₂ and π₃, and its §2.1 the based classes `[BG, BB]_*` with no action on them. AlgebraicTopology on main states no action of π₁(Y) on `[X, Y]_*` (searched by object).

The smallest repair states the object in §2.5 itself, or at the end of HigherGroupoidClassifyingSpaces §2.1 in this pull request, where a text on the subject would put it: for a pointed CW complex X and a path-connected Y, the action of π₁(Y, y) on `[X, Y]_*` obtained by extending a loop at the basepoint to a homotopy of the map (the homotopy extension property of the pair (X, x₀), AlgebraicTopology §4.5), its independence of choices, and the bijection of its orbit set with the free classes `[X, Y]`; with a sentence that for X a sphere it is the pinned `TauCeti.homotopyGroupMulAction`. For X = BG and Y = BB one can then say which description is meant on coherent data (conjugation of the M_g, m_g,h and α by an invertible object), which is what the comparison with FusionExtensionsAndBrauerPicard §3.2 needs. The *Needs* line then cites that statement and AlgebraicTopology §4.5 in place of the library action.

## R02 (P2) — The H² and H³ torsor statements omit the hypotheses O₃(c)=1 and O₄(c,M)=1, without which the sets are empty

The Summary says that "for a fixed homomorphism c, the skeletal product choices form the existing H²(G,Inv(Z(C))) torsor" and that for fixed c, product system and lower lift the associator choices form the H³(G,kˣ) torsor (lines 11–14); §2.3 identifies "the permitted systems of products … with the H²(G,π₂) torsor" (lines 257–258) and §2.4 proves "the H³(G,kˣ) torsor comparison" (line 275), in each case for every c, respectively every (c, M). ENO Theorem 8.4 (pp. 45–46) says that a product system with an associativity isomorphism exists if and only if O₃(c) is trivial, and Theorems 8.5 and 8.9 (pp. 46, 48) open with "suppose the obstruction class vanishes"; FusionExtensionsAndBrauerPicard §2.2 and §3.2 state the torsors "given one such product system" and "with both obstructions zero". So for a c with O₃(c)≠1 the set of §2.3 is empty and is no torsor, and likewise in §2.4 when O₄(c,M)≠1. HigherGroupoidClassifyingSpaces §2.2 in this pull request states exactly this dichotomy, with the Check that for k₃ a generator of H³(Bℤ/m;ℤ/m) the identity of Bπ₁ has no lift.

Add the hypothesis in the three places: "when O₃(c) vanishes (and the set is empty otherwise)" in the Summary and in §2.3, and "when O₄(c,M) vanishes" for the H³ statement in the Summary and in §2.4.

## C01 — In §3.1 the condition on η is the 2-cocycle condition, not a pentagon

§3.1 speaks of η_g,h "and their unit/pentagon equations" (line 322). For an action the 2-cells of Eq₁(C) are identities, so a 3-simplex of BG imposes one equation among η_g,h, η_gh,l, η_h,l and η_g,hl, on three group elements, and nothing new arises in degree 4; the proof of ENO Proposition 7.8 (p. 39) calls it the 2-cocycle condition. "Unit and associativity (2-cocycle) equations" would say it.

## C02 — Propositions 7.3–7.5 of ENO are on p. 36

§1.4 gives "ENO Propositions 7.2–7.5 (p. 35)" (line 204). Proposition 7.2 begins on p. 35 and ends on p. 36, where 7.3, 7.4 and 7.5 stand: "pp. 35–36".

## C03 — `metadata.toml` lacks `core = true`

The roadmap is algebra and topology (fusion categories and their classifying 3-types), and FusionExtensionsAndBrauerPicard on main, with the same topic `math.QA`, carries `core = true` after its topic. Without the key, workers that choose core roadmaps pass this one over.

## N01 — Cegarra–Heredia is cited by its arXiv version only

The paper is published as "Comparing geometric realizations of tricategories", Algebr. Geom. Topol. 14 (2014), 1997–2064 (Crossref); adding that to the References entry, "numbered as in arXiv v2", would match the ENO entry.

## Verified sound

Previous findings at this head. R01 (five sections construct again what FusionExtensionsAndBrauerPicard owns): repaired; §§0.1, 0.2, 0.3, 2.2, 2.5 and 3.3 now open by taking the object from the named section ("BrPic₂(C) is the categorical 2-group … constructed in FusionExtensionsAndBrauerPicard §0.2", line 80) and state only the coherence, classifying-space and comparison statements. R02 (`Suggested.lean`): repaired; the file declares nothing and its docstring names the four headlines and the missing carriers. R03 (three supplier citations): repaired; §1.3 cites ConcreteFusionCategories §2.1, CohomologyOfGroups §1.1 is gone from all five lines, §3.3 cites TensorGroupActionsAndEquivariantization §3.1. C01–C03 and N01: repaired (Cegarra–Heredia §§5.1, 5.7 and Theorems 5.3.1, 5.6.1; equation (39); Sections 7.1–7.8; locators or an "own statement" sentence on all seven sections; the journal reference). The question on the H³ fibre is answered in §2.4 (lines 277–279).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 monoidal-bigroupoid coherence of BrPic₂(C) | three cell levels against ENO Def 4.1, §4.1 | invertible bimodules, equivalences, isomorphisms on both sides; 2-group itself cited from FusionExtensionsAndBrauerPicard §0.2 | agrees | none |
| 0.2 unit endomorphisms | C = Vec | Inv(Z(Vec)) = 1, Aut(id) = kˣ; ENO Prop 7.1 proof: dual of C over C⊠C^rev is Z(C) | agrees | none |
| 0.3 Pic₂, Out₂, Eq₁→Out₂ | quasi-trivial; π₂ of the map | ENO §4.3: equivalent to C as left module, same; Aut⊗(Id) → Inv(Z(C)), η ↦ (1, η) | agrees | none |
| 1.1 π₁, π₂, π₃ | Vec; Vec_{ℤ/2} | Vec: 1, 1, kˣ. Vec_{ℤ/2}: O(A⊕A*, q) of order 2, order 4, kˣ; ENO Prop 7.1(i)–(iv) | agrees | none |
| 1.2 Postnikov classes | π₁ on π₃; C = Vec | k-linear conjugation fixes scalars; Vec: P₂ = P₁ = point, κ₃ = 0, κ₄ ∈ H⁴(pt) = 0 | consistent | none |
| 1.3 W = self-braiding | W(−x), W(nx), ℤ/2 hyperbolic | W(nx) = nW + n(n−1)W = n²W; q = 1, 1, 1, −1; polarization χ(b)ψ(a) | agrees with ENO Prop 7.6 | none |
| 1.4 other homotopy groups | ENO Props 7.2–7.5 | Out: Out(C), Inv(Z(C)), kˣ; Pic: Pic(B), Inv(B), kˣ; Eq, EqBr: π₂ = Aut⊗(Id), π_{≥3} = 0; both printed slips real | agrees | C02 |
| 2.1 skeletal data | degrees 1–5 against ENO Thm 7.7 Steps 1–5 | 1: M_g; 2: m_g,h; 3: α; 4: pentagon; ≥5 unique | agrees | none |
| 2.2 marked bijection | G = 1; C = Vec, G = ℤ/2 | G = 1: one class each side. Vec, ℤ/2: H³(ℤ/2, kˣ) = μ₂, two classes; [Bℤ/2, K(kˣ,3)]_* has two | agrees | none |
| 2.3 O₃ and H² torsor | change by χ; O₃(c) ≠ 1 | ψ ↦ ψ + dχ (ENO §7.5); O₃ ≠ 1: no admissible product (Thm 8.4), set empty, torsor claimed | hypothesis missing | R02 |
| 2.4 O₄, H³, quadratic change | Prop 8.15; O₄(c,M) ≠ 1 | O₄(L₁L₂M)O₄(M)/(O₄(L₁M)O₄(L₂M)) = [L₁,L₂]; O₄ ≠ 1: no coherent α, set empty | hypothesis missing | R02 |
| 2.5 marking against free homotopy | G = 1; the acting object at the pin | G = 1: singleton under both quotients; pin: action on π_n(X,x) only, orbit theorem for S^k only | action undefined | R01 |
| 3.1 actions | ENO Prop 7.8, Cor 7.9; degree 3 | 2-skeleton (F_g, η); 3-skeleton: one equation on three elements; O₃ ∈ H³(G, Aut⊗(Id)), H² torsor | agrees; mislabel | C01 |
| 3.2 quasi-trivial | ENO §7.7, Prop 7.10, Remark 7.11 | invertible object in each component ⇔ quasi-trivial; lift to BEq ⇔ Vec_G ⋉ C | agrees | none |
| 3.3 crossed extensions | ENO Thm 7.12, (38), (39) | g(E_h) = E_{ghg⁻¹}; X⊗Y ≅ g(Y)⊗X for X ∈ E_g | agrees | none |
| 3.4 controls | Vec; Vec_{ℤ/2} | Vec: BrPic = 1 (ENO Prop 4.9), K(kˣ,3), H³(G,kˣ). ℤ/2: q = 1, 1, 1, χ(1) = −1; (χψ)(a+b)/(χ(a)ψ(b)) = χ(b)ψ(a) | agrees | none |
| Summary torsor sentences | c with O₃(c) ≠ 1 | README: torsor for every c; ENO Thms 8.4, 8.5: empty unless O₃ = 1 | hypothesis missing | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionExtensionsAndBrauerPicard §§0.1–0.2 | yes, main | yes | inverses; the 2-group |
| 0.1 | TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1 | yes, main | yes | §2.1 balanced products |
| 0.1 | HigherGroupoidClassifyingSpaces §§0.1–0.2 | yes, this pull request | yes | |
| 0.2 | FusionExtensionsAndBrauerPicard §0.2 | yes, main | yes | both identifications, natural under conjugation |
| 0.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | centre as dual of the regular action |
| 0.2 | HigherGroupoidClassifyingSpaces §2.3 | yes, this pull request | yes | interchange braiding |
| 0.3 | FusionExtensionsAndBrauerPicard §§0.1–0.3 | yes, main | yes | Picard 2-group and comparison in §0.3 |
| 0.3 | TensorMoritaAndCentres §2.1 | yes, main | yes | |
| 0.3 | TensorGroupActionsAndEquivariantization §0.1 | yes, main | yes | |
| 0.3 | HigherGroupoidClassifyingSpaces §§0.1–0.2, 1.4 | yes, this pull request | yes | categorical groups as bicategorical groups in §0.2 |
| 1.1 | HigherGroupoidClassifyingSpaces §§1.1–1.4 | yes, this pull request | yes | |
| 1.1 | FusionExtensionsAndBrauerPicard §1.1 | yes, main | yes | centre transport |
| 1.2 | HigherGroupoidClassifyingSpaces §§1.4, 2.2 | yes, this pull request | yes | |
| 1.2 | ClassifyingSpaces §2.3 | yes, main | yes | local systems from representations |
| 1.2 | CohomologyOfGroups §6.1 | yes, main | yes | normalized cochains |
| 1.3 | HigherGroupoidClassifyingSpaces §2.3 | yes, this pull request | yes | |
| 1.3 | ConcreteFusionCategories §2.1 | yes, main | yes | q(−a) = q(a), polarization c(a,b)c(b,a) |
| 1.4 | HigherGroupoidClassifyingSpaces §§1.3–1.4 | yes, this pull request | yes | |
| 1.4 | StableHomotopyKTheory §§1.33–1.34 | yes, main | yes | groupoid nerves, 1-types |
| 2.1 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | |
| 2.1 | FusionExtensionsAndBrauerPicard §§2.1–2.2, 3.1 | yes, main | yes | |
| 2.2 | FusionExtensionsAndBrauerPicard §§2.1, 3.1–3.2 | yes, main | yes | assembly, extraction |
| 2.2 | HigherGroupoidClassifyingSpaces §2.1 | yes, this pull request | yes | |
| 2.2 | TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1 | yes, main | yes | |
| 2.3 | FusionExtensionsAndBrauerPicard §2.2 | yes, main | yes | carries "given one such product system" (R02) |
| 2.3 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | empty case stated there (R02) |
| 2.3 | AlgebraicTopology §8.9 | yes, main | yes | relative obstruction theory |
| 2.3 | CohomologyOfGroups §6.1 | yes, main | yes | |
| 2.4 | FusionExtensionsAndBrauerPicard §§3.1–3.3 | yes, main | yes | |
| 2.4 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 2.4 | AlgebraicTopology §8.9 | yes, main | yes | |
| 2.4 | CohomologyOfGroups §§4.1–4.4, 6.1 | yes, main | yes | cup products |
| 2.5 | FusionExtensionsAndBrauerPicard §3.2 | yes, main | yes | action of neutral autoequivalences |
| 2.5 | HigherGroupoidClassifyingSpaces §§1.4, 2.1 | yes, this pull request | no | no action on [BG, BB]_* (R01) |
| 3.1 | HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this pull request | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §§0.1–0.2 | yes, main | yes | |
| 3.1 | CohomologyOfGroups §6.1 | yes, main | yes | |
| 3.2 | FusionExtensionsAndBrauerPicard §4.2 | yes, main | yes | crossed products C⋊G |
| 3.3 | FusionExtensionsAndBrauerPicard §4.1 | yes, main | yes | |
| 3.3 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 3.1 | yes, main | yes | §3.1 crossed hexagons |
| 3.3 | HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this pull request | yes | |
| 3.4 | FusionExtensionsAndBrauerPicard §§1.2, 4.2 | yes, main | yes | |
| 3.4 | ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes, main | yes | |
| 3.4 | HigherGroupoidClassifyingSpaces §2.2 | yes, this pull request | yes | |
| 3.4 | CohomologyOfGroups §6.1 | yes, main | yes | |

- Source locators checked against the text: 35 in ENO (arXiv v2; ENO lines 847–864, 978–1022, 1248–1279, 1326–1630, 1798–1815, 1909–1928, 2014–2028, 2058–2113), 4 in Cegarra–Heredia (CH lines 2449, 2570, 2840–2885); EGNO §8.27.4 not reopened (motivation only).
- Library declarations opened at the pin: `TauCeti.homotopyGroupMulAction` (`TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.lean`), `TauCeti.homotopyGroup_mem_orbit_iff_exists_homotopyAlong`, `TauCeti.groupCohomology.IsMulCocycle₃`, `IsMulCoboundary₃.isMulCocycle₃`, `TauCeti.GradedObject.TwistingCocycle`, `TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`, `TauCeti.hopfInvariant`; no monoidal bicategory, invertible bimodule category or Whitehead product at either pin (searched by object).
- Cross-roadmap citations resolved: 45 rows above, 9 roadmaps on main and one in this pull request.
- Dependency check: `depcheck: 103 roadmaps, 447 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The check of citation signs reports 0 problems.
- Elaboration: `Suggested.lean` elaborates with no output; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Filed text: none found.
- Downstream use: marked G-extensions of C up to marked graded equivalence ↔ [BG, BBrPic₂(C)]_* (Summary; ENO Theorem 7.7), 6 clauses: fusion C over k → Conventions; finite G → Conventions; marked extension and its equivalence → Conventions, FusionExtensionsAndBrauerPicard §3.2; BG → HigherGroupoidClassifyingSpaces §2.1; BBrPic₂(C) → §§0.1, 1.1; based classes and the bijection → §2.2. Unmarked and free variants: the acting group on based classes → no provider (R01).
- Downstream use: π₁, π₂, π₃ of BBrPic₂(C) and W(Z) = c_Z,Z (ENO Propositions 7.1, 7.6), 4 clauses: the space → §§0.1, 1.1; the three groups → §0.2, HigherGroupoidClassifyingSpaces §1.3; W → HigherGroupoidClassifyingSpaces §2.3 with FourManifolds §2.2; self-braiding scalar → ConcreteFusionCategories §2.1. Neither statement is statable in Lean at the pins, as the module docstring says.

The pull request's text: the title and description agree with the head (a new roadmap, sixteen sections here and ten in the sibling, both Lean files declaring nothing, the suppliers named); no sentence is contradicted.

Overlap check: read FusionExtensionsAndBrauerPicard (whole), ConcreteFusionCategories and TensorGroupActionsAndEquivariantization (scope and the cited sections), all on main; the Brauer–Picard and Picard categorical 2-groups, extension assembly, change of marking and the crossed braiding are owned by FusionExtensionsAndBrauerPicard and cited here; q(a) = c(a,a) by ConcreteFusionCategories §2.1; braided G-crossed structures by TensorGroupActionsAndEquivariantization §3.1. A search of the open heads and of main for a classifying space of these 2-groups or the Whitehead half-square finds this pull request only.

Source independence: 39 locators and 6 further passages (Conventions on marked extensions, §§1.2, 2.1, 2.3, 3.3, the module docstring) compared with 2 sources, none shared beyond formulas; largest share ENO, 35 of 37 in-text locators; contents compared with ENO: independent. Layer 0 draws on ENO §§4, 5.5 and 7.2 together, §§1.2 and 2.5 are the roadmap's own, and the order §1.1 → §2.1 → §2.2 → §2.3 → §2.4 is forced by the *Needs* lines; §§3.1–3.3 stand in the order of ENO §§7.6–7.8.

Research link: The headline targets are Propositions 7.1 and 7.6 and Theorems 7.7 and 7.12 of Etingof–Nikshych–Ostrik (2010), on the 3-type model of Cegarra–Heredia (2014); the obstruction classes are those of ENO Theorem 1.3, used throughout the classification of graded fusion categories. Rests on the README's sources, read at these locators.

Scope: mainstream mathematics — Etingof–Nikshych–Ostrik, Quantum Topol. 1 (2010), 209–273 (EMS), carries every headline; Cegarra–Heredia, Algebr. Geom. Topol. 14 (2014), 1997–2064, the nerve model. Venues verified from Crossref records; no cited work is the pull request author's.

## Not verifiable

- The numbering of the published ENO (Quantum Topol. 1, 2010) was not compared with arXiv v2; the README cites v2, which is what was read.
- That a homomorphism c with O₃(c) ≠ 1 exists for a specific small fusion category was not computed; R02 rests on ENO Theorems 8.4, 8.5 and 8.9 and on the hypotheses of FusionExtensionsAndBrauerPicard §§2.2 and 3.2.

## Source issues

- **Misprint** in ENO at Proposition 7.2(iv), p. 36 of arXiv v2: the source says the higher homotopy groups of the classifying space of the Picard 2-group of C vanish; it should be the classifying space of the 2-group of outer autoequivalences, as in (i)–(iii); affects nothing.
- **Misprint** in ENO at Corollary 7.9(i), p. 39 of arXiv v2: the source says the homomorphism c takes values in the group of autoequivalences of B; it should be of the fusion category C of the statement; affects nothing.

## For the human reviewers

- **Scope.** §§3.1, 3.2, 3.3 of the README stand in the order of ENO §§7.6, 7.7, 7.8, and 35 of 37 in-text locators are to ENO; the other thirteen sections do not map one to one. Recorded as independent; yours to confirm.
