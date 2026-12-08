# Review of LocalUniformization (pull request #4741 at cc422b5)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding and both small corrections of the previous review, and a full second pass found no stated result, Check, Lean statement, sampled locator or supplier citation that needs a change. There are no findings and no small corrections, and one format note (a suggested extra bullet in §1.2), which does not block. Nothing is left for a human to decide beyond the final approval; the logarithmic form of §6.2 rests on the declared supplier gap in ResolutionOfSingularitiesCharacteristicZero §7.7, which is a stated contract.

## N01 — §1.2 could record that `α ↦ val_{y,α}(f)` is continuous on `ℝ_{≥0}^d`.

Jonsson–Mustaţă, Proposition 3.1 states this continuity with the valuation, and the consumers the README names for §1.2 (spaces of real valuations, model functions) use it. It follows from the stated formula: for a fixed admissible expansion the minimum of `⟨α, β⟩` is attained on the finitely many minimal exponents (Dickson's lemma), so it is a minimum of finitely many linear functions. One more bullet in §1.2 saying so would save a consumer from re-deriving it.

## Verified sound

Repairs of the previous review, checked on this head:

- R01 (the second Check of §1.1): repaired. The Check now reads "no exponent has degree `e = 2` and the coefficient `x` has residue `0`, so the lowest-degree part of this expansion is `0`, although `x² ≠ 0`". Recomputed: `e = ord(x²) = 2`, the expansion has only the exponent `(1, 0)`, so the degree-2 sum is empty.
- C01 (the description's dependency paragraph): repaired. It now lists the five suppliers on main and the two open ones, and says of the six other roadmaps named that none is a prerequisite; this agrees with the roadmap names found in the README (12 on main or open, plus LogCalabiYauPairs).
- C02 (GroebnerGeometry §4.2): repaired. §1.1's *Needs:* line, the Layer 1 dependencies, the scope section and a new supplier-contract entry cite §4.2; that section on main constructs `gr_I R` and the generator map from `(R/I)[X_i]` as cited.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.3 inequality (`rationalRank_add_trdeg_le_ringKrullDim`) | order valuation; `(1,√2)`; arc; `R = K`; order ∘ `(y/x)`-adic; non-Noetherian `V` | `1+1=2`; `2+0=2`; `1+0<2`; `0+0=0`; `2+0=2`; `rr 2 > dim 1` | holds; Noetherian needed | none |
| 0.3 equality and third clause (`free_and_fg_of_rationalRank_add_trdeg_eq`) | `(1,√2)`; order ∘ `(y/x)`-adic | `Γ=ℤ+ℤ√2≅ℤ²`, `κ_V=k`; `v(x)=(1,0)`, `v(y)=(1,1)`, `h+trdeg=2+0=2`, `Γ≅ℤ²` lex | holds; HS06 6.6.7 (3) "discrete" is `ℤⁿ` lex | none |
| 0.4 dimension formula | `k[x,y]_(x)`; `k[x,y]_(x,y)` | `1+1=2`; `2+0=2`; equality in 0.3 ⇔ `rr+trdeg(κ_V/k)=trdeg(F/k)` | holds | none |
| 1.1 lowest-degree part; Checks | `y=(1+x)y−xy`; `x²=x·x` | both give `Y`; non-admissible: degree-2 part `0`, `x̄=0` | holds; Check 2 now true | none |
| 1.2 (`existsUnique_monomialValuation`) | `α=(1,√2)`, `(1,1)`, `(1,0)`; `ℤ_(p)[y]`, `(1,½)`, `(0,1)`; `d=0` | `val(y²−x³)=2√2`, `2`; `val(x+y)=0`, `x+y∉(x)`; `val(p−y²)=1`; `y`-adic on `ℚ(y)`; trivial | holds | none |
| 1.2 minimality with zero weights | `k[x,y,z]`, `α=(1,0,0)`, competitor weights `(1,1,0)` in `(x,y−z,z)` | competitor `w(y−z)=1 > 0 = val(y−z)`; `{val ≥ c}∩R` is the monomial ideal, so `val ≤ w` | holds | none |
| 1.3 order valuation, Sally | `k[x,y]_(x,y) ⊊ k[x,y/x]_(x,y/x)`; `k[x,y]_(x)` | `mS=xS`, `ℓ=1<2`; dimension `1`, `m_S∩R=(x)≠m` | holds; equal dimension needed | none |
| 2.2 monoidal transforms | `(1,√2)`; order valuation; centre `(x²,y²)` | `v(y/x)=√2−1>0`, dim 2; dim 1; residue `k(w) ⊊ k(y/x)`, not a DVR | holds | none |
| 2.3 fourth assertion | `z²=xy`, `p=(x,z)`; `z²=xy²` | `a=y`: `x=y(z/y)²`, `k[y,z/y]`; `a=y²`: `k[y,z/y²]`; `(y,z,x)`: `z′²=x′y` | holds | none |
| 2.5 quasi-monomial ⇒ equality | order valuation, `(1,√2)`; arc | `1+1=2`, `2+0=2` on `R`; arc `1+0<2` | holds | none |
| 3.1 the three properties | `(1,√2)`, `f=(x,y)`; `x+y`, order valuation | `x∤y` in `R`, `y=x·(y/x)`; `x(1+y/x)`, `1+y/x` unit | holds | none |
| 3.2 (`hasLocalUniformization_tfae`) | trivial `V`; cusp; double blow-up of `A²`; `xy=0`, `I=(x)`; non-reduced `Y` in (d) | all forms true at generic point; `(x,y)(x²,y)=(x³,xy,y²)`; `A[I/x]=k[x]`; regular stalk forces a domain | holds | none |
| 3.3 (`IsUniformizable`) | `A¹_ℚ`; `(x²,y²)` on `A²`; trivial `V` | nonzero ideals invertible; `(x²)`, `(y²)` on `Bl_0`; every blow-up regular at generic point | holds | none |
| 3.4 uniformizability over a base | `k(x)`, `Z={x+x²}`; `x^p−t` over `𝔽_p(t)`; `R=V_E` | `x(1+x)`; smooth, `κ_V=k(t^{1/p})`; `O_{X,x}=V_E` | holds | none |
| 3.5 étale ascent | `ℚ(t)(√(1+t))`; `ℚ(t)(√t)` | in henselization, étale; `e=2`, not inertial | holds; KK05 5.1, KK09 3.7 | none |
| 4.1 Perron transforms | `(1,√2)`, `M₁=z₂`, `M₂=z₁²`; equal values | `M₁=z₁′z₂′²`, `M₂=z₁′²z₂′²`; `z₁`, `z₂` incomparable | holds | none |
| 4.2 positive bases | `ℤ+ℤ√2`, `√2−1`; `ℤ²` lex, `(1,−5)` | `(0,1)` in `(1,√2−1)`; `(1,0)` in `((1,−5),(0,1))`, det `1` | holds | none |
| 5.1 (`exists_smooth_model_of_abhyankar`) | `(1,√2)` on `k(x,y)`; trivial `V=F`; `x^p−t` | `A²`, dim `2=rr`; `S=F`, `n=0`; `L=k(t^{1/p})`, residue `L` | holds | none |
| 5.3 very good parameters | `(1,√2)`; order valuation | `x,y` basis of `Γ`, `κ=k`; `k[x,y/x]_(x)`, `r₁=1`, `κ=k(y/x)` | holds; C22 1.1–1.3 | none |
| 5.4 quasi-monomial ⇔ equality | order valuation; arc; trivial `v` | `1+1=2`; `1+0<2`; `R=F`, `0=0` | holds | none |
| 5.5 density | basic open set with `aᵢ∉V₀`; `k(x)` | `aᵢ⁻¹∈q⊂m_V`; `rr=1`, `trdeg=n−1`; all valuations uniformizable | holds | none |
| 5.6 inertial generation | `x^p−t`; `ℚ(√x)` | `F=K(x)`, `κ_V/K` inseparable; `T={√x}`, `e(F/ℚ(x))=2` | holds as narrowed | none |
| 6.1, 6.2 (`exists_smooth_model_of_charZero`, `isUniformizable_of_charZero`) | cusp over `ℚ`; `V=F`; resolution centres | `t=y/x`, `A¹_ℚ`; `S=F` only then; centres miss the generic point, ideal `≠ ⊥` | holds | none |
| 6.4 (the two dimension-three theorems) | cone `z²=xy`; doubled-vertex `xy=zw`; blow-up dimension | chart `y′=z′w′≅A³`; `ht Q ≤ ht P` by Cohen | holds | none |
| 7.1 (`hasLocalUniformization_of_height_one`) | `A` a field; `s=∅`; `z²=xy` | `S=K` regular; `adjoin A ∅ ≅ A` gives `R_p`; `r` generators, `ht p + dim R/p ≤ dim R` | holds; NS14 1.1–1.3 | none |
| 7.2 key lemma | `A²`, `Y=V(y)`; cone, `Y=V(x,z)` | `a=1`; `a=y`: `x=z′²y`, `k[y,z′]`, `V(z′)≅Y`; `Bl_(x,z)` charts `k[x,w]`, `k[u,y]` | holds | none |
| 7.3 (`isUniformizable_of_height_one`) | induced valuation trivial on `k(Y)`; lex on `A²` | height 0 uniformizable at the generic point, so height-one hypothesis suffices; constituents of height 1 | holds | none |

- Downstream use: monomial valuation of a regular local ring (plan consumers NormalizedLinksAndModelFunctions, WeightedBlowUps), 7 clauses: regular local ring → Mathlib `IsRegularLocalRing`; parameters → §1.2 (`hy`, `hd`); weights → `Fin d → ℝ`, `hα`; real valuation → Mathlib `AddValuation K (WithTop ℝ)`; value on expansions → §1.1 with §1.2; least such valuation → §1.2; centre, value group, residue field → §1.2 bullets.
- Downstream use: quasi-monomial exactly when Abhyankar (README consumers, §§2.5, 5.4), 6 clauses: algebraic local ring → Conventions (`Algebra.EssFiniteType`); domination → `Dominates`; quasi-monomial → §2.5 on §§1.2, 2.1; equality → §0.3; ⇒ → §2.5 with IntegralClosureOfIdealsAndReductionsPartII §8.1; ⇐ → §5.3 with §0.4.
- Downstream use: reduction to height one for arguments over Riemann–Zariski spaces (README consumers, Layer 7), 5 clauses: class and closure → hypotheses of `hasLocalUniformization_of_height_one`; centred → `Dominates`; height → Mathlib `ringKrullDim`; local blow-up → `IsLocalBlowup`; regular → `IsRegularLocalRing`.
- Source locators read at the text: 52. HS06 (11), KK05 (9), T24 (8), C22 (8), NS14 (7), KK09 (3), K00 (3), stacks (3), JM12 (2), MN15 (3), and one each of dMN20, Te14, NS16, T13, ELS03.
- Library declarations opened at the pins: `TauCeti.AlgebraicGeometry.IsModification` and `.birational` (TauCeti/AlgebraicGeometry/Morphisms/Modification/Basic.lean); `exists_blowup_extension`, `isProper_blowupToBase` (TauCeti/AlgebraicGeometry/Blowup); `Algebra.IsTranscendentalSeparable`, `Algebra.IsSeparablyGenerated` (Mathlib/FieldTheory/TranscendentalSeparable.lean); `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial` (Mathlib/RingTheory/Unramified/LocalStructure.lean); `ValuationSubring.isMax_toLocalSubring`; `TauCeti.SmoothPair.AlgebraicChart`. A further 15 cited names were confirmed present. No Abhyankar inequality for local rings, monomial valuation, quasi-excellence or strict-normal-crossings carrier exists at either pin (Tau Ceti's `Abhyankar.lean` is Abhyankar's lemma on ramification).
- Cross-roadmap citations resolved, 22 sections: GroebnerGeometry §4.2; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12, PA.1.3; DefectOfValuedFields §§2.1, 2.3, 8.1, 8.4 and IntegralClosureOfIdealsAndReductionsPartII §§8.1, 9.6, 12.2, 12.5, 12.7, 12.9 at their open heads; LogCalabiYauPairs §3.2 at its open head; ArcTopologyAndDescent §0.7; EllipticKTheory §6.4; LogicAndDefinabilityInNumberTheoryPartII §1.3b.
- Declared gap `principalization-by-blowups`: same slug in the plan and under the supplier's contract; precise and minimal, since §7.7 on main states a projective birational modification and not a composite of blow-ups centred over `V(J)`.
- Dependency check: `depcheck: 46 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder. The automatic checks all passed on this head.
- Elaboration: `Suggested.lean` gives 11 warnings, all `sorry`, no error. On a probe copy, `rfl`, `simp` and `infer_instance` close none of the 11 theorems. `#check @name` for the 18 declarations: every binder present, each type agreeing with its README statement; nothing changed.
- Overlap check: read DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, IntegralClosureOfIdealsAndReductionsPartII, LogicAndDefinabilityInNumberTheoryPartII, NashBlowups, and also ArcTopologyAndDescent §0.7 and LogCalabiYauPairs §3.2. Shared: monomial valuations with integer weights on `k[X₁, …, X_d]` (owner IntegralClosureOfIdealsAndReductionsPartII §12.9) and at strata of a normal crossings divisor (owner LogCalabiYauPairs §3.2), both special cases of §1.2, owned here in general; smooth approximation of characteristic-zero valuation algebras as a filtered colimit (owner ArcTopologyAndDescent §0.7), a different statement from the model form of §6.1 owned here. DefectOfValuedFields and IntegralClosureOfIdealsAndReductionsPartII place local uniformization and quasi-monomial valuations outside their scope. No package is under review on the board.

Source independence: 52 locator passages and 6 further prose passages (the definitions of §§2.1, 3.3, 3.4, the statements of §§4.2 and 7.2, the docstring of `IsUniformizable`) compared with 15 sources, none shared beyond hypothesis lists; the longest common run is 7 words (T24 Lemma 2.2.6, T24 line 294). Largest share KK05, 17 of 122 locator mentions; contents compared with KK05 §§1–5: independent (Layers 4–5 draw on its §§4–5 together with C22, dMN20, KK09 and K00, and no run of layers maps onto its sections).

Research link: Layers 5 and 7 state Knaf–Kuhlmann (2005), Cutkosky (2022) and the height-one reductions of Novacoski–Spivakovsky (2014) and Temkin (2024), current approaches to local uniformization in positive characteristic; §1.2 is the monomial valuation of Jonsson–Mustaţă (2012) and Mustaţă–Nicaise (2015). Rests on the README and the sources read.

## Not verifiable

- A65 §4 Theorem 2, A56v Lemma 12, Z40 Theorem 2, Z44r Theorem U1, E79: recorded as uncertified, cited by locator only; not opened.
- Journal numbering of T24, NS14, C22, T13, K00 and KK09: locators were checked against the arXiv versions in hand (KK09 is cited by its v1 numbering, as the README says).
- The planned consumers (NormalizedLinksAndModelFunctions, WeightedBlowUps) exist nowhere yet, so what they require of §1.2 could not be read.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv v1, p. 6): the source says smooth uniformizability over the valuation ring of the base makes the residue extension separable; it should claim only that the function field extension is separable (the `(x^p − t)`-adic place of `𝔽_p(t)(x)` is a counterexample); affects a stated result.
- **Gap** in T24 at Definition 2.1.9 with the conventions of §1.3 (arXiv v2, pp. 3–5): the source lets a blow-up have any closed subscheme as centre, including the whole scheme, whose blow-up is empty; it should require a centre missing the generic point, otherwise no valuation is uniformizable; affects a stated result.
- **Misprint** in KK05 at §4, case (3) (p. 842): the source says that when the residue field is transcendental over that of the base ring one may take `R′ = R`; it should be `R′` equal to the valuation ring on `K`, the last quadratic transform; affects the proof.
- **Misprint** in KK05 at Theorem 1.1 (p. 835): the source asks every element of the finite set to be a monomial; it should ask this of the nonzero elements, since zero is not a monomial; affects nothing.
- **Misprint** in C22 at Theorem 1.2 (2) (arXiv v3, p. 3): the source allows any ideal of `R`; it should be a nonzero ideal, since the zero ideal is generated by no monomial; affects nothing.

## For the human reviewers

- none
