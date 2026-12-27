# Review of StabilityScatteringDiagrams (pull request #9238 at 6c5ee78)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired, and the repairs are correct. The quantum integer is now the pinned library's, the basis of K₀ is cited from TriangulatedGenerationAndDecompositionsDictionary §3.1, and the motivic Hall algebra and quiver flag stacks are cited from DonaldsonThomasTheoryDictionary §§4.2, 6.1 and 6.2 with the order of factors stated (I checked `f ∗ g = g ⋅ f` on the quiver 1 → 2). There is one small correction and one format note, neither blocking. One point remains for a human: the only source of §3.4 is an unrefereed manuscript.

## C01 — In §2.2, "the flags of §4.2" means DonaldsonThomasTheoryDictionary §4.2, but reads as this roadmap's §4.2

In the first paragraph of §2.2 (line 109), "For quivers take the opposite of its §6.2 product on the flags of §4.2": the possessive covers §6.2, and the bare §4.2 after it is, by the roadmap's own usage, its §4.2, the independent quantum completion, which has no flags. The `*Needs:*` line of §2.2 is unambiguous, so no dependency is affected.

Write "on the flag stacks of DonaldsonThomasTheoryDictionary §4.2".

## N01 — The route of §5.3 uses `TauCeti.laurentQuantumInteger_natCast_eq_sum` (line 373), which the `*Needs:*` line of §5.3 does not list beside the other three declarations; the supplier contracts do list it.

## Previous findings

- R01 — repaired: `quantumInt` and `quantumInt_one` are gone; `monomial_commutator` is stated with `TauCeti.laurentEval y (TauCeti.laurentQuantumInteger (β a b))`; §5.3 and "From Tau Ceti" cite the declarations, which exist at the pin with the stated content.
- R02 — repaired: §1.1 uses "the basis isomorphism from TriangulatedGenerationAndDecompositionsDictionary §3.1(iv)" and the cones of §3.1(ii)–(iii); its `*Needs:*` line, the supplier contracts and the description name the roadmap.
- R03 — repaired: §2.2 uses `K(St/𝔐)` of DonaldsonThomasTheoryDictionary §6.1 and "the opposite of its §6.2 product", with `f ∗ g = g ⋅ f`; §2.3 uses the stacks of its §4.2; scope and contracts name it. See C01 for one pointer.
- C01 — repaired: the four theorems' docstrings now say they check a convention ("Check the quotient-first Euler twist on one extension correspondence (§3.1a)").
- C02 — repaired: §1.4 says "the shift by [1] of the tilt of BridgelandStability §7.1, namely `⟨F[1], T⟩`", which is the heart that section calls `A♯`.
- C03 — repaired: §4.2 cites DM §7.1 before (93); §1.3 no longer cites MAI §5.2; §3.1a cites BRI Theorem 11.1, §4.3 DM Definition 7.3 and BRI Theorem 1.5 with §11.5, §6.3 MAI Remark 2.20(4). Each read at its locator.
- C04 — repaired: the `*Needs:*` line of §2.1 is "BridgelandStability §2.1, ScatteringDiagrams §0.1".
- N01 — repaired: no formula with `_{…}` or `^{…}` is left outside a code span.
- N02 — repaired: all seven Lean names appear in the README (§§1.3, 3.1a, 4.5, 5.3) and every declaration has a docstring.
- N03 — repaired: the module docstring names the categorical Hall algebra, the weight on stack classes, the outgoing completion and the moduli groupoids as what is missing.
- Question on §4.5 — answered: the README now fixes `{sᵢ,sⱼ}=Bᵢⱼ=βᵢⱼ`; with MOU §4.1.3 (`μ⁻ₖ(s)ᵢ = sᵢ+[Bᵢₖ]₊sₖ`) and MOU's half-space `m(sₖ)<0`, `m=−θ`, this gives the positive θ chart and `e₁+e₂`, as §1.4 does.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 exceptional coordinates (now cited) | one object and its shift; `(P₂,P₁)` for 1 → 2; order of vanishing | supplier (iv): inverse `Σ(−1)ᵐ dim Hom(ΣᵐE,−)`, shift gives −1; Euler matrix `[[1,1],[0,1]]`; both texts kill Hom from later to earlier | agrees with the supplier and with the Check | none |
| 1.1 fullness | thick generation against the supplier's `tri⟨…⟩=T` | supplier (iii): equal when T is Hom-finite over k, which finite total Ext gives | hypotheses cover the use | none |
| 1.4 reflected heart | `F=0`; `F=add Sₖ` at a sink; two arrows 1 → 2 | `A♯=A`; `Sₖ[1]∈F[1]`, `Hom(Uᵢ,Sₖ)=0` so `Uᵢ∈T`; `(T,F)` is a torsion pair (image of incoming sum); classes (1,2), (0,−1) | `⟨F[1],T⟩` is BridgelandStability §7.1's `A♯` | none |
| 2.2 convolution, opposite product | 1 → 2, simples | supplier: `δ_(S₂)⋅δ_(S₁)` is the whole (1,1) stack, `δ_(S₁)⋅δ_(S₂)` the split point; here `S₁∗S₂` counts the identity arrow once, `S₂∗S₁` zero times | `f∗g=g⋅f` | C01 |
| 2.3 quiver strata (stacks now cited) | one vertex; base field | supplier §4.2: `𝔐_d=[Rep_d/G_d]`, `𝔐_(1,1)=BB`; its §6.1 needs K algebraically closed of characteristic 0, here ℂ | covers the use | none |
| 4.5 MOU identification | 1 → 2, k=2 | `B₁₂=β₁₂=1`; `μ⁻₂(s)₁=s₁+[1]₊s₂`; §1.4: `ε₁₂=β₂₁=−1`, `e₁+[1]₊e₂`; `m(sₖ)<0` iff `θₖ>0` | consistent | none |
| 5.3 `[m]ᵧ` | m=3, −3, 0; y=1 | exponents `2j+1−n`: −2, 0, 2, value 3 at 1; `h[−3]=y⁻³−y³`, so −[3]; `[0]=0` | Check of §5.3 holds | N01 |
| `monomial_commutator` | either sign of `β(a,b)`; scratch proof | both sides `(yᵐ−y⁻ᵐ)X^(a+b)` with `m=β(a,b)`; closed by rewriting with the library's two lemmas and `IsAlt` | true | none |
| new locators (3.1a, 4.2, 4.3, 6.3) | read at the text | BRI Thm 11.1: Poisson integration map `[X→M_d]↦e(X)x^d`; BRI §11.5: self-stable objects, genteel; DM Def. 7.3: genteel by incoming walls; MAI Remark 2.20(4): universal family for primitive d | each supports its "compare" | none |

The rows of the previous review, of `462871f`, stand for the untouched statements.

- Source locators read at the text this round: 7 in 4 sources (BRI Theorems 1.5 and 11.1, §11.5; DM §7.1 before (93), Definition 7.3; MAI Remark 2.20(4); MOU §§3.3.1, 4.1.3 with the half-spaces before Theorem 4.19).
- Library declarations opened at the pin: `TauCeti.laurentQuantumInteger`, `TauCeti.laurentEval_one_laurentQuantumInteger`, `TauCeti.sub_inv_mul_laurentEval_laurentQuantumInteger`, `TauCeti.laurentQuantumInteger_natCast_eq_sum` (`TauCeti/QuantumGroups/QuantumInteger/Laurent/Basic.lean`); `TauCeti.QuantumTorus.monomial_mul_monomial` (`TauCeti/Algebra/QuantumTorus/Basic.lean`).
- Cross-roadmap citations of the changed sections resolved: table below; the two open roadmaps read at the heads of the pull requests that add them, both earlier in the merge order.
- Automatic checks: dependency check, 0 problems with the merge order given; section check, 0 findings; no supplier gap; elaboration of `Suggested.lean`, four `sorry` warnings and nothing else; elaborated types compared with the README, no binder lost. No file outside the folder changes.
- Pull request text: title and description agree with this head (two dependencies named, four `sorry` statements, the pinned Laurent quantum integer).
- Overlap check: read DonaldsonThomasTheoryDictionary and TriangulatedGenerationAndDecompositionsDictionary at their open heads this round (QuiverRepresentations and CountingBundlesAndHallAlgebrasOfCurves as read for the previous review; the change touches nothing they share); shared: K₀ basis of a full exceptional collection (owner TriangulatedGenerationAndDecompositionsDictionary, now cited), motivic Hall algebra and quiver flag stacks (owner DonaldsonThomasTheoryDictionary, now cited).
- Filed text: none found.
- Source independence: changed passages only; 6 passages compared with 4 sources, none shared; largest share DM and MOU as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 2–4 give Bridgeland's Hall algebra scattering diagram and its comparison with the cluster diagram (Bridgeland 2017, Theorems 6.5 and 1.5) and Mou's mutation of stability diagrams (2019 preprint); Layer 5 the logarithmic invariants of Davison–Mandel (2021); rests on the sources read.

Scope: mainstream mathematics — Bridgeland, Algebraic Geometry 4 (2017) 523–561, and Davison–Mandel, Invent. Math. 226 (2021) 725–843, carry the headline targets; venues verified from the arXiv record's note on the published version, a bibliography I read, and the publisher's listing.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | TriangulatedGenerationAndDecompositionsDictionary §3.1 | yes, open head | yes | (ii)–(iv): cones, K₀ basis; End a division ring, here k |
| 1.1 | GrothendieckEulerForms §2.4 | yes, on main | yes | triangulated K₀ |
| 1.4 | RepresentationTheory/QuiverRepresentations §§1.1, 4.1, 4.2 | yes, on main | yes | as in the previous review |
| 1.4 | EtaleDualityAndPerverseSheaves §2.3 | yes, on main | yes | torsion theories and the tilt |
| 1.4 | BridgelandStability §7.1 | yes, on main | yes | defines `A♯` with torsion theory `(F[1],T)` |
| 1.4 | ClusterAlgebras §§3.1, 3.2 | yes, on main | yes | as in the previous review |
| 2.1 | BridgelandStability §2.1 | yes, on main | yes | stability functions on abelian categories |
| 2.1 | ScatteringDiagrams §0.1 | yes, on main | yes | positive degree data |
| 2.2 | DonaldsonThomasTheoryDictionary §4.2 | yes, open head | yes | representation and flag stacks, maps (sub, quotient) and middle |
| 2.2 | DonaldsonThomasTheoryDictionary §6.1 | yes, open head | yes | `K(St/F)`, ℚ-coefficients |
| 2.2 | DonaldsonThomasTheoryDictionary §6.2 | yes, open head | yes | product with the subobject first; quivers with relations |
| 2.2 | SchemeAndStackFoundations §§1.18, 1.19, 1.20, 1.21 | yes, on main | yes | as in the previous review |
| 2.2 | ScatteringDiagrams §§0.2, 0.3, 0.4, 0.5 | yes, on main | yes | as in the previous review |
| 2.3 | RepresentationTheory/QuiverRepresentations §1.1 | yes, on main | yes | as in the previous review |
| 2.3 | DonaldsonThomasTheoryDictionary §§4.2, 6.1, 6.2 | yes, open head | yes | as for 2.2 |
| 2.3 | SchemeAndStackFoundations §§1.1, 1.21, 2.6 | yes, on main | yes | as in the previous review |
| 2.3 | AlgebraicModuliForArithmeticGeometry §§1.3, 1.7 | yes, on main | yes | as in the previous review |
| 5.3 | ScatteringDiagrams §§0.2, 0.6, 4.2, 4.3 | yes, on main | yes | as in the previous review |
| 1.3 | BridgelandStability §§1.1, 3.3, 8.2 | yes, on main | yes | heading resolved again on main; statement as in the previous review: bounded t-structures and hearts, Jordan–Hölder multiplicities, simple-class basis of a finite-length heart |
| 1.3 | ClusterAlgebras §§1.5, 3.1, 3.2 | yes, on main | yes | heading resolved again on main; statement as in the previous review: quantum frames; signed mutation `eᵢ+[±εᵢₖ]₊eₖ`; `B̃ᵢₖ=εₖᵢ` |
| 1.3 | RepresentationTheory/QuiverRepresentations §§3.3, 4.1 | yes, on main | yes | heading resolved again on main; statement as in the previous review: Cartan and Euler matrices; standard resolution, cycles allowed |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§4.7, 5.1, 5.2 | yes, on main | yes | heading resolved again on main; statement as in the previous review: strictness; `f_!`, external product, Tate twists; weight bounds |
| 3.1 | SchemeAndStackFoundations §§1.1, 1.5, 1.6, 1.18, 1.19, 1.20, 1.21 | yes, on main | yes | heading resolved again on main; statement as in the previous review: descent, étale equivalence relations and quotients, algebraic stacks, inertia, quotient stacks |
| 3.1 | StackPointsAndResidualGerbes §§0.5, 2.2, 2.6 | yes, on main | yes | heading resolved again on main; statement as in the previous review: reduced closed substack; gerbe with a section; dense open gerbe |
| 3.1a | ScatteringDiagrams §§0.5, 0.6, 0.7, 0.8, 2.4 | yes, on main | yes | heading resolved again on main; statement as in the previous review: completed groups, coefficient actions, limits, homogeneous correspondences, change of coefficients |
| 3.1a | CountingBundlesAndHallAlgebrasOfCurves §2.1 | yes, on main | yes | heading resolved again on main; statement as in the previous review: homotopy-fibre mass formula |
| 3.2 | RepresentationTheory/QuiverRepresentations §§1.1, 4.1 | yes, on main | yes | heading resolved again on main; statement as in the previous review: vertex simples; standard resolution |
| 3.2 | WeilConjectures §1.7 | yes, on main | yes | heading resolved again on main; statement as in the previous review: mass of a groupoid with finite π₀ and finite automorphism groups |
| 3.2 | AlgebraicModuliForArithmeticGeometry §1.7 | yes, on main | yes | heading resolved again on main; statement as in the previous review: rank loci |
| 4.1 | ScatteringDiagrams §4.3 | yes, on main | yes | heading resolved again on main; statement as in the previous review: `z^p z^p'=q^β z^(p+p')` and the quantum dilogarithm's functional equation |
| 4.2 | ScatteringDiagrams §§0.1, 2.2, 2.4, 3.1, 3.2, 3.3, 3.4, 4.2, 4.3 | yes, on main | yes | heading resolved again on main; statement as in the previous review: wall spaces, incoming walls, existence and uniqueness of the completion, skew data, quantum coefficients |
| 4.2 | ClusterAlgebras §3.1 | yes, on main | yes | heading resolved again on main; statement as in the previous review: signed mutation of lattice data |
| 4.5 | ClusterAlgebras §§3.1, 3.2 | yes, on main | yes | heading resolved again on main; statement as in the previous review: signed mutation; matrix transport with the transpose of §1.3 |
| 4.5 | ScatteringDiagrams §§0.5, 1.2, 2.1, 4.3 | yes, on main | yes | heading resolved again on main; statement as in the previous review: completed groups, generic paths, path products, quantum coefficients |
| 5.1 | ScatteringDiagrams §§0.3, 0.4 | yes, on main | yes | heading resolved again on main; statement as in the previous review: filtered completions; exponential and BCH groups |
| 6.3 | StackPointsAndResidualGerbes §2.2 | yes, on main | yes | heading resolved again on main; statement as in the previous review: gerbe with a section is a classifying stack |

## Filed text

Filed text: none found.

## Not verifiable

- EKE Theorem 1.2 (cited in §3.1, whose statement this change does not touch): not read again; the previous review could not read its extraction.
- Whether MOU and MAI have appeared in journals: not checked again.

## Source issues

- none

## For the human reviewers

- Licence: XIN (hexagon:2612.06439v2, December 2026) is an unrefereed manuscript on a repository that screens deposits without peer review; its closing statement says an AI system developed and checked proofs. It is the only source of §3.4 and is compared in §5.2.
- Not tested: EKE could not be read, so the wording of §3.1 was not compared with it.
