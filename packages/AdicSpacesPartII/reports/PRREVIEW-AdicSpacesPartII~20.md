# Review of AdicSpacesPartII (pull request #6716 at 20775ea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 141 changed lines since `4600424`. The new §R1.10 (the Lie algebra of an analytic group) holds clause by clause, with its plus ring of `Spa A`, chart and distribution descriptions, bracket and adjoint signs, comparisons and three Checks recomputed, and so do its citations, the pinned declarations it names, the edited overview, scope, dependency and supplier lines, the elaboration, the dependency order and the description: there is no finding. There are two small corrections and two format notes on untouched text (three of the four already repaired at the head of #4629) and three format notes on the new text, none blocking. One point is left for the human reviewers: Jantzen's book, the only source the change cites, could not be read.

## C01 — Untouched text: `Suggested.lean` carries 87 admitted `example`s, which test nothing

`TauCetiRoadmap/AdicSpacesPartII/Suggested.lean` (from line 112, R0.0 onwards) has 96 `example`s, and 87 of them are closed by `sorry`. An admitted example asks nothing of an implementer and checks nothing when the file elaborates. A separate pull request would keep the proved ones and leave the rest as README Checks. The head of #4629 already does this: it keeps 9 examples, all proved.

## C02 — Untouched text: the R0.1a–R0.1b block of `Suggested.lean` restates declarations the pinned Tau Ceti has

`IsAdicRing` (line 179) has exactly the field of `TauCeti.IsAdicRing` (`TauCeti/RingTheory/AdicRing/Basic.lean`). `isNoetherianRing_of_isAdicComplete` (line 209) has exactly the hypotheses of `Ideal.isNoetherianRing_of_isAdicComplete` (`TauCeti/RingTheory/AdicCompletion/Noetherian.lean`). The restated block also chooses its ideal with `Classical.choose` in `IsAdicRing.ideal` (line 188), and `IsAdicRing.adicCompletion` (line 201) installs its topology with `letI` inside the statement. R0.1a and R0.1b are this roadmap's own items, so the README keeps them and names the Tau Ceti declarations, and only the Lean restatements go. The head of #4629 does this.

## N01 — The new row of the library-contract table gives line numbers, which drift

The row added for R1.10 (README line 11334) writes `Mathlib/Algebra/DualNumber.lean:46`, `Mathlib/Algebra/Lie/Basic.lean:62,74`, `TauCeti/AlgebraicGeometry/AdicSpace/Affinoid/Basic.lean:690`, and so on. All of them are right at the pin, but they go stale with the next library commit. The file paths together with the declaration names are enough.

## N02 — R1.10's closing paragraph names seven declarations in code font that `Suggested.lean` does not declare

`AdicSpace.lieAlgebra` with `.map`, `.bracket_spec`, `.derivationEquiv`, `.adjoint`, `.analytificationEquiv` and `.baseChangeEquiv` (lines 10761–10765) read like existing declarations, and a reader who searches for them finds nothing. R0.22 (line 8157) puts "suggested names" before such a list, and the same two words would do here.

## N03 — The bracket clause of R1.10 (iv) could cite the Tau Ceti lemma it follows from in one line

For affine `H`, `x̃ỹx̃⁻¹ỹ⁻¹ = (x̃ỹx̃⁻¹)·ỹ⁻¹`. Tau Ceti's `Derivation.adDerivation_dualNumber_apply` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Adjoint/Infinitesimal.lean`) states that the adjoint action of the dual-number point of `d` sends `e` to `e + ε[d, e]`, with the convolution bracket of `Derivation.instLieAlgebraCounitAlgebra`. So the commutator is `1 + εε′[d, e]`, which is exactly the clause, and the sign agrees with the `GL_n` Check. Naming the lemma in the *Needs:* line would pin the convention against the library.

## N04 — Untouched text: three links under "From the analytic suppliers" are pinned to commits

README lines 11414–11416 link RigidAnalyticGeometry, PadicFunctionalAnalysis and RestrictedPowerSeries at fixed commits of the roadmap repository. After the next revision of those roadmaps a reader following them lands on stale text, whereas `../<Roadmap>/README.md` links follow `main`. The head of #4629 makes this change.

## N05 — Untouched text: two Tau Ceti names carry a `TauCeti.` prefix the pin does not have

README lines 392–393 and the second module docstring of `Suggested.lean` (lines 46–47) give `TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical`. At the pin both are declared in the root namespace `IsAdic` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`). The previous review of this folder raised the same note, and the text still has it.

## Verified sound

Previous AI review of this folder (of #4629's head), finding by finding. It had no finding. Its N01 (comments pointing at dropped examples) and N02 (the Scope sentence on R0.1b) concern text that #4629 writes and this head does not carry, so they do not apply. Its N03 lies in untouched text here and is N05 above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R1.10, `A° = K° + m_A` for a finite local `A` with residue field `K` | `A = K[ε]`; `A = K[T]/(T−1)^p` | `(a+bε)^k = a^k + k·a^{k−1}bε` is bounded iff `‖a‖ ≤ 1`; for `‖a‖ > 1` the image `a^k` in `K` is unbounded | true. A plus ring `K° + K°ε` would not be topologically of finite type (R1.1) | none |
| R1.10 (i), chart description | `G = G_a^ad`, `B = K⟨T⟩`, `m_e = (T)` | `x^*(T) = aε` corresponds to `δ(T) = a`; `Lie = K` and `dim m_e/m_e² = 1`; `δ_{xy} = δ_x + δ_y` | true | none |
| R1.10 (i), existence and uniqueness of the bracket | maps `B → K[ε,ε′]` trivial mod `ε` and mod `ε′` | such a map is `e^* + Dεε′` with `D(bc) = e(b)D(c) + D(b)e(c)`; the commutator mod `ε′` is `x·x⁻¹ = 1` | true | none |
| Computation Check: `GL_n` bracket | `x̃ = 1+εX`, `ỹ = 1+ε′Y`; `n = 2`, `E₁₂`, `E₂₁` | the product is `1 + εε′(XY − YX)`, so `[E₁₂,E₂₁] = diag(1,−1)`; the reversed commutator is `1 − εε′(XY−YX)`, giving `diag(−1,1)` | true; same convention as the ReductiveGroups Layer 2 Check | none |
| Computation Check: `d det` and `Ad` | `X = E₁₁`; `g = diag(t,1)` | `det(1+εX) = 1 + ε·tr X = 1 + ε`; `gE₁₂g⁻¹ = tE₁₂`, while the reversed convention gives `t⁻¹E₁₂` | true | none |
| R1.10 (ii), distribution algebra | `GL_n`, `w^*(T_ij) = Σ_k T_ik ⊗ T_kj` | `(δ_Xδ_Y)(T_ij) = (XY)_ij`, so `[δ_X,δ_Y]` corresponds to `XY − YX`, matching the commutator row | consistent | none |
| R1.10 (iv), Tau Ceti bracket | `Derivation.bracket_apply`, `d₁⋆d₂ − d₂⋆d₁` on `O(GL_n)` | gives `(XY − YX)_ij`, the same sign as R1.10's commutator; the Tau Ceti points isomorphism is an isomorphism of group-valued functors | true | N03 |
| R1.10 (iv), pairing with invariant differentials | `H = G_m`, `x = 1+aε`, `dT/T` at `e` | `⟨x, d(T−1)⟩ = δ_x(T−1) = a`; both sides are `Hom(m/m², K)`, of dimension 1, so the pairing is perfect | true | none |
| Degenerate Check: `{‖T‖ = 1}` | `T ↦ 1+aε` on `Σ c_n Tⁿ`, `n ∈ ℤ` | `Σ c_n Tⁿ ↦ Σ c_n + aε·Σ n·c_n`, convergent since `‖n·c_n‖ ≤ ‖c_n‖ → 0`; `K°⟨T^{±1}⟩` maps into `K° + Kε` | true, `Lie = K` | none |
| Non-example Check | `μ_p` with `p = 2, 3`; `μ_n` with `n` invertible; `[p]` on `G_m` | `(1+aε)^p = 1 + p·aε = 1` for all `a`; `(1+aε)^n = 1 + naε` forces `a = 0`; `K[T^{±1}]` is free of rank `p` over `K[T^{±p}]`, with `d[p] = 0` | true | none |
| R1.10 (iii), rigid comparison | `G = GL_n` in `Rig_K`; R1.7 (i) | full faithfulness there is unconditional; `r_K(Sp K[ε]) = Spa(K[ε], K° + Kε)`; both sides are `M_n(K)` | true | none |
| R1.10 (v), base change | `G = G_a`, `L/K` complete | `Lie(G) ⊗ L = L = Lie(G_{a,L})`; `K[ε] ⊗̂_K L = L[ε]` with plus ring `L° + Lε`; fibre product by R0.7 case (a), `Spa L` noetherian | true | none |
| Degenerate: trivial group and `n = 1` | `Spa K`; `GL_1 = G_m` | exactly one morphism `Spa K[ε] → Spa K`, so `Lie = 0`; `XY − YX = 0` | true | none |
| Sample: *base-change-stability* (i), used by (v) | `f : G → Spa K` locally of finite type, `g : Spa L → Spa K` | `q : G_L → Spa L` is locally of finite type by (i); existence by *fibre-products-existence* (a) | covers the use | none |
| Sample: R1.8 Compatibility Check (`α_p`), beside R1.10's `μ_p` | `Δ(T)` for `α_p`; `S = T − 1` for `μ_p` | for `α_p`, `T⊗1 + 1⊗T`; for `μ_p`, `S⊗1 + 1⊗S + S⊗S`, which is not primitive; both have `Lie = K` | consistent with R1.10 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R1.10 | RigidAnalyticGeometry §1.1 | on main, "1.1 Presentations and complete topology" | yes | finite algebras over an affinoid are affinoid (`TauCeti.IsAffinoidAlgebra.of_finite`); its Checks include `K⟨T⟩/(T²)` |
| R1.10 | §R0.9 *affinoid-homomorphism-continuous*, supplied by RigidAnalyticGeometry §1.1 | this head; main | yes | automatic continuity, `TauCeti.IsAffinoidAlgebra.continuous_algHom` |
| R1.10 | §R1.7 *rigid-adic-comparison-functor*, *rigid-adic-quasi-separated-equivalence*, supplied by RigidAnalyticGeometry §8.3 | this head; main | yes | (i) is full faithfulness with no quasi-separation; §8.3 says "fully faithful on rigid spaces", with products |
| R1.10 | §R1.8 *analytification-group-objects*, *analytic-invariant-differentials* | this head | yes | `pointsMulEquiv` holds for every affinoid over `(K, K°)`; the equivalence `K ⊗_R (m/m²) ≃ continuousDifferentialFibre` is used as R1.10 states it |
| R1.10 | §R1.9 *affinoid-over-noetherian-base-tft*; §R1.1 *tft-plus-ring-power-bounded*, *rigid-analytic-space* | this head | yes | `B` is `K`-affinoid with `B⁺ = B°`; `Rig_K` as in R1.7 |
| R1.10 | §R0.7 *fibre-products-existence*, *base-change-stability*, *affinoid-fibre-product* | this head | yes | case (a); clause (i); `L[ε]` sheafy |
| R1.10 (iv) | ReductiveGroups Layer 2 (named in apposition, not in *Needs:*) | on main | yes | counit-derivation Lie algebra with bracket `XY − YX` in `GL_n`; R1.10 uses only the Tau Ceti declarations |

- Library: 12 declarations opened at the pin. From Tau Ceti: `TauCeti.AdicSpace.ofPairHomEquiv` (complete Hausdorff sheafy pairs in one universe), `TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor`, `TauCeti.tangentKer`, `TauCeti.derivationMulEquivTangentKer`, `Derivation.instLieAlgebraCounitAlgebra`, `Derivation.bracket_apply` and `Derivation.adDerivation_dualNumber_apply`. From Mathlib: `CategoryTheory.Grp`, `CategoryTheory.Hom.group`, `DualNumber`, `LieRing` and `LieAlgebra`. Every line number in the new table row matches the pin. Three more were opened for C02 and N05.
- Citations: RigidAnalyticGeometry §§1.1 and 8.3 and ReductiveGroups Layer 2 were read on main, and the eleven labels of R1.10's *Needs:* line resolve at this head. No roadmap on main cites §R1.10.
- The record: no layer or heading is removed or retitled. One heading is added, R1.10, the next free id of R1, which the README at the merge base does not mention. `Suggested.lean` is unchanged.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 158 `sorry` warnings and no other message. The file is unchanged since the merge base, so no signature changed and the `#check` comparison was not repeated.
- Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`, with no UPWARD or CYCLE line. No file outside the pull request's ten roadmap folders changes.
- Automatic checks: four checks reported failures, all on untouched text. Three are C01, C02 and N04, and the fourth is the false positive set aside below. The targeted build passed.
- Overlaps: #2772 and #5417 merge cleanly. #4629 conflicts in this README, and the description states the order (the second to merge is rebased on the first). No id cited here is dropped by an open pull request, and this one drops none.
- Downstream use: `Lie(G)` as a finite-dimensional `K`-Lie algebra functorial in analytic groups `G`, 5 clauses: analytic group → R1.8 *analytification-group-objects*; points over `Spa A` → R1.1 *tft-plus-ring-power-bounded* and Mathlib `CategoryTheory.Hom.group`; bracket → R1.10 (i)–(ii) and Mathlib `LieAlgebra`; finite dimension → R1.10 (i) through R1.9; functoriality → R1.10 (iii).

Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV (at this head), PerfectoidSpaces and DiamondsAndVStacks. None of them plans the Lie algebra of an analytic group or dual-number points of adic group objects, so nothing is shared. I also read ReductiveGroups Layer 2, which owns the Lie algebra of an affine group scheme; R1.10 (iv) compares with it through Tau Ceti and does not restate it. LocallyAnalyticDistributionsPartII §2.5 and LocallyAnalyticRepresentationsOfLocalGroups §0.1 treat Lie algebras of p-adic Lie groups and abstract Lie algebras, which are other objects.

Source independence: changed passages only. 7 changed passages (R1.10's definitions, (i)–(v) and its three Checks; the overview sentence; the R1 introduction; the scope line; the dependency sentence) were compared with 0 sources, because the one source they cite, Jantzen 2003, could not be read. The passages use the README's own notation (`Spa A`, `Adic^{lft}_K`, Huber-pair charts), which a text on affine group schemes does not use. The largest share of the README's locators belongs to Huber96, which the change does not cite. Contents were not compared, since the change adds a section to an existing layer and adds no layer.

Research link: the roadmap builds Huber's theory of adic spaces (Huber 1993, 1994, 1996): fibre products, the classes of morphisms, and the comparison with rigid spaces and schemes, on which AdicEtaleGeometry and Parts III–IV rest. R1.10 adds Lie algebras of analytic groups, built as Jantzen (2003, Part I, Ch. 7) builds them for affine group schemes. This rests on the README's overview and References.

## Not verifiable

- Jantzen 2003, Part I, 7.1 (pp. 95–96), 7.7 (pp. 100–101) and 7.9 (p. 102), cited by R1.10 (ii)–(iii): an AMS monograph with no legal open copy. The sources service found none, and I looked no further.
- The seeded sample: none of its fifteen targets lies in changed or affected text, so their locators were not reread. The two that R1.10 relies on (*base-change-stability* (i) and R1.8's Compatibility Check) were checked for that use only.

Automatic checks set aside as false positives: the two code-font names at the end of R0.22 (README lines 8157–8158) were flagged as undeclared, but the README itself introduces them as suggested names of a README target. It does not claim that `Suggested.lean` declares them.

## Source issues

- none

## For the human reviewers

- Not tested: Jantzen 2003 (AMS Mathematical Surveys and Monographs 107) is the only source the change cites (three locators in R1.10). No legal open copy was found, so the wording of R1.10 (ii)–(iii) was not compared with it.
