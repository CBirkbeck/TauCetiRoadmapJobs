# Review of RepresentationTheoryOfGroupsAndAlgebrasDictionary (pull request #8817 at 0202fd5)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every sampled locator, every recomputed Check and worked example, and the four Lean statements hold as stated: the Hecke trace identity, existence and uniqueness in the splitting theorem, and the corank count. The supplier addition, RepresentationTheory/QuiverRepresentations §0.2, is correct and sits in the right layer. There are three small corrections and no format notes, none of them blocking:
- a §2.3 Check cites a source example that is misprinted;
- the supplier's reference and consumer lists were not updated for §0.2;
- one sentence of the description is out of date.

One question for the author remains (the end goal), and nothing is left for the human reviewers to decide.

## C01 — The SL₂ Check of §2.3 cites an example of Geck's guide whose printed values contradict it; Example 2.11 is the locator that supports it.

The third Check of §2.3 (line 517) says that `E(SL₂(q), [s])`, for `s` the image of `diag(1, −1)` in a split torus of `PGL₂`, consists of two characters of degree `(q + 1)/2`, and cites "Gec17, Example in §3.3". That statement is right. But a reader who opens the example in §3.3 of Geck's guide finds `D = ½(q − 1)` for `ρ′₀, ρ″₀` and `½(q + 1)` for `π′₀, π″₀`. Those are the opposite of the degrees the same text gives in Example 2.11, where `ρ′₀` and `ρ″₀` have degree `(q + 1)/2` and `R_{T₁}(θ_{(q−1)/2}) = ρ′₀ + ρ″₀`. You can compare Gec17 line 235 and lines 252–258 with line 408. The repair is to cite "Gec17, Example 2.11", which gives both the decomposition of the principal series and the degrees.

## C02 — The new section RepresentationTheory/QuiverRepresentations §0.2 cites Derksen–Weyman–Zelevinsky, but the supplier's References and Downstream consumers were not updated.

The unit added to the supplier cites DWZ08 (Definition 2.2, (2.2), (2.3), §2 and Proposition 2.4). It gives the reference inline, but the supplier's `## References` has no entry for it. The supplier's `## Downstream consumers` also does not name this roadmap, whose Layer 5 rests on §0.2. Neither omission touches a statement.

The repair is to add a References entry in the supplier's own form, for example "**DWZ:** H. Derksen, J. Weyman, A. Zelevinsky, *Quivers with potentials and their representations I: mutations*, Selecta Math. 14 (2008), arXiv:0704.0649". Then add a sentence to Downstream consumers: "RepresentationTheoryOfGroupsAndAlgebrasDictionary, Layer 5, uses §0.2 for the completed path algebra of quivers with potential."

## C03 — The description says the diff outside the folder is empty, but it contains the supplier addition.

The description's validation paragraph says that the pull request changes no file outside the roadmap folder. A maintainer relies on that sentence to know whether another roadmap's text changes in the merge, and here one does. Outside `TauCetiRoadmap/RepresentationTheoryOfGroupsAndAlgebrasDictionary/` the pull request changes `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md` (38 lines added), which is the addition the description itself announces. Suggested text: "outside the roadmap folder the diff is the supplier addition to RepresentationTheory/QuiverRepresentations (one file, §0.2) and nothing else."

## Questions for the author

- What end goal does this dictionary serve, and through which roadmaps? Examples would be a roadmap on the McKay or Alperin–McKay reduction theorems, Brunat–Dudas–Taylor's unitriangularity, or global geometric Langlands. The Summary describes the roadmap as the vocabulary of ten papers, and the filed text names papers but no roadmap that states their theorems. So I could not tell which consumer, if any, the first sentences of the Summary should name.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.2 `heckeCanonicalTrace_Tw_mul_Tw` (headline) | `A₁`, any `c`; induction step with `xs < x`; `A₂` coordinate on `T_s` | `τ(T_sT_s)=τ(cT_s+1)=1`; `xy′=1` forces `xs>x`, so the `c`-term drops; wrong variant: `T_tT_{ts}` coordinate 1, `T_{ts}T_t` coordinate 0 | holds for every ring and parameter; not closed by `simp` or `rfl` | none |
| §§1.1–1.3 Schur elements, generic degrees | `K[S₃]`, `M_n(K)`, `A₁`, `S₃`, `B₂` | `6,6,3`; `1` vs `n` vs `1/n`; `1+v²`, `1+v⁻²`; `1+2(t+t²)+t³=P_W`; `B₂` sum `1+2t+2t²+2t³+t⁴=(1+t)(1+t+t²+t³)` | holds | none |
| §1.7 dual families | `B₂`, `S_n` | `ε′⊗sgn`: `(−1,1)→(1,−1)=ε″`; `ρ⊗sgn` character `(2,0,−2,0)=ρ`; `a(ρ)=1` against `N−1=3` | holds; BDT20 §1.3 defines `𝔉*=𝔉⊗sgn` | none |
| §2.3 Jordan decomposition | `GL_n`, `s=1`; `SL₂(q)`, `q` odd, `s=` image of `diag(1,−1)` | `ε_Gε_{G*}=1`, index 1; `(q²−1)/(2(q−1))=(q+1)/2`; Gec17 Example 2.11 gives `ρ′₀,ρ″₀` of degree `(q+1)/2` | holds; the cited Gec17 §3.3 example is misprinted | C01 |
| §3.4 `Irr_{ℓ′}` | `A₅`, `ℓ=2`; `ℓ`-group; `ℓ′`-group | odd degrees `1,3,3,5`; the degree-4 character has defect zero (`4=\|A₅\|₂`) | holds | none |
| §3.7 inductive Alperin–McKay | `A₅`, `ℓ=2`, `Z(H)=1`; `SL₂(5)`, `ℓ=5` | `{1,3,3,5}` against `{1,1,1,3}`: `4=4`; `8=8`, with four characters faithful on the centre on each side | holds; matches Ruh25 Definition 9.1 word for word in content | none |
| §5.3 Jacobian algebra | `x^{n+1}` in characteristic 0 and with `char k ∣ n+1`; `xyz−xzy`; `x²−x³` | dimension `n` against `k[[x]]`; `k[[x,y,z]]`; `kQ/(∂W)=k×k` against `P=k` | holds | none |
| §5.7 splitting existence and uniqueness (headline, two Lean statements) | `ab+c³`; `xy+x²y`; `x²+xw` with `w=xy+y²`; `±x²` over `ℝ`; `x²` in characteristic 2 | reduced part `c³`; zero arrows; `φ(W)∼x²−xwy/2−w²/4+w²y/4` (both terms of `S₁`); `c²>0`; no splitting in characteristic 2 | holds; the DWZ08 §13 proof of Lemma 4.12 never uses (4.1) | none |
| §5.9 nondegenerate | Kronecker quiver; 3-cycle with `W=0`; `W=(abc)²` | only sinks and sources; new arrow `[ca]` opposite `b` with no quadratic term; degenerate when `n≥2` (DWZ08 Example 8.5) | holds | none |
| §5.10 rigid | 3-cycle with `abc`; `(abc)²` in characteristic 0 | `(abc)ⁿ=(abc)^{n−1}a·∂_aW∈J`; `Def=tK[[t]]/(2t²)`, dimension 1 | holds | none |
| §5.12 `natCard_arrows_reduced_eq_corank` (headline) | `d=0`; `x²` and `xy` in characteristic 2; `x²+y³`; `xy+yx` | `0=0−0`; no decomposition exists (the statement is vacuously true); `\|C\|=2−2=0`; corank 1; `0` (characteristic ≠ 2) and `2` (characteristic 2) on both sides | holds in every characteristic; `omega` fails | none |
| §6.1 sheaf contexts | `pt⊔pt`; Betti `𝔸¹`; `D_{𝔸¹}` | fibre kills `(0,e)`; `e_X[−1]` has `H¹≠0`; a compact non-holonomic object lies outside `Ind(Hol)` | holds; AGKRRV §§1.1.1–1.2.8 | none |
| §6.5 convolution, strong actions | `G_m`; finite `H`; `Vect^{G_1}` against `Vect^{G_m}` | `δ_m⋆δ_n=δ_{m+n}`; `H`-graded spaces; `End(const_{pt/G_m})=e[c]`, which is not `e` | holds; Ber17 §§3–4, Ber21 Remark 2.5.3 | none |
| §7.1 spherical Hecke category | `G=1`, `G_m` | `Shv(pt)` with `⊗`; `δ_m⋆δ_n=δ_{m+n}` | holds; AG15 §12.2.1, Corollary 12.5.5 | none |
| §7.2 constant term and Eisenstein | `P=G`; `GL₂`, `B` | identities; `p` schematic, neither smooth nor proper, `q` smooth | holds; DG16 Remark 0.2.9, §0.3.1 | none |
| §7.5 `LS^restr` | `X=pt`; `H=1`; `G_m` family `d+tω` | `pt/H`; `pt`; `(t−t′)ω=dlog f` forces `t=t′`, so the family is not in `LS^restr` | holds; AGKRRV Example 4.1.5 | none |
| §7.8 `IndCoh` with support | `Spec e[ε]`, `ε` in degree −1; `⊔_ℕ Spec e` | `SS(e)=𝔸¹`, `SS(O)=0`; `Hom(c,⊕δ_n)=∏e` against colimit `⊕e` | holds | none |
| QuiverRepresentations §0.2 (supplier unit) | one loop with `x↦1+x`; acyclic quiver; two loops | `φ(1−x)=−x` is not a unit; `f_d=0` for large `d`; `Σ(xy)^d∉kQ` | holds | C02 (lists only) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes, main | yes: Weyl Hecke algebra, `(T_s−v)(T_s+v⁻¹)=0` | |
| 1.2 | TypeAHeckeAlgebras §§1.1, 1.4 | yes, main | yes: `H_n(q)`, `canonicalTrace` | comparison |
| 2.1 | ReductiveGroups Layers 7, 7a, §7a.5 | yes, main | yes | |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes, main | yes: dual root datum | |
| 2.1 | DeligneLusztigTheory §1.2 | yes, main | yes | |
| 2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes, main | yes: `E(G^F,κ)` | |
| 2.2 | RepresentationTheory/InductionRestriction Layer 5 | yes, main | yes | |
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes, main | yes | |
| 2.4 | ReductiveGroups Layers 4, 7, 7b | yes, main | yes | |
| 2.4 | NilpotentOrbits §§2.1, 2.2 | yes, main | yes | |
| 2.5 | ReductiveGroups Layer 4 | yes, main | yes | |
| 2.6 | ReductiveGroups §7i.1 | yes, main | yes: regular characters | |
| 2.6 | RepresentationTheory/InductionRestriction Layer 2 | yes, main | yes | |
| 2.6 | RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 | yes, main | yes | comparison |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes, main | yes: factor sets; the `Q₈` Check | |
| 3.2 | RepresentationTheory/InductionRestriction §7.5 | yes, main | yes: `tensorRep` | |
| 3.3 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes, main | yes | |
| 3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes, main | yes | |
| 3.5 | ModularCharactersAndBlocksPartII §1.1 and Layer 1 | yes, main | yes | |
| 3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes, main | yes: `A₅` Check `4=4` | |
| 3.6 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes, main | yes | |
| 3.7 | FiniteGroupInvariants §1.5 | yes, main | yes | |
| 3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes, main | yes | |
| 4.1 | ReflectionInvariantTheory Layer 2 | yes, main | yes | |
| 4.2 | McKaySkewGroup §§3.1, 3.2, 5.1, 5.3 | yes, main | yes: sign `[x,y]−z` fixed | |
| 4.2 | ReflectionInvariantTheory Layers 2, 3 | yes, main | yes | |
| 5.1 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes | new unit |
| 5.2 | ZigzagPreprojective §6.1 | yes, main | yes: `d(a*)=∂_aW` | |
| 5.3 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: closures | |
| 5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes, open head | yes: `kQ/(∂_aW)` | comparison |
| 5.4 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: the content of Proposition 2.4 | |
| 5.6 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: order of a series | |
| 5.7 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: changes of arrows | |
| 5.8 | ClusterAlgebras §1.1 | yes, main | yes: matrix mutation | |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2, 9.4 | yes, main | yes | |
| 6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes, main | yes | |
| 6.1 | EnhancedDerivedSheaves §0.1, E5:presentability.1 | yes, main | yes | |
| 6.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | |
| 6.1 | EtaleDualityAndPerverseSheaves Layer 2 | yes, main | yes | |
| 6.2 | QuasicoherentSheavesOnPrestacks §2.1 and Layer 7 | yes, open head | yes | |
| 6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes, main | yes | |
| 6.2 | EnhancedDerivedSheaves E3.1, E5:presentability.2 | yes, main | yes | |
| 6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | |
| 6.3 | SpringerResolutionAndCharacteristicCycles §8.5 | yes, main | yes | |
| 6.3 | EtaleCohomologyFoundations §F.2.3 | yes, main | yes | |
| 6.3 | SchemeAndStackFoundations §§1.19, 1.22 | yes, main | yes | |
| 6.4 | ReductiveGroups Layers 7, 7b | yes, main | yes | |
| 6.4 | SchemeAndStackFoundations §1.21 | yes, main | yes | |
| 6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes, main | yes | |
| 6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | |
| 6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes, main | yes | |
| 6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes, main | yes | |
| 6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes, main | yes: `G_m` Check | |
| 6.5 | GeometricRepresentationCategories §1.1 | yes, main | yes | comparison |
| 6.5 | ReductiveGroups §6A.4 | yes, main | yes | |
| 7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes, main | yes | |
| 7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes, main | yes | |
| 7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes, main | yes | comparison |
| 7.1 | GeometricSatakeAndFusion §2.4 | yes, main | yes | comparison |
| 7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes: `Bun_G` over a field | |
| 7.2 | ReductiveGroups Layer 7b | yes, main | yes | |
| 7.2 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0 | yes, main | yes | |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.4 | NilpotentOrbits Layer 1 | yes, main | yes | |
| 7.4 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.4 | GlobalShtukasAndFunctionFieldLanglands §0.1 | yes, main | yes | |
| 7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes, open head | yes | |
| 7.5 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes: presentable tensor | |
| 7.6 | QuasicoherentSheavesOnPrestacks §2.2 | yes, open head | yes | |
| 7.6 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |
| 7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes, main | yes | comparison |
| 7.7 | VirtualFundamentalClass §0.2 | yes, main | yes | |
| 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes, open head | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.1, E5:presentability.2 | yes, main | yes | |
| 7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes, main | yes | comparison |
| 7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes, main | yes | |
| 7.9 | ReductiveGroupsPartII §RG2.5.1 | yes, main | yes | |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2, 7.4 | yes, open head | yes | |
| 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |

- About 200 source locators checked against the texts in 19 sources: Lus03, BDT20, Spa25, Gec17, Ruh22, Ruh25, CS26, DWZ08 (with its §13), BW25, EM10, AGKRRV, AG15, DG16, Ber17, Ber21, FR25, GLC1 and RY24. They cover all 15 sampled sections, every locator of §§1.1–1.4 and §5.12, and the venues used in the Scope line.
- Library: 37 names cited by the README `#check`ed at the pins, all present. The carriers I opened were the Hecke algebra and its relation `T_s² = c T_s + 1` (`TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean`), `basisTw`, `cyclicDerivative` (where non-cyclic paths map to 0), `commutatorSubmodule`, `gradedCompletion` and the type-A `canonicalTrace_Tw_mul_Tw`. No general-Coxeter trace exists in Tau Ceti, and no continuous cyclic derivative on `gradedCompletion`, so the docstring's claims about what is not statable hold.
- Cross-roadmap citations: about 80 items over 33 roadmaps resolved, 31 on main plus DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks at their open heads.
- Automatic checks: every check passed at this head. The dependency check reports `depcheck: 126 roadmaps, 588 edges, 0 problem(s)`. The section check reports `0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). The only change outside the folder is the supplier addition.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `declaration uses sorry` warnings and nothing else. The 12 elaborated signatures match the README with no lost binders. The one-tactic probe (`simp`, `rfl`, `omega`) closes nothing.
- Filed text: 28 sections compared; departures: none. The rows `corrected: F02` (the splitting theorem with loops made a target, and `W^{(1)} = 0`), `corrected: F03` (zero-section case `QLisse`) and `corrected: F01` (convolution with `K`-equivariant `M`) were checked against those findings and stand. The filed "Builds on" items with no carrier are followed as the ownership rule requires: NoncommutativeAndEquivariantIwasawa's "adic topology unit after §0.5" exists nowhere, so its content is in QuiverRepresentations §0.2; InfinityCategoryTheory is neither on main nor in the merge order, so presentable categories are cited from EnhancedDerivedSheaves on main.
- Beyond the filed text: Schur elements, `a`-truncated induction, the dual group, rational series, cocharacters and Kawanaka data, character triples and orders, roots and coroots, trace spaces, the Hessian corank (§5.11), sheaf theories, singular support, parabolic induction, CT/Eis, the global nilpotent cone, `IndCoh` and `LS_H`. All are sourced, with Checks recomputed above. The Lean file states the trace identity on every Coxeter system, and corank invariance in every characteristic.
- Metadata: `topic = "math.RT"`, `core = true`, correct for algebra. The roadmap is in the merge order.

Downstream use: generic degree `D_E` (BDT20 §1.2; filed Layer 1), 8 clauses: finite Coxeter system → Mathlib `CoxeterSystem`; Hecke algebra over `ℤ[v,v⁻¹]` → Tau Ceti `CoxeterMatrix.HeckeAlgebra M (v−v⁻¹)`; `τ` → §1.2 `heckeCanonicalTrace`; `H_K` split semisimple → §1.2 (cited Lus03 §20.1(c)); `E↦E_v` → §1.2 (cited Lus03 §§20.2–20.3); `s_{E_v}` → §1.1; `P_W` → `TauCeti.poincarePolynomial`; `D_E` → §1.3. In Lean: not statable (no split semisimplicity or `E_v` at the pins), as the docstring says.

Downstream use: inductive McKay condition (CS26 Definition 2.7), 8 clauses: Sylow `S` → Mathlib `Sylow`; `Γ = Aut(X)_S` → Mathlib `MulAut`; `N ≥ N_X(S)` → `Subgroup.normalizer`; `Irr_{ℓ′}` → §3.4; action on characters → ModularCharactersAndBlocksPartII §1.1; `X ⋊ Γ_χ` → `SemidirectProduct`; associated projective representations → §3.1; `≥_c` → §3.2.

Downstream use: reduced part and mutation (DWZ08 Definitions 4.13, 5.5; CG24), 9 clauses: `k⟨⟨Q⟩⟩` → QuiverRepresentations §0.2 and `TauCeti.gradedCompletion`; potentials and cyclic equivalence → §5.1 `IsCyclicallyEquivalent`; `∂_a` → §5.2; `J(W)` → §5.3; right-equivalence → §5.4 `IsRightEquivalent`; trivial and reduced → §§5.5–5.6; splitting → §5.7 (stated in Lean); premutation and `μ_k` → §5.8; Fomin–Zelevinsky comparison → ClusterAlgebras §1.1 and `TauCeti.IceQuiver.mutation`.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, ModularCharactersAndBlocksPartII, ZigzagPreprojective, and also RightEquivalenceOfFormalPowerSeries. Shared objects and their owners:
- the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary §4.2 (cited); the completed one is this roadmap's;
- geometric Lusztig series are DeligneLusztigTheory §1.8 (cited); rational series are this roadmap's;
- Gelfand–Graev representations are ReductiveGroups §7i.1 (cited); the generalized ones are this roadmap's;
- the Alperin–McKay predicate is ModularCharactersAndBlocksPartII §9.2, whose scope leaves the inductive conditions out; those are this roadmap's;
- `Γ₃(Q,W)` is ZigzagPreprojective §6.1 (cited);
- the commutative Hessian corank belongs to the open RightEquivalenceOfFormalPowerSeries, which is outside the merge order, so §5.11 states it with the sentence the supplier rule asks for.

Nothing else is shared.

Source independence: 16 passages compared with 11 sources. Only forced wording is shared (lists of hypotheses, defining formulas, standard terms such as "right t-exact symmetric monoidal functors"). Largest share: DWZ08, about 56 of about 294 locators. Contents compared with DWZ08: independent. Layer 5 follows the order its Needs lines force (5.3 needs 5.2, 5.7 needs 5.4–5.6, 5.8 needs 5.7, 5.9 needs 5.8), puts rigidity after nondegeneracy unlike DWZ08, and adds §§5.11–5.12 from BW25.

Research link: Layer 3 states the conditions that Cabanes–Späth (2026) verify for the McKay conjecture and Ruhstorfer (2025) for Alperin–McKay at `ℓ = 2`. Layers 1–2 give the vocabulary of Brunat–Dudas–Taylor (2020). Layer 5 gives that of Casals–Gao (2024) and Brown–Wemyss (2025), and Layers 6–7 that of Færgeman–Raskin (2025) and Gaitsgory–Raskin (2024). This rests on the README Summary and the filed sources, read in the texts.

Scope: mainstream mathematics — Lusztig, CRM Monograph Series 18, AMS 2003 (the source's own front matter); Derksen–Weyman–Zelevinsky, Selecta Math. (arXiv comment), 14 (2008); Brown–Wemyss, Forum Math. Pi 13 (2025) e8 (arXiv journal reference). §5.7's loop case extends these: DWZ08 excludes loops, BW25 has one vertex. No cited source is the author's own.

## Not verifiable

- DM20 §11.5, GM20 Theorem 2.6.22, Car85 Chapter 4 and Lus84 §§4.1–4.2 are settled as uncertified (no legal copy). §2.3's existence claim is supported indirectly: Spa25 §2.6 cites the same two locators.
- EG02, Lus14, LNY24, CG24, BAL24, Bei16 and FGV01 lie outside the sample and were not opened, apart from what the sample needed.

## Source issues

- **Misprint** in Gec17 at the Example in §3.3, p. 9: the source gives `D = ½(q − 1)` for `ρ′₀, ρ″₀` and `½(q + 1)` for `π′₀, π″₀`; it should be swapped, consistent with Example 2.11, where `ρ′₀, ρ″₀` have degree `(q + 1)/2`; affects nothing.
- **Gap** in BW25 at Theorem 4.5, p. 16: the source's proof cites DWZ08 for the `d`-loop quiver, which DWZ08 excludes by its condition (4.1); it should add the diagonalization of the quadratic form on the loop span, available over `ℂ`; affects the proof.

## For the human reviewers

- none
