# Review of RepresentationTheoryOfGroupsAndAlgebrasDictionary (pull request #8817 at 0202fd5)
**Verdict:** accepted

**Summary.** Accepted: no finding. The four Lean statements (the Hecke trace identity for every Coxeter system, existence and uniqueness in the splitting theorem, the corank count) hold on every instance I computed, the fifteen sampled sections agree with their sources at the locators, and the supplier addition RepresentationTheory/QuiverRepresentations §0.2 is correct and placed in the right layer. The head is the one the earlier review read: that review raised no finding, and its three small corrections are still open; with one new one there are four small corrections and no format notes, none blocking. One question for the author (the end goal) remains; nothing is left for the human reviewers.

## C01 — The `SL₂` Check of §2.3 cites an example of Geck's guide that prints the opposite degrees; Example 2.11 is the locator that supports it.

Not repaired (the passage is unchanged). The third Check of §2.3 (line 517) says that `E(SL₂(q), [s])` consists of two characters of degree `(q + 1)/2` and cites "Gec17, Example in §3.3". The Check is right: `(q² − 1)/(2(q − 1)) = (q + 1)/2`, and `R_{T₁}(θ_{(q−1)/2}) = ρ′₀ + ρ″₀` has degree `q + 1`. But the example in §3.3 of the guide gives `D = ½(q − 1)` for `ρ′₀, ρ″₀` and `½(q + 1)` for `π′₀, π″₀` (Gec17 line 408), the reverse of the degrees listed in its own Example 2.11 (Gec17 lines 235–236, 258). A reader who follows the locator finds a value that contradicts the Check. Cite "Gec17, Example 2.11" instead.

## C02 — The supplier's References and Downstream consumers do not record the new §0.2.

Not repaired. The unit added to RepresentationTheory/QuiverRepresentations cites Derksen–Weyman–Zelevinsky (Definition 2.2, (2.2), (2.3), §2, Proposition 2.4) inline, but the supplier's `## References` has no entry for the paper, and its `## Downstream consumers` does not name this roadmap, whose Layer 5 rests on §0.2. No statement is affected. Add a References entry in the supplier's form (H. Derksen, J. Weyman, A. Zelevinsky, *Quivers with potentials and their representations I: mutations*, Selecta Math. 14 (2008), arXiv:0704.0649) and one sentence to Downstream consumers: "RepresentationTheoryOfGroupsAndAlgebrasDictionary, Layer 5, uses §0.2 for the completed path algebra of quivers with potential."

## C03 — The description says the diff outside the folder is empty, but it contains the supplier addition.

Not repaired. The validation paragraph of the description ends by saying that the diff outside the roadmap folder has no paths. A reader who trusts that sentence does not look for the change to another roadmap, which a pull request must state because a change outside its own folder is allowed only as a supplier addition. Outside `TauCetiRoadmap/RepresentationTheoryOfGroupsAndAlgebrasDictionary/` the pull request changes `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md` (38 lines added, the §0.2 the same description announces two paragraphs earlier). Suggested text: "outside the roadmap folder the diff is the supplier addition to RepresentationTheory/QuiverRepresentations (one file, §0.2) and nothing else."

## C04 — §6.2 cites Færgeman–Raskin for `Shv` of a prestack; the source defines it for algebraic stacks.

The first sentence of §6.2 (lines 1499–1502) defines `Shv(Y)` and `Shv(Y)_constr` for every prestack `Y` as limits over affine schemes along `!`-pullback and gives "(FR25, §§2.2.1 and 2.2.3)". FR25 §2.2.1 defines `D(Y)` for a prestack locally almost of finite type; §2.2.3 defines `Shv(Y)` and `Shv(Y)_constr` by that limit only "for `Y` an algebraic stack" (FR25 lines 572–590). The definition for prestacks is a legitimate choice and nothing false is asserted, but the locator covers less than the sentence. Say so in the parenthesis, for example "(FR25, §2.2.1 for `D` of a prestack and §2.2.3 for `Shv` of an algebraic stack; the same limit is taken here for every prestack)".

## Questions for the author

- What end goal does the dictionary serve, and through which roadmaps? The Summary presents it as the vocabulary of ten papers, the Downstream consumers name kinds of roadmaps but no roadmap, and the filed text (board issue 41466, "Why it matters for the library") names papers and no roadmap that states their theorems. I therefore could not tell which headline result, if any, the first two sentences of the Summary should name.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.2 `heckeCanonicalTrace_Tw_mul_Tw` (headline) | `A₁`; `A₂` wrong coordinate; `c = 0`; zero ring | `τ(T_s²)=τ(cT_s+1)=1`; `T_tT_{ts}=cT_{ts}+T_s` (coordinate 1 on `T_s`), `T_{ts}T_t=T_{tst}` (0); form `(0 1;1 0)` | true for every ring and `c` (Lus03 Lemma 10.4(a), induction uses only the quadratic and length-additive relations); one-tactic probe leaves the goal open | none |
| §1.1 Schur elements | `K[S₃]`; `M_n(K)` with trace, `n⁻¹`trace, `n`·trace | `6,6,3`; `Σ_i E_ii=1` so `s=1`; `n`; `1/n` | agrees with Lus03 Proposition 19.2 | none |
| §1.3 generic degree | `S₃`; `B₂`; sign representation | `P/D=(1+t+t²)/t`; `1+t(t+1)²+t(t²+1)+t⁴=1+2t+2t²+2t³+t⁴=(1+t)(1+t+t²+t³)`; `P(t)/P(t⁻¹)=t^N` | holds | none |
| §1.4 `a`-invariant (sampled) | trivial, sign, `S₃` reflection; sign of exponent | `0`, `N`, `1`; Lus03 20.6(a): traces in `v^{−a}ℂ[v]`, 20.7: `f_{E_v}=f v^{−2a}+…`, so `D_E` starts at `v^{2a}` | matches Lus03 Propositions 13.8, 20.6, Corollary 20.7, Lemma 20.18 | none |
| §1.5 truncated induction (sampled) | `B₂`, `Ind_{⟨s⟩}(sgn)` | constituents `sgn, ρ, ε`, dimensions `1+2+1=4`; `a = 4,1,1` against `a(sgn_{⟨s⟩})=1`; `j=ρ+ε` | matches Lus03 §20.15 and 20.14(a) | none |
| §1.6 families (sampled) | `{1}`, `{sgn}`; `B₂`; full induction variant | `1∈j(E₁)` forces `E₁=1`; `ρ~ε′`, `ρ~ε″`; full induction links all five | matches the recursive definition; BDT20 §1.2, Lus14 §0.1 name the same partition; Lus84 §4.2 not readable | none |
| §2.1 dual group (sampled) | `GL_n`; `SL₂`/`PGL₂`; `𝔾_m` | `δ=id`; orders `q(q²−1)` both; `q−1` both | Spa25 §2.4, (2.6), Gec17 §§5.3–5.4 agree; DM20, GM20, Car85 not readable | none |
| §2.2 rational series (sampled) | torus; `GL₂`; `N_{PGL₂}(T)`; `SL₂`, `s` image of `diag(1,−1)` | `{θ_s}`; `1±St`; two characters over `1_{T^F}`; `A(s)=ℤ/2` gives two classes, centralizers of orders `2(q∓1)` | Spa25 §2.6, (2.4), (2.7), (2.8), Gec17 §4 and Remark 4.1 agree | none |
| §2.3 Jordan decomposition | `SL₂`, split and nonsplit class | split: `ε_Gε_T=1`, `⟨χ,R⟩=1=⟨J,1+sgn⟩`, degree `(q+1)/2`; nonsplit: `−1=−1`, degree `(q−1)/2` | both conditions hold; cited example misprinted | C01 |
| §2.5 Kawanaka data (sampled) | `GL_n`; `PGL₂`, `p=2` | `u↦u−1`, trace form nondegenerate so (KD2) automatic (BDT20 Remark 6.2); no Springer isomorphism (BDT20 §4.1) | BDT20 Definitions 4.2, 6.1, Lemmas 6.3, 6.5 agree | none |
| §2.6 generalized Gelfand–Graev (sampled) | `e=0`; `e` regular in `GL₂` | degree `q(q−1)²(q+1)`; `(q−1)²(q+1)`; `ζ(1)²·1=q^{dim 𝔤(λ,−1)}` | BDT20 (6.4), Definition 6.6 and the paragraph after it agree, including `gλ=−λ` with `g∈G^F` | none |
| §3.1 character triples (sampled) | extension case; `(Q₈,Z,χ)` | trivial factor set; `Z=[Q₈,Q₈]`, so `χ` does not extend | Ruh22 §1.1, CS26 §2.B agree; InductionRestriction §7.5 has the `Q₈` Check | none |
| §3.2 `≥`, `≥_c` (sampled) | `A=X=C₂`, `1` against `sgn` | `P(c)=1`, `P′(c)=−1`: `≥` holds, `≥_c` fails | Ruh22 Definitions 1.1, 1.2, Theorem 1.3, Lemma 1.4; CS26 Definition 2.5, Lemma 2.6 agree | none |
| §§3.4–3.7 inductive conditions | `A₅` at `ℓ=2,5`; `SL₂(5)` at `ℓ=5`; `ℓ∤\|A\|` | `{1,3,3,5}`/`{1,1,1,3}`; `{1,3,3,4}`/`{1,1,2,2}`; `8=8`, four faithful on `±1` each side; `≥_b` forces `H=A` | CS26 Definition 2.7, Ruh22 Definitions 1.6, 1.8, 1.9, Ruh25 Definition 9.1 agree | none |
| §4.1–4.2 Cherednik algebra | `ℤ/2`; `ℤ/3`; `S₂` on `ℂ²`; contragredient | `s(y)=y−2y`; `λ=ζ⁻¹,ζ`; `[y₁,x₁]=t−cs`, `[y₁,x₂]=cs`; root and coroot swap | EM10 Proposition 3.2 has the same relation and sign | none |
| §5.2–5.4 derivatives, Jacobian algebra, right-equivalence | `x²y`; `xyz−xzy`; `x²−x³`; `x²` vs `x²+x³` in characteristic 2 | `xy+yx`, `x²`; commutators; `k×k` against `k`; `k[[x]]` against `k[[x]]/(x²)` | holds | none |
| §5.6 reduced (sampled) | `W=x`, `φ(x)=x+x²`; `x²` in characteristic 2 | `φ(W)^{(2)}=x²`; `A_triv=0` but `x²≁0` | DWZ08 (4.4) and the definition before Theorem 4.6 agree | none |
| §5.7 splitting, existence and uniqueness (headline, sampled) | `x²+xw`, `w=xy+y²`; `±x²` over `ℝ`; `x²` in characteristic 2; mixed loops and 2-cycles | `φ(W)∼x²+xw′−w²/4−ww′/2`, `w′=−wy/2`; `c²≠−1`; no splitting; forms of two trivial summands both isometric to the nondegenerate quotient of `W^{(2)}` | true; DWZ08 proofs of 4.9–4.11 use `∂T=C` and `J(S)⊆𝔪²`, not (4.1) | none |
| §5.8 mutation | linear `A₃` at 2; the 3-cycle at 1 | `[ba]a*b*` a cycle in the later-first convention; `c(b*+a**[ba]*)`, reduced part `3→1→2`, `W=0` | holds | none |
| §5.11 Hessian corank (sampled) | `x²` in characteristic 2; `xy`; `x²+y³` | `H=0`, corank 1; rank 2; `diag(2,0)`, corank 1 | agrees with the Conventions of RightEquivalenceOfFormalPowerSeries at its open head | none |
| §5.12 `natCard_arrows_reduced_eq_corank` (headline) | general `d`; `xy+yx`; `x²` in characteristic 2; `d=0` | `C+Cᵀ` changes by congruence; trivial part rank `\|B\|`, reduced part `C` antisymmetric so `0`; `\|C\|=d−rank`; `0`/`2`; no decomposition; `0=0` | true in every characteristic; BW25 Definition 4.3, Remark 4.4 agree | none |
| §6.2 sheaves on prestacks (sampled) | affine `Y`; `B𝔾_m`; reduced-test cofinality | terminal index; `e[c]`, locally compact not compact (FR25 §2.2.2); `S↦S_red` right adjoint, so limits agree | holds; locator narrower than the sentence | C04 |
| §6.3 singular support | `D/D(x∂−½)`; `pt/G`; `ℙ¹` | symbol `xξ`: zero section and `T*_0`; `𝔤*[−1]` has no `H⁰`; `End=e[η]/η²` | holds | none |
| §7.5 `LS^restr` (sampled) | `X=pt`; `H=1`; `d+tω` | `pt/H` (AGKRRV Example 1.4.3); point; `(t−t′)ω=dlog f` forces `t=t′` | AGKRRV §1.4.2, Theorem 1.4.5 (`G` connected, §1.4), Lemma 4.1.4, Proposition 4.1.8 agree | none |
| §7.7 Whittaker coefficient (sampled) | torus; `PGL₂` | point; `H¹(X,Ω)/H⁰(X,Ω)`, dimension `1−g`, shift `g−1`; `α(2ρ̌)(Ω^{1/2})=Ω` | FR25 §§2.7.1, 5.1.1–5.1.3, 5.2.1, 1.2.4, 10.2 and FGV01 §§4.1.1–4.1.3 agree | none |
| §7.8 `IndCoh` | `Spec e[ε]`; `⊔_ℕ Spec e` | `Sing=𝔸¹`; `Hom(c,⊕δ_n)=∏e` against colimit `⊕e` | holds | none |
| QuiverRepresentations §0.2 (supplier unit) | `x↦1+x`; `f∈𝔪` with image `λe_i+…` | `1−x` unit, image `−x` not; `f−λe_i` unit of the corner, image in `𝔪′` | true; `𝔪ⁿ` is the ideal power because arrows are finite | C02 (lists only) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes, main | yes: `(T_s−v)(T_s+v⁻¹)=0` over `ℤ[v,v⁻¹]` | |
| 1.2 | TypeAHeckeAlgebras §§1.1 and 1.4 | yes, main | yes: `H_n(q)`; §1.4 names `canonicalTrace` and its nondegeneracy | comparison |
| 2.1 | ReductiveGroups Layers 7 and 7a | yes, main | yes | |
| 2.1 | ReductiveGroups §7a.5 | yes, main | yes: rational maximal tori | |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes, main | yes: dual group | |
| 2.1 | DeligneLusztigTheory §1.2 | yes, main | yes | |
| 2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes, main | yes: geometric series | |
| 2.2 | RepresentationTheory/InductionRestriction Layer 5 | yes, main | yes: Clifford theory | |
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes, main | yes: degree and sign | |
| 2.4 | ReductiveGroups Layers 4, 7 and 7b | yes, main | yes | |
| 2.4 | NilpotentOrbits §§2.1, 2.2 | yes, main | yes: Jacobson–Morozov, gradings | |
| 2.5 | ReductiveGroups Layer 4 | yes, main | yes | |
| 2.6 | ReductiveGroups §7i.1 | yes, main | yes: regular characters | |
| 2.6 | RepresentationTheory/InductionRestriction Layer 2 | yes, main | yes: induced characters | |
| 2.6 | RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 | yes, main | yes | comparison |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes, main | yes: `ρ(g)ρ(h)=α(g,h)ρ(gh)`; `Q₈` Check | |
| 3.2 | RepresentationTheory/InductionRestriction §7.5 | yes, main | yes: `tensorRep`, factor set `β⁻¹` | |
| 3.3 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes, main | yes | |
| 3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes, main | yes: heights; `A₅` Check | |
| 3.5 | ModularCharactersAndBlocksPartII §1.1 | yes, main | yes: conjugate characters | |
| 3.5 | ModularCharactersAndBlocksPartII Layer 1 | yes, main | yes | as filed |
| 3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes, main | yes: `A₅` Check `4 = 4` in §9.2 | |
| 3.6 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes, main | yes | |
| 3.7 | FiniteGroupInvariants §1.5 | yes, main | yes: quasisimple | |
| 3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes, main | yes | |
| 4.1 | ReflectionInvariantTheory Layer 2 | yes, main | yes | |
| 4.2 | McKaySkewGroup §§3.1, 3.2, 5.1 and 5.3 | yes, main | yes: `[x,y]−z` with this sign, `z` central, `CBHAlgebra` | |
| 4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes, main | yes | |
| 5.1 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes | new unit |
| 5.2 | ZigzagPreprojective §6.1 | yes, main | yes: `d(a*)=∂_aW` | |
| 5.3 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: closures | |
| 5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes, open head | yes: `kQ/(∂_aW)` | comparison |
| 5.4 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: continuity, linear parts | |
| 5.6 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: order | |
| 5.7 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes | |
| 5.8 | ClusterAlgebras §1.1 | yes, main | yes: matrix mutation | |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4 | yes, main | yes | |
| 6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes, main | yes | |
| 6.1 | EnhancedDerivedSheaves §0.1 | yes, main | yes | |
| 6.1 | EnhancedDerivedSheaves E5:presentability.1 | yes, main | yes: ind-completion | |
| 6.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | |
| 6.1 | EtaleDualityAndPerverseSheaves Layer 2 | yes, main | yes | |
| 6.2 | QuasicoherentSheavesOnPrestacks §2.1 | yes, open head | yes | |
| 6.2 | QuasicoherentSheavesOnPrestacks Layer 7 | yes, open head | yes: quotients | |
| 6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes, main | yes | |
| 6.2 | EnhancedDerivedSheaves E3.1 | yes, main | yes | |
| 6.2 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |
| 6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | |
| 6.3 | SpringerResolutionAndCharacteristicCycles §8.5 | yes, main | yes | |
| 6.3 | EtaleCohomologyFoundations §F.2.3 | yes, main | yes | |
| 6.3 | SchemeAndStackFoundations §§1.19 and 1.22 | yes, main | yes | |
| 6.4 | ReductiveGroups Layers 7 and 7b | yes, main | yes | |
| 6.4 | SchemeAndStackFoundations §1.21 | yes, main | yes | |
| 6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes, main | yes | |
| 6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | |
| 6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes, main | yes | |
| 6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes, main | yes | |
| 6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes, main | yes: the `G_m` Check is in §1.7 | |
| 6.5 | GeometricRepresentationCategories §1.1 | yes, main | yes | comparison |
| 6.5 | ReductiveGroups §6A.4 | yes, main | yes: Levi decomposition | |
| 7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes, main | yes | |
| 7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes, main | yes | |
| 7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes, main | yes | comparison |
| 7.1 | GeometricSatakeAndFusion §2.4 | yes, main | yes | comparison |
| 7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.2 | ReductiveGroups Layer 7b | yes, main | yes | |
| 7.2 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0 | yes, main | yes | |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.4 | NilpotentOrbits Layer 1 | yes, main | yes | |
| 7.4 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.4 | GlobalShtukasAndFunctionFieldLanglands §0.1 | yes, main | yes | |
| 7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes, open head | yes | |
| 7.5 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |
| 7.6 | QuasicoherentSheavesOnPrestacks §2.2 | yes, open head | yes | |
| 7.6 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |
| 7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes, main | yes | comparison |
| 7.7 | VirtualFundamentalClass §0.2 | yes, main | yes: dimension | |
| 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes, main | yes | |
| 7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes, open head | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.1 | yes, main | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |
| 7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes, main | yes | comparison |
| 7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes, main | yes: Verdier quotients | |
| 7.9 | ReductiveGroupsPartII §RG2.5.1 | yes, main | yes | |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 | yes, open head | yes: classifying stack in §7.4 | |
| 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | |

- Earlier review: no finding to recheck; its small corrections C01–C03 are not repaired, the head being the one it read.
- Source locators read at the text: about 95, in 16 sources (Lus03, Lus14, BDT20, Spa25, Gec17, Ruh22, Ruh25, CS26, DWZ08, BW25, EM10, FR25, FGV01, AGKRRV, AG15, DG16), covering every locator of the fifteen sampled sections that a readable text carries.
- Library declarations opened at the pins: about 33, all present; among them `T_mul_self`, `Tw_mul_Tw`, `lift` (`GroupTheory/Coxeter/Hecke/Basic.lean`), `basisTw` (`…/Hecke/Basis.lean`), `gradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `pathSpan` (`RepresentationTheory/Quiver/Radical.lean`), Mathlib `LinearMap.BilinForm.exists_orthogonal_basis` (requires `Invertible 2`). Tau Ceti has the trace identity only on the type-`A` carrier.
- Cross-roadmap citations: 85 rows resolved, on main or, for DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks, at their open heads.
- Automatic checks: all passed. Dependency check: `depcheck: 127 roadmaps, 600 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). Outside the folder the pull request changes only the supplier addition.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `declaration uses sorry` warnings and nothing else. One tactic (`rfl`, `simp_all`, `omega`, `trivial`, `infer_instance`) closes none of the four theorems. The elaborated hypotheses match the README; the statements need `DecidableEq W` (trace) and finite arrow sets, which the README states.
- Filed text: 28 sections compared; departures: none. The recorded rows `corrected: F02` (reduced part: `W^{(1)} = 0`, loop case a target), `corrected: F03` (zero section gives `QLisse`) and `corrected: F01` (convolution with a `K`-equivariant object on `X`) were checked against the mathematics and stand; the filed pointer to GlobalShtukasAndFunctionFieldLanglands §1.5 for the `𝔾_m` Check is followed to §1.7, where that Check is.
- Metadata: `topic = "math.RT"`, `core = true`, right for algebra.

Downstream use: generic degree `D_E` (BDT20 §1.2; filed Layer 1), 8 clauses: finite Coxeter system → Mathlib `CoxeterSystem`; `H` over `ℤ[v,v⁻¹]` → Tau Ceti `CoxeterMatrix.HeckeAlgebra M (v − v⁻¹)`; `τ` → §1.2 `heckeCanonicalTrace`; split semisimplicity of `H_K` → §1.2 (cited, Lus03 §20.1(c)); `E ↦ E_v` → §1.2 (cited, Lus03 §§20.2–20.3); Schur element → §1.1; `P_W` → `TauCeti.poincarePolynomial`; `D_E` → §1.3. In Lean: not statable, as the docstring says (no split semisimplicity or `E_v` at the pins).

Downstream use: inductive McKay condition (CS26 Definition 2.7), 8 clauses: Sylow `S` → Mathlib `Sylow`; `Γ = Aut(X)_S` → `MulAut`; `N ≥ N_X(S)` → `Subgroup.normalizer`; `Irr_{ℓ′}` → §3.4; action on characters → ModularCharactersAndBlocksPartII §1.1; `X ⋊ Γ_χ` → `SemidirectProduct`; associated projective representations → §3.1; `≥_c` → §3.2.

Downstream use: reduced part and mutation (DWZ08 Definitions 4.13, 5.5), 9 clauses: `k⟨⟨Q⟩⟩` → QuiverRepresentations §0.2, `TauCeti.gradedCompletion`; cyclic equivalence → §5.1 `IsCyclicallyEquivalent`; `∂_a` → §5.2; `J(W)` → §5.3; right-equivalence → §5.4 `IsRightEquivalent`; trivial, reduced → §§5.5–5.6; splitting → §5.7 (stated in Lean); premutation, `μ_k` → §5.8; Fomin–Zelevinsky comparison → ClusterAlgebras §1.1.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, ModularCharactersAndBlocksPartII, and also ZigzagPreprojective and RightEquivalenceOfFormalPowerSeries. Shared objects and owners: the uncompleted Jacobi algebra, DonaldsonThomasTheoryDictionary §4.2 (cited; the completed one is here); geometric Lusztig series, DeligneLusztigTheory §1.8 (cited; rational series here); Gelfand–Graev representations, ReductiveGroups §7i.1 (cited; generalized ones here); the Alperin–McKay predicate, ModularCharactersAndBlocksPartII §9.2 (cited; inductive conditions here); `Γ₃(Q, W)`, ZigzagPreprojective §6.1 (cited); the commutative Hessian corank, RightEquivalenceOfFormalPowerSeries, an open pull request outside the merge order, so §5.11 states it with the sentence saying where it belongs. A search by object (rational Cherednik algebras, character triples, Kawanaka data, restricted local systems, the spherical Hecke category) over main and the open heads found no other owner.

Source independence: 18 passages compared with 12 sources; only forced wording shared (defining formulas, lists of hypotheses, "right t-exact symmetric monoidal functors"). Largest share DWZ08, about 56 of about 290 locators; contents compared with DWZ08: independent (its §§3–8 against §§5.1–5.10, three and four sections of Layer 5 to one of its sections, order forced by the Needs lines 5.3→5.2, 5.7→5.4–5.6, 5.8→5.7, 5.9→5.8; §§5.11–5.12 from BW25).

Research link: Layer 3 states the conditions Cabanes–Späth (2026) verify for McKay and Ruhstorfer (2025) for Alperin–McKay at `ℓ = 2`; Layers 1–2 the vocabulary of Brunat–Dudas–Taylor (2020); Layer 5 that of Casals–Gao (2024) and Brown–Wemyss (2025); Layers 6–7 that of Færgeman–Raskin (2025). Rests on the README and those texts as read.

Scope: mainstream mathematics — Lusztig, CRM Monograph Series 18, AMS 2003 (its own front matter); Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) (as cited in BW25's bibliography); Brown–Wemyss, Forum Math. Pi 13 (2025) (DOI 10.1017/fmp.2025.2). §5.7's loop case generalizes these two. No cited source is the author's.

## Not verifiable

- DM20 §11.5 and Definition 11.1.10, GM20 Theorem 2.6.22 and Definition 1.5.17, Car85 Chapter 4, Lus84 §§4.1–4.2: no legal copy, settled as uncertified. Spa25 §2.6 cites the same two locators for the Jordan decomposition.
- EG02, LNY24, CG24, BAL24, Bei16, Ber17, Ber21, GLC1 and RY24 are outside the sample and were not opened in this round.

## Source issues

- **Misprint** in Gec17 at the Example in §3.3, p. 9: the source gives `D = ½(q − 1)` for `ρ′₀, ρ″₀` and `½(q + 1)` for `π′₀, π″₀`; it should be the reverse, as in its Example 2.11, where `ρ′₀, ρ″₀` have degree `(q + 1)/2`; affects nothing.
- **Misprint** in Lus03 at §20.15, p. 98: the source justifies `a_{E″} ≤ a_{E′} ≤ a_E` in the transitivity of truncated induction "by 2.10(a)", a number its Chapter 2 does not have; it should be Proposition 20.14 (a); affects nothing.
- **Gap** in BW25 at Theorem 4.5, p. 16: the source's proof refers to the Derksen–Weyman–Zelevinsky splitting theorem for the `d`-loop quiver, which that paper excludes by its condition (4.1); it should add the diagonalization of the quadratic form on the loop span, available over `ℂ`; affects the proof.

## For the human reviewers

- none
