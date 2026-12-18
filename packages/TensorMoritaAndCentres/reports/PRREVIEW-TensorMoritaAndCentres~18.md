# Review of TensorMoritaAndCentres (pull request #6631 at 7222026)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 647 changed lines since `5ef5b07`. The five findings of the previous review are repaired at this head: the opposite-dual of 4.2 now uses the duals of EGNO Remark 7.1.5, sections 0.3 and 2.3 take the finite Eilenberg–Watts theorem and the unit blocks from FiniteTensorAndExactModuleCategories, 4.5 no longer plans the pointed classification or cites its consumer, and 4.1 constructs the multitensor Deligne product it acts by. Every added or changed passage was checked again against EGNO at its locators, the suppliers and the pinned libraries, and no finding remains: accepted, with six small corrections and two format notes, none blocking. One fact is left for the human reviewers: sections 2.3 and 4.3 rest on a section that only the open revision of FiniteTensorAndExactModuleCategories defines.

## C01 — Section 0.3 still calls an Eilenberg–Watts comparison "Tau Ceti native", and the pinned Tau Ceti has none

The three declaration names are gone, but the *Needs* line of 0.3 (lines 144–146) still lists "Tau Ceti native preadditive module/bimodule tensor, Yoneda and Eilenberg–Watts comparisons", and the body says twice "Integrate the preadditive-module Eilenberg–Watts …" (lines 126–131). At the pin `TauCeti/CategoryTheory/Preadditive/ModCat/Bimod/` has `Assoc`, `Basic`, `Hom`, `Lift`, `Submodule`, `Tensor` and `Tor`, and no file of the pinned Tau Ceti mentions Eilenberg–Watts, so an implementer who looks for the comparison to "integrate" finds only the bimodule tensor. The sentence "Construct the complete comparison and inverse tensor maps where the module/bimodule APIs do not already provide them" is the true one. Smallest change: in the *Needs* line keep "Tau Ceti preadditive module/bimodule tensor" as native and say that the preadditive-module Eilenberg–Watts comparison is constructed in this section.

## C02 — Three sentences say of ConcreteFusionCategories what its text on main does not say

In 4.4 (lines 617–619): "The general exact classification is owned by ConcreteFusionCategories". That roadmap works over characteristic zero with finite semisimple categories (its Conventions) and classifies indecomposable semisimple module categories; the classification of indecomposable exact `Rep_k(G)`-module categories in every characteristic (EGNO Corollary 7.12.20), which the surrounding paragraph is about, is stated by no roadmap. In the contracts (lines 779–781): "That roadmap consumes the Morita, block and action results here" and "Its §3.3 uses §4.6's general finite-tensor fibre-functor correspondence"; ConcreteFusionCategories cites TensorMoritaAndCentres §§0.1–0.2 and 2.2–3.2 only, and its §3.3 does not cite §4.6.

Text that would be right: in 4.4, "the semisimple classification in characteristic zero is owned by ConcreteFusionCategories; the exact classification of EGNO Corollary 7.12.20 in general characteristic is outside this roadmap"; in the contracts, "consumes §§0.1–0.2 and 2.2–3.2 here" and "its §3.3 states the fusion case of the correspondence of §4.6".

## C03 — The contract for InductionRestriction credits §§7.2–7.3 with tensor-product and restriction theorems those sections do not state

Lines 767–768 and the *Needs* line of 4.4 (lines 624–626) say that InductionRestriction §§7.2–7.3 supply "tensor-product and restriction/inflation theorems". Those sections state the factor-set dictionary, the Schur-multiplier class and the twisted group algebra; neither mentions a tensor product or a restriction of projective representations. What 4.4 uses is the pinned `TauCeti.IsProjectiveRep.tensorProduct` and `TauCeti.IsProjectiveRep.comp` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/Basic.lean`), which its body already names. Say so: §§7.2–7.3 for the factor-set and twisted-algebra dictionary, the two Tau Ceti declarations for tensor product and restriction.

## C04 — Section 4.5 no longer names the category that acts

After the rewrite the section speaks of "the action", "scalar module associators" and "the module pentagon" on "the semisimple category with simple labels X" (lines 638–649) without saying whose module category this is; `Vec_G` occurs nowhere in it. The pentagon displayed is the one for the untwisted pointed category (with a 3-cocycle ω it acquires a factor), so the reader needs the acting category to check it. One clause repairs it: "a module category over the untwisted pointed category `Vec_G` (ω=1)".

## C05 — EGNO Proposition 4.6.1 already states the multitensor case, on p. 73

Section 4.1 calls its construction "the multitensor extension of [EGNO] Proposition 4.6.1" and cites "pp. 73–74". The proposition is stated for multiring categories and says the product is multitensor when both factors are (EGNO line 3959–3977; Corollary 4.6.2 repeats it), all on printed p. 73. What 4.1 extends is the finite-tensor case of FiniteTensorAndExactModuleCategories §0.4, as its next sentence says. Text that would be right: "This is the multitensor case of [EGNO] Proposition 4.6.1, p. 73".

## C06 — The description does not say that the pull request also changes FusionExtensionsAndBrauerPicard

The description speaks only of TensorMoritaAndCentres and its suppliers. The pull request also changes `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/README.md` (16 lines): §0.3 there now takes the two induction functors from TensorMoritaAndCentres §1.3 instead of defining them, and three *Needs* lines and the contract are narrowed to sections. One sentence saying so would be right.

## N01 — A repeated sentence and four over-long lines in 0.3 and 4.4

"Integrate the preadditive-module Eilenberg–Watts comparison … specialize to the one-object preadditive category" is said twice in a row (lines 126–131). Lines 97–99, 143 and 621 run far past the wrap of the rest of the file.

## N02 — The [EGNO] entry of the References lists Exercise 7.4.11, which no section cites now, and lacks Proposition 4.6.1, Exercise 7.4.8 and Example 7.4.13

## Previous findings

The previous review (of `82b64ea`) had five findings, five small corrections and two format notes. At this head:

- R01 (opposite-dual of 4.2 uses the wrong duals) — repaired: "`d⊲m^op=(m⊳D_post(d))^op` and `m^op⊳c=(D_pre(c)⊲m)^op`", with `D_post(X)` fixed by `X⊗D_post(X)→𝟙`; this is `M⊗*X` and `X*⊗N` of Remark 7.1.5, and the reversed comparisons and commuting constraint are exchanged with it.
- R02 (0.3 states finite Eilenberg–Watts again) — repaired: "consume the finite Eilenberg–Watts equivalence of FiniteTensorAndExactModuleCategories §0.3, specialized to B=A"; the *Needs* line cites it.
- R03 (4.5 plans the pointed classification and cites its consumer) — repaired: "it does not classify indecomposable module categories or recover their stabilizers"; the *Needs* line cites CohomologyOfGroups §§1.4, 6.1 only.
- R04 (2.3 proves the unit blocks again) — repaired: "consume the unit-block construction of FiniteTensorAndExactModuleCategories §0.6"; the *Needs* line has §§0.5–0.6.
- R05 (4.1 acts by a multitensor product nobody constructs) — repaired: "first construct the componentwise monoidal structure and rigid duals on the finite Deligne product `C⊠C^rev`"; the wording of the citation is C05.
- C01 (owner of the fibre-functor correspondence) — repaired in the scope paragraph; the matching contract sentence is in C02.
- C02 (two sorried theorems hold by `rfl`) — repaired: both are proved by `rfl`, and the README and the module docstring call them convention checks.
- C03 (three names not at the pin) — partly: the names are gone, the word "native" stays (C01).
- C04 (description) — repaired but for the second folder (C06).
- C05 (2.3 omits §3.1) — repaired: "3.1 for the dual FP-dimension equality"; 3.1 needs Layer 0, §§1.1–1.2, 2.1–2.2, so no cycle.
- N01 (contracts lack three roadmaps) — repaired; N02 (namespaces, docstring wording, Lean names absent from the README) — repaired.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.3 finite equivalence taken from the supplier, monoidal for `F∘G` | `A=k`; `A=k²`, bimodules `E₁₂,E₂₁`; `A=k[ε]/(ε²)` | supplier: `A-mod→B-mod` right exact iff `V⊗_A−`, `V=F(A)`; `B=A` gives the claim; `E₁₂⊗E₂₁=E₁₁≠E₂₂=E₂₁⊗E₁₂` | true; one owner | C01, N01 |
| 2.3 blocks taken from §0.6; `E_ij` exact `E_ii`–`E_jj` bimodule; `E_jj^rev≃(E_ii)*_(E_ij)` | `Mat_n(Vec)`; `Vec⊕Vec` | `(i,j)(k,l)=δ_jk(i,l)`, blocks `Vec`, dual of a column `Vec`; decomposable case excluded by "indecomposable" | true; EGNO Prop. 7.17.5 | none |
| 2.3 exchange for tensor `C,D`, `M` indecomposable over `C` | `Rep(G)→Vec`; route inputs | EGNO proof opens with `FPdim(C*_M)=FPdim(C)` (Cor. 7.16.7) = §3.1, now in *Needs*; Cor. 6.3.5–6.3.6 as cited | true; Theorem 7.17.4 | none |
| 2.4 general multitensor exchange | `Vec→Vec⊕Vec` on `M=Vec⊕Vec` | dual is `Vec⊕Vec→Mat₂(Vec)`: fully faithful, image misses off-diagonal blocks, not dominant | consistent; text unchanged since the last review | none |
| 1.3 `α⁺, α⁻` | component maps against (8.20) | `m⁻¹`, then `c_{X,Y}` or `c_{Y,X}⁻¹`, then `m`: the source's `H⁻` has `c⁻¹_{Y,X}` | agrees with EGNO (8.20), Prop. 8.7.1 | none |
| 3.4 Lagrange | `Vec_H⊂Vec_G`; `Vec⊂Fib` | `[G:H]`; `(5+√5)/2`, root of `x²−5x+5` | true; Theorem 7.17.6, Cor. 6.2.2 | none |
| 4.1 monoidal `C⊠C^rev` for multitensor `C`, action `(X⊠Y)⊲Z=(X⊗Z)⊗Y` | `C=Vec⊕Vec`; pointed labels | unit `𝟙⊠𝟙` has 2·2=4 simple summands; `(xx',y'y)·z=xx'zy'y=(x,y)·((x',y')·z)` | true; Prop. 4.6.1 states the multitensor case | C05 |
| 4.2 opposite-dual | evaluation directions; associativity; pointed labels | `D_post=*X` (EGNO right dual, Mathlib `leftDual`), `D_pre=X*`; `d⊲(d'⊲m)=(m⊳*d')⊳*d=m⊳*(d⊗d')`; pointed `c⁻¹md⁻¹` | equals Remark 7.1.5 | none (R01 repaired) |
| 4.3 block actions | `Mat_n(Vec)`; `Vec⊕Vec` | wrong unit `(k,k)`, `k≠i`, kills block `(i,j)`; cross blocks zero | true; needs §0.6 of the open revision | none |
| 4.4 ownership sentence | ConcreteFusionCategories conventions | supplier: characteristic 0, semisimple; Cor. 7.12.20: all exact modules, any characteristic | sentence too wide | C02 |
| 4.5 pentagon `Ψ(gh,t,b)Ψ(g,h,b)=Ψ(g,ht,b)Ψ(h,t,g⁻¹b)` | `b=ghtz` in `m(g,h,tz)m(gh,t,z)=m(h,t,z)m(g,ht,z)` | `m(g,h,tz)=Ψ(g,h,b)`, `m(gh,t,z)=Ψ(gh,t,b)`, `m(h,t,z)=Ψ(h,t,g⁻¹b)`, `m(g,ht,z)=Ψ(g,ht,b)` | true for ω=1 | C04 |
| 4.5 reconstruction from `ψ` | `x=a(g,htc)`, `y=a(h,tc)`, `z=a(t,c)`; `b=L`; `L=1` | `ψ(xy,z)ψ(x,y)=ψ(x,yz)ψ(y,z)`; `a(l,L)=l` gives `Ψ(l,l',L)=ψ(l,l')`; `H²(1,kˣ)=0` | cocycle, restricts to `ψ` | none |
| 4.6 actions on `Vec` ↔ fibre functors | `C=Vec`; `C=Rep_k(G)` | tensorator `F(X)⊗F(Y)→X⊲(Y⊲k)→(X⊗Y)⊲k`; `Fun_{Rep G}(Vec,Vec)` has `|G|` simples, `End_re(Vec)` one | true; text unchanged since the last review | C02 (contract sentence) |
| Lean `sourceEndTensor_obj`, `sourceEndTensorHom_app` | elaboration | `(mop F ⊗ mop G).unmop.obj X = F.obj (G.obj X)`; `α.app (G X) ≫ F'.map (β.app X)`; both by `rfl` | proved, no `sorry` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes: right exact iff `V⊗_A−`, `V=F(A)`, presentations, transformations | |
| 1.3 | FiniteTensorAndExactModuleCategories §§1.1, 2.2 | yes | yes | |
| 2.3 | FiniteTensorAndExactModuleCategories §§0.1, 0.3, 0.5, 2.1–2.2, 3.2 | yes | yes | |
| 2.3 | FiniteTensorAndExactModuleCategories §0.6 | only at the head of its open revision, named in the description as merging first | yes: unit summands, orthogonality, idempotents, `C_ij`, products, `C_ii` tensor, nonvanishing criterion | not on main |
| 2.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.3, 2.1–2.2, 3.1–3.2 | yes | yes | |
| 3.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5, 2.1, 3.2 | yes | yes | |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.2, 0.4, 1.1 | yes | yes: §0.4 for the underlying product and universal property only; the multitensor structure is now a target of 4.1 | |
| 4.2 | FiniteTensorAndExactModuleCategories §§0.2, 1.1 | yes | yes | |
| 4.3 | FiniteTensorAndExactModuleCategories §§0.2, 1.1 | yes | yes | |
| 4.3 | FiniteTensorAndExactModuleCategories §0.6 | open revision only, as above | yes | not on main |
| 4.4 | FiniteTensorAndExactModuleCategories §§1.1, 2.1 | yes | yes | |
| 4.4 | InductionRestriction §§7.2–7.3 | yes | the dictionary yes; tensor product and restriction no (pinned Tau Ceti declarations give them) | C03 |
| 4.5 | CohomologyOfGroups §§1.4, 6.1 | yes | yes: Shapiro for `H ≤ G`; normalized cochains | |
| 4.6 | FiniteTensorAndExactModuleCategories §§0.2, 1.1 | yes | yes | |

- Source locators checked against the text this round: 17 in EGNO (Propositions 4.6.1, 7.17.5, 8.7.1, Corollaries 4.6.2, 6.2.2, 6.3.5–6.3.6, 7.12.20, Remark 7.1.5, Examples 7.4.2, 7.4.5, 7.4.10, Exercises 7.4.4, 7.4.11, Remarks 7.4.12, 8.7.2, Definitions 7.17.1, 7.17.3, Theorems 7.17.4, 7.17.6, equation (8.20)); printed pages 73, 137, 158 read from the running heads. EGNO line 3959–3980, 6258, 6403–6409, 6671–6678, 6847–6860, 6889–6924, 7935–7937, 8529–8581, 10390–10400.
- Seeded sample: 1.3, 2.3, 2.4, 3.4, 4.1, 4.2, 4.3 and 4.5 fall in the change and were checked; 0.1, 1.2, 2.1, 2.2, 3.1, 3.2, 3.3 are untouched text the change does not affect (2.3 now needs 3.1, whose dimension statement was read).
- Library declarations opened at the pin: `CategoryTheory.MonoidalCategory.selfLeftAction` (`Mathlib/CategoryTheory/Monoidal/Action/Basic.lean`), `…MonoidalLeftAction.curriedActionMop`, `curriedActionMopMonoidal`, `actionOfMonoidalFunctorToEndofunctorMop` (`Mathlib/CategoryTheory/Monoidal/Action/End.lean`), `leftDualTensorIso`, `rightDualTensorIso` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`), `TauCeti.IsProjectiveRep.tensorProduct`, `.comp` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/Basic.lean`). Absent at the pin: any Eilenberg–Watts declaration in Tau Ceti (C01).
- Record against the merge base: no layer, section or item removed or retitled; sixteen headings added (0.3, 1.3, 2.3, 2.4, 3.4, Layer 4 with 4.1–4.6, three contract subsections, one section on the Lean checks).
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with no warning and no `sorry`; the seven elaborated types match the README (the acting category of `finiteVectorAction` is `FGModuleCat k`, the target `ModuleCat k`); no declaration lost a binder. The module docstring names the headlines of 1.2, 2.2, 1.3, 2.3–2.4, 3.3 and 3.4 as not statable and why. Nothing changes outside the two folders of the pull request.
- Overlap check: read FiniteTensorAndExactModuleCategories (main and its open revision), ConcreteFusionCategories (main), FusionExtensionsAndBrauerPicard (this pull request); finite Eilenberg–Watts: owner FiniteTensorAndExactModuleCategories §0.3, cited; unit blocks: owner FiniteTensorAndExactModuleCategories §0.6 of the open revision, cited; pointed module classification: owner ConcreteFusionCategories §1.2, not stated here; fibre functors and rank-one modules: general statement here (4.6), fusion case ConcreteFusionCategories §3.3; induction functors: owner here (1.3), consumed by FusionExtensionsAndBrauerPicard §0.3. The other open pull request that changes this roadmap touches only its metadata and merges cleanly.
- Downstream use: FusionExtensionsAndBrauerPicard §0.3 (the two induction functors of a braided action), 4 clauses: braided finite tensor `C` → Mathlib `BraidedCategory` with the conventions of FiniteTensorAndExactModuleCategories; nonzero exact module `M` → FiniteTensorAndExactModuleCategories §2.1; `Fun_C(M,M)` monoidal → §1.1 here; `α⁺, α⁻` with tensorators → §1.3 here.

Source independence: 5 passages compared with 1 source (changed passages only: 4.1 with the proof of Proposition 4.6.1, 4.2 with Remark 7.1.5, 4.5 with Example 7.4.10, 2.3 with the text before Proposition 7.17.5, 4.4 with Corollary 7.12.20), none shared; largest share EGNO, 29 of 39 source mentions; contents not compared again: the change since the last review adds, removes and reorders no layer, and that review found Layer 4 independent of EGNO §7.4.

Research link: Sections 2.3, 2.4 and 3.4 are the duality and Lagrange theorems of Etingof–Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §7.17; 1.3 is the α-induction of §8.7 there, used for Picard groups of braided categories; Layer 4 is the standard stock of module categories of §7.4. Rests on the README's sources and EGNO's notes to Chapters 7 and 8.

Scope: mainstream mathematics — every added section is stated in Etingof, Gelaki, Nikshych, Ostrik, *Tensor Categories*, Mathematical Surveys and Monographs 205, American Mathematical Society, 2015 (publisher read from the text's own page footers); no source is the pull request author's.

## Not verifiable

- The general multitensor exchange of 2.4: EGNO asserts it without proof (before Definition 7.17.3); the text is unchanged and only its Check was recomputed.
- [DSPS], [CSZ] and [OU] are cited only by untouched sections and were not opened.
- The description's statements about a later Lean toolchain, the axioms of the two proofs and the count of unresolved section references: only the elaboration at the pin was run.

## Source issues

- **Misprint** in EGNO at Exercise 7.4.11, p. 137: the source says the conjugated cocycle is `ψ(gxg⁻¹,gyg⁻¹)` for `x,y` in `L`, to be compared on `L′=gLg⁻¹`; it should be `ψ(g⁻¹xg,g⁻¹yg)` for `x,y` in `L′`; affects nothing.
- **Misprint** in EGNO at the proof of Theorem 7.17.4, p. 171: the source says the two dimension comparisons follow from Propositions 6.3.5 and 6.3.6; it should be Corollaries 6.3.5 and 6.3.6, as those statements are labelled; affects nothing.

## For the human reviewers

- Sections 2.3 and 4.3 cite FiniteTensorAndExactModuleCategories §0.6, which exists only at the head of that roadmap's open revision (`TauCetiRoadmap/TensorMoritaAndCentres/README.md`, lines 277, 294, 580); the description declares that revision as merging first.
- Layer 4 is a layer of examples whose sections 4.1–4.5 take up EGNO Examples 7.4.2, 7.4.4, 7.4.5, 7.4.9, 7.4.10 in that order (lines 471–678); the headline targets of Layers 0–3 do not use it.
