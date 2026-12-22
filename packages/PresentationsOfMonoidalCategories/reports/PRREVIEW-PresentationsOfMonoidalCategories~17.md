# Review of PresentationsOfMonoidalCategories (pull request #7890 at 53264c2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 348 changed lines since `1fa9a99`. I checked the seven new sections and Layer 7 against their sources, recomputed every Check (all hold), and ran the dependency check, the section check and the elaboration. Changes are needed because Layer 7 cites three Tau Ceti declarations that the pin lacks: the comparison in 7.2 names `TauCeti.sMatrix`, whose only namesake belongs to BraidedFusionAndModularData, a consumer of this roadmap (R01); and 7.1 rests on `TauCeti.leftPartialTrace` and `TauCeti.leftTrace_leftPartialTrace`, whose content the pin has under other names (R02). There are four small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P1) — The comparison in 7.2 cites `TauCeti.sMatrix`, which the pinned Tau Ceti does not declare, so the comparison has no provider

As written, an implementer of the "Comparison" bullet of 7.2 (line 903) has nothing to compare with. The roadmap's contracts also claim a library declaration that does not exist. The name appears in 7.2's *Needs:* (line 913), in Layer 7's Dependencies (line 926) and in the "From Tau Ceti" contracts (line 988). No declaration named `sMatrix` exists anywhere in the pinned Tau Ceti; I searched the whole library at the pin, which is the same pin on main and at this head.

The only declarations of that name are `TauCetiRoadmap.BraidedFusionAndModularData.sMatrix` and its `GeneralField` variant, in that roadmap's `Suggested.lean` on main. They are stated over `ℂ`, and over an algebraically closed field, for abelian finite semisimple categories with simple unit, not "over a field". BraidedFusionAndModularData also lists this roadmap as a supplier, in its contract "From PresentationsOfMonoidalCategories" ("F/R models supply examples and coordinate comparisons"). Repointing the citation to it would therefore close a cycle.

The smallest repair is to state the comparison against what the pin has. For example: "`S_ab` is the scalar of `TauCeti.leftTrace ((β_ a b).hom ≫ (β_ b a).hom)`, equally of `TauCeti.rightTrace`, under `End(𝟙) ≅ R`." That is what the Formula bullet already calls "the trace of the double braiding". Then drop `TauCeti.sMatrix` from the *Needs:* line, the Dependencies and the contracts. The identification with BraidedFusionAndModularData's matrix is then that roadmap's to state, citing 7.2, as its contract already anticipates.

## R02 (P2) — 7.1 builds on `TauCeti.leftPartialTrace` and `TauCeti.leftTrace_leftPartialTrace`, which the pin lacks; the identities they stand for are already there under other names

The "Partial traces of the braiding" bullet (lines 874–875) asks the implementer to "define the right partial trace as the mirror of `TauCeti.leftPartialTrace`" and prove its trace identity. It cites both names on its *Needs:* line (line 886) and in the contracts (line 988). Neither name exists in the pinned Tau Ceti. An implementer who searches for them finds nothing, and would then reprove what the library already has.

`TauCeti/CategoryTheory/Monoidal/Pivotal/Tensor.lean` proves `TauCeti.leftTrace_tensorObj` and `TauCeti.rightTrace_tensorObj`. Each says that the trace of `h : X ⊗ Y ⟶ X ⊗ Y` is the trace of its left (respectively right) partial trace, with the partial trace written out inline. The right one is exactly the "mirror … and prove" clause.

Applied to `β_{X,X}`, the inner expression of `rightTrace_tensorObj` is `θ_X` for the twist of `TauCeti.balancedOfBraidedPivotal`. The proof is to unfold its formula `θ_X = φ_X ≫ u_X⁻¹` (`Pivotal/Balanced.lean`) and move `φ_X` across the braiding by naturality. So the bullet can also say which partial trace is `θ_X`; at present it leaves that open ("one is `θ_X` and the other is …").

The smallest repair is to cite `TauCeti.leftTrace_tensorObj` and `TauCeti.rightTrace_tensorObj` in the bullet, its *Needs:* line and the contracts, and to drop the define-and-prove clause. Alternatively, keep the partial traces as this roadmap's own definitions, stated in prose, with those two theorems as their trace identities.

## C01 — The module docstring of `Suggested.lean` lists the statements not stated, layer by layer, and stops at Layer 6

The docstring's list of statements not stated (line 23) ends "on `Model P` (Layers 4 to 6)". The change adds the comparison of 4.8 and Layer 7, so a reader of the file cannot tell whether these were considered. Neither is in the file or in the list, and Layer 7 is also about `Model P`, with a spherical structure.

Would "(Layers 4 to 7), and the comparison of braided categories of 4.8" do? Alternatively, 1.5 and 4.6 are statable on the file's own `FSymbols` and `RSymbols` exactly as `PreFSymbols.pentagonAt_of_generators` is. Stating them would give the data half of 4.8 a Lean form.

## C02 — The overview's guide to the layers does not mention the comparison theorem the change is built around

Lines 58–59 still describe Layers 4 to 6 as braidings, the hexagon reduction, rigidity and pivotal structures. Nothing in the opening says that Layer 4 now proves that two braided categories are braided equivalent once their F-matrices with a generator in the third slot and their R-matrices on pairs of generators agree. A reader of the overview cold would miss the result the pull request is titled after. One clause in the layer guide would fix this; the splitting and path bases of 2.5–2.6 could go in the same clause.

## C03 — 4.7 cites no source and, unlike 1.5, 2.6, 4.6 and 4.8, does not say that its statements are the roadmap's own

A reader cannot tell where the classification of braid-reversing equivalences in 4.7 (line 708) comes from. It is a deduction from 4.3 applied to the data of 4.5. A sentence such as "The statements are this roadmap's own, deduced from 4.3 and 4.5", or a locator such as [EGNO] Definitions 8.1.4 and 8.1.7, would settle it.

## C04 — The description leaves out the supplier entries the change adds, and its list of unsourced sections is incomplete

The description says nothing of the new contract entries. These are Mathlib's `monoidalCategoryOp`, `reverseBraiding` and `AlgEquiv.eq_linearEquivConjAlgEquiv`, the four Tau Ceti names for Layer 7, and the new scope bullet that leaves modular identities to BraidedFusionAndModularData. A reader must know about supplier changes, and three of those Tau Ceti names are the subject of R01 and R02. The sentence "Sections 1.5, 2.6, 4.6 and 4.8 state results that the roadmap gives as its own" also omits 2.5, which says its comparison is the roadmap's own, and 4.7, which cites nothing.

A text that would be right is: "Sections 1.5, 2.5, 2.6, 4.6, 4.7 and 4.8 state results that the roadmap gives as its own. The change adds Mathlib's `monoidalCategoryOp`, `reverseBraiding` and `AlgEquiv.eq_linearEquivConjAlgEquiv`, and Tau Ceti's `balancedOfBraidedPivotal` and the trace identities of R02, to the supplier contracts, and leaves centralizers, nondegeneracy and the modular identities to BraidedFusionAndModularData."

## N01 — Three proposed names are in code font although `Suggested.lean` does not declare them

`FSymbols.ext_of_generators` and `FSymbols.ext_of_generators_first` (1.5, lines 322 and 324) and `RSymbols.ext_of_generators` (4.6, line 693) are in code font, yet the README itself says `Suggested.lean` does not state them. The README's own rule writes a proposed name in prose, as 1.4 already does for its first-slot analogue ("the first-slot analogue of …").

## N02 — The new locators are section-level where the sources number the statements

Each could name the numbered statement it uses:

- "[EGNO] §8.1" (line 650) could be Definition 8.1.4, (8.3), p. 195.
- "[EGNO] §§8.10 and 8.13" (line 864) could be Definition 8.10.1, (8.32), p. 216, and Proposition 8.13.8, (8.48), p. 225.
- "[Kitaev] §E.3" (line 864) could be eqs. (211), (213) and (216), pp. 82–83.

## Verified sound

Previous findings: the previous report on this folder (pull request #3307 at `7d84234`) had no finding, small correction or format note. Nothing carries over.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 third slot | `ℤ/2`, `G={1}` | blocks with third index 1: `F^{001},F^{011}` (unit, =1), `F^{101}_0` (triangle, =1), `F^{111}_1` free; pentagon forces it to `±1`, so `2` extends to none | True | none |
| 1.5 hypothesis `S(G)∪{u}=ι` | `(ℤ/2)²`, `G={(1,0)}`, `ω=(−1)^{a₂b₂c₂}` vs `1` | `S(G)∪{u}={(0,0),(1,0)}`; at `c=(1,0)`: `c₂=0`, both 1; at `(0,1)³`: `−1` vs `1` | Negative control valid | none |
| 1.5 proof (pentagon at `(A,B,w,v,E)`) | index check | `F^{pwv},F^{Atv},F^{Bwv}` third index `v`; `F^{ABw}` third `w`; unknown `F^{ABr}`, `r∈w⊗v`, isolated by invertible blocks | True | none |
| 2.5 splitting matrix | `Lˢ_x≫α≫R_{y'}` two ways | `G[x,y'] = F̄[y',x]`, so `G=F̄ᵀ`, `F=(G⁻¹)ᵀ`; `Cᵒᵖ` associator `α.inv.op` gives the same | True | none |
| 2.5 Fibonacci Check | `[[a,a],[1,−a]]`, `a=φ⁻¹` | square `= (a²+a)I = I`; contragredient `[[a,1],[a,−a]]`; `G_L=G_R=diag(φ,1)` gives `[[a,aφ],[φ⁻¹,−a]] = [[a,1],[a,−a]]` | True | none |
| 2.5 `ℤ/3` Check | `F^{abc}=ζ^{a[b+c≥3]}` | `∏_j F^{1j1} = ζ`, `∏_j F^{2j2} = ζ^4 = ζ`; contragredient gives `ζ⁻¹`; product gauge-invariant by reindexing `j` | True | none |
| 2.6 Two edges | `g ≫ L_x` expanded | `Σ_l F[x,(f,k',l)] F̄[(f,k,l),x']`; `ℤ/2`, `a=0,v=w=1`: 1×1 entry `1·1=1` | True | none |
| 2.6 path counts | Fibonacci, `−⊗τ` | adjacency `[[0,1],[1,1]]`; `(A^n)_{uu}` for `n=0..4`: `1,0,1,1,2` | True | none |
| 2.6 conjugate idempotents | two middle vertices, multiplicities 1 | edge changes give `diag(h₁,h₂)`; `diag(1,0)` fixed by them, `½[[1,1],[1,1]]` conjugate in `GL₂` only | True | none |
| 2.6 comparison on generating morphisms | right/left tensoring | "Last edges" gives `M(f)⊗I`; "First edges" gives blocks `M(S_b◁f)`, so agreement needed for all `a` | True | none |
| 2.6 towers | blocks `Mat_{p(c)}` | Skolem–Noether per block, commutant `⊕_b I⊗Mat_{N_bc}`, scalars absorbed; free `h` where `p_{m−1}(b)=0` | True | none |
| 4.5 reversal | `β^rev_{ab}=(β_{ba})⁻¹` | `R^{rev,ab}=(R^{ba})⁻¹`; reversal of gauged `= g^{ab}(R^{ba})⁻¹(g^{ba})⁻¹` | True | none |
| 4.5 splitting / `Cᵒᵖ` | `ψ_i≫β≫φ_{j'}` | `B[i,j']=R̄^{ab}[j',i]`; Mathlib `β^op_{X,Y}=(β_{Y,X}).op`, reversed hom `(β_{X,Y}).inv.op`; its R-symbols `(R^{ba})ᵀ` | True | none |
| 4.5 `A₄` Check | `g=[[1,1],[0,1]]`, `R=diag(1,−1)` | `gRg⁻¹ = [[1,−2],[0,−1]]`, square `I`, not symmetric | True | none |
| 4.5 `ℤ/3` Check | `F=1` | `ζ^{a(a+b)}`: `R(a,b+c)/(R(a,b)R(a,c)) = ζ^{−a²}≠1`; `ζ^{ab}` bicharacter; reverse `ζ^{−ab}` | True | none |
| 4.6 categories | unit, `⊗`, retract, biproduct | `β_{X,Y} = (X◁i)≫β_{X,Y'}≫(r▷X)`; hexagon gives `β_{X,Y⊗Z}` | True | none |
| 4.6 R-symbols Check | `(ℤ/2)²`, `(−1)^{a₁b₂}` | `(1,0),(1,0)`: 1; `(0,1),(0,1)`: 1; `(1,0),(0,1)`: `−1` | Negative control valid | none |
| 4.7 | `ℤ/5`, `ζ^{ab}`, `a↦2a` | relabelled `ζ^{9ab}=ζ^{−ab}` = reverse; `R^{11}`: `ζ` vs `ζ⁻¹`, gauge-invariant, so not braided; semion `i≠−i` | True | none |
| 4.7 index two | disjointness | braided and braid-reversing autoequivalence exists only if `β` symmetric | True | none |
| 4.8 | `ℤ/2`, `G={1}` | uses only `F^{111}_1`, `R^{11}_0`; four pairs gauge-invariant, pairwise distinct; conjugation sends `(−1,i)` to `(−1,−i)` | True | none |
| 7.1 trace on a product | completeness `Σφ≫ψ=𝟙` | `tr f = Σ_{c,i} M_c[i,i] tr(ψ_i≫φ_i) = Σ_c d_c tr M_c` | True | none |
| 7.1 double braiding | `β_ab≫β_ba≫φ_i` | `M_c = R̄^{ba}R̄^{ab}`; balancing gives `θ_cθ_a⁻¹θ_b⁻¹` | True | none |
| 7.1 twist, `ℤ/3` | `ζ^{ab}`, `d=1` | `θ_a=ζ^{−a²}`; `(1,1)`: `ζ^{−2}=ζ`, `θ_2θ_1⁻²=ζ²·ζ²=ζ`; with `R`: `ζ·ζ^{−2}=ζ²≠ζ` | True | none |
| 7.1 twist, Fibonacci | `R=(ζ⁻²,−ζ⁻¹)`, `d_τ=φ` | `θ_τφ = ζ²−φζ`; `φ(ζ³+ζ)=ζ²` since `φ(ζ²+1)=ζ`; `θ_τ=ζ³`; `R̄²=θ_cθ_τ⁻²` at both `c` | True | none |
| 7.1 reversal, ribbon | `ℤ/3` | reversed `θ_a=ζ^{a²}=θ_a⁻¹`; `θ_{−a}=ζ^{−a²}=θ_a` | True | none |
| 7.1 partial traces (R02) | `balancedOfBraidedPivotal` unfolded | `θ_X` = inner term of `TauCeti.rightTrace_tensorObj` at `β_{X,X}`; `TauCeti.leftPartialTrace` absent | Citation absent | R02 |
| 7.2 formula | `ℤ/3`, semion, `ℤ/2`, Fibonacci | `ζ^{−2ab}`; `[[1,1],[1,−1]]` with `θ_1=i`; all ones; `S_ττ=ζ⁴+ζ²φ=−1` | True | none |
| 7.2 `R` vs `R̄` Check | `ℤ/3` | `Σ R^{ba}R^{ab} = ζ^{2ab} = S_{a,−b}` | True | none |
| 7.2 comparison (R01) | pin search | no `sMatrix` in Tau Ceti; only BraidedFusionAndModularData (over `ℂ`), a consumer of this roadmap | Unowned | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | PivotalSpherical §3.3 | yes, main | yes | dual bases `IsSplitSimpleFamily.exists_homDual` give `ψ` |
| 2.6 | PivotalSpherical §3.3 | yes, main | yes | the isomorphism `⨁ (S_i ⟶ B) ⊗ (T ⟶ F.obj S_i) ≅ (T ⟶ F.obj B)`; the "dual form" follows in `Cᵒᵖ` |

- Downstream use: 4.8, 9 clauses: rings `R,R'`, `σ` → Mathlib; braided `C,D` with split families → 4.2, PivotalSpherical §3.3; same `ι,u,N` → 0.1; `G`, `S(G)` → 1.4; F-symbols → 2.2; images under `σ` → 0.2; R-symbols → 4.2; equality of all symbols → 1.5, 4.6; braided equivalence → 2.3, 4.1, 4.2, 1.3.
- Downstream use: twist formula of 7.1, 6 clauses: `P,X` → 0.1; involution → 5.2; spherical `t` → 6.3; `d_a` units → 6.2; `θ` → `TauCeti.balancedOfBraidedPivotal`; `tr β_{aa} = θ_a d_a` → `TauCeti.rightTrace_tensorObj` (cited under an absent name, R02).
- Source locators checked against the text: 4. EGNO Definition 8.1.4 (p. 195), Definition 8.10.1 (p. 216), Definition 8.13.2 and Proposition 8.13.8 (pp. 224–225); Kitaev (211), (213), (216) (pp. 82–83). Of the seeded sample, only 1.5, 4.6 and 4.8 fall in changed text, and they cite no source.
- Library declarations opened at the pins: Mathlib `reverseBraiding` (Monoidal/Braided/Basic.lean), the braiding on `Cᵒᵖ` (Monoidal/Braided/Opposite.lean), `monoidalCategoryOp` (Monoidal/Opposite.lean), `AlgEquiv.eq_linearEquivConjAlgEquiv` (LinearAlgebra/GeneralLinearGroup/AlgEquiv.lean). Tau Ceti: `balancedOfBraidedPivotal` (Pivotal/Balanced.lean), `leftTrace_tensorObj` and `rightTrace_tensorObj` (Pivotal/Tensor.lean), `ribbonCategory_of_sphericalCategory` (Pivotal/Ribbon/OfSpherical.lean). That last one assumes `Abelian`, so the ring statement of the Ribbon bullet is no duplicate. Absent: `leftPartialTrace`, `leftTrace_leftPartialTrace`, `sMatrix`.
- Duplication: the pinned Tau Ceti's FSymbols and Presentation modules have no contragredient, reversal or generator-uniqueness statement. No layer or item of the README at the merge base is removed or renumbered (0 headings removed).
- Automatic checks: the only failure is the form check on undeclared backticked names, which is real and is N01. Dependency check: `depcheck: 80 roadmaps, 291 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`.
- Lean: `Suggested.lean` is unchanged by the pull request and elaborates with five `sorry` warnings only.
- Fingerprints: 34 units are classified `editorial`. Each changed only through the overview's new layer-guide sentence, so what they require is unchanged; the classification is right. `metadata.toml` has `core = true`, which is right for this subject.
- Filed text: none found.

Overlap check: read OcneanuRigidity (main and its open revision), PivotalSpherical (main §3.3 and its three open revisions), BraidedFusionAndModularData (main and its open revision). The S-matrix of a braided spherical fusion category is owned by BraidedFusionAndModularData (1.1, 3.3); its coordinate formula on a model is owned here, as that roadmap's supplier contract delegates. The ribbon twist of semisimple spherical categories is owned by Tau Ceti and PivotalSpherical. Nothing else is shared. The open revision of this roadmap that adds 3.5–3.8 conflicts textually but adds no id this pull request adds; the description states that whichever merges second rebases.

Source independence: changed passages only; 7 passages compared with 2 sources (EGNO Definitions 8.1.4, 8.10.1, Remark 8.13.3, Proposition 8.13.8; Kitaev (211), (213), (216)), sharing nothing beyond forced formulas; largest share Kitaev, 18 of 31 bracketed citations; Layer 7 is added, so contents were compared with Kitaev's Appendix E (E.1–E.7): independent, since the layers run data, model, extraction, gauge, braiding, rigidity, pivotal, twist, against Kitaev's fusion, duality, braiding, Verlinde, modularity, gauge, categories.

Research link: Layer 7 gives the twist and S-matrix of a model through its F- and R-symbols (Kitaev 2006, (211), (216), (223); EGNO 2015, Proposition 8.13.8). These are the inputs of BraidedFusionAndModularData's modular identities. 4.8 is the recognition step by which a category is identified from generator data, as in Tuba–Wenzl 2005. Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006); EGNO, AMS Mathematical Surveys and Monographs 205 (2015); and the generator recognition of Tuba–Wenzl, J. reine angew. Math. 581 (2005). Venues verified on the arXiv abstract pages and EGNO's AMS notice; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
