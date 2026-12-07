# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #4683 at 3a4d0c9)

**Verdict:** needs changes

**Summary.** Changes needed for one finding. Conrad's structure theorem for smooth connected solvable groups (8.3) is an end theorem of the roadmap, and the description's own summary lists it among the top-layer results. It can be stated at the pins with two definitions modelled on `IsSplit` and `IsWound`, but `Suggested.lean` leaves it out and its docstring calls it intermediate. Everything else I checked holds: all fifteen sampled targets match their sources, every Check and convention witness I recomputed is correct, the Lean file elaborates with `sorry` as its only warning, and the dependency check is clean. There is one small correction (two sentences of the description) and one format note. Nothing is left for a human to decide.

## R01 (P2) — Conrad's structure theorem (8.3) is an end theorem that can be stated at the pins, but `Suggested.lean` omits it and calls it intermediate

`Suggested.lean` is the acceptance test, so as it stands the roadmap could be declared finished without its Layer 8 theorem, Con15, Theorem 5.4. That is the main theorem of the source the roadmap cites most. The scope section claims Layer 8 as this roadmap's own, and the description's summary says the top layers give "Conrad's structure theorem for smooth connected solvable groups".

The module docstring (lines 40–46) says the results "reached along the way are intermediate results, not headline theorems". That is not so for 8.3: only 8.4's *Needs:* line uses it, and no layer after 8 depends on Layer 8. The docstring's reason for not stating it ("would need properties (S′) and (W′), split and anisotropic tori, and the semidirect decomposition of the split part") lists definitions, not missing carriers:

- (S′) is `IsSplit` with a second option for the quotient, `CommHopfAlgCat.of k k[T;T⁻¹]` (Mathlib's Hopf structure on Laurent polynomials).
- (W′) is `IsWound` with `k[T;T⁻¹]` in place of `k[x]`.
- Solvability is Tau Ceti's `TauCeti.geometricallySolvablePointsCommHopfAlgProperty`.

With `IsSplitSolvable` and `IsWoundSolvable` defined that way, the following elaborates at the pins with `sorry` as its only warning:

```lean
theorem exists_split_quotient_isWoundSolvable (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : Algebra.Smooth k G) (hc : geometricallyConnectedCommHopfAlgProperty k G.obj)
    (hs : geometricallySolvablePointsCommHopfAlgProperty k G.obj) :
    ∃ (I : HopfIdeal k G) (hI : I.IsNormal),
      IsSplitSolvable (FiniteTypeCommHopfAlgCat.quotient G I) ∧
      (∀ J : HopfIdeal k G, J.IsNormal →
        IsSplitSolvable (FiniteTypeCommHopfAlgCat.quotient G J) → I ≤ J) ∧
      IsWoundSolvable (k := k) (CommHopfAlgCat.coinvariants (H := G.obj) hI)
```

The smallest repair:

- Add the two definitions and this statement of 8.3 (the largest normal (S′) subgroup exists and its quotient has (W′)), and name it in the README at 8.3 and in the summary's list of headline theorems.
- In the docstring, drop "intermediate" for Russell's classification as well: 5.5 is used only by 5.6–5.7. If it stays unstated, say which carrier it lacks.

## C01 — Two sentences of the description claim more than the head and its consumer support

"DrinfeldModulesAndTModulesPartII builds its Anderson t-modules on L{τ} and needs the division and kernel theory, which no other roadmap plans." On main, that roadmap defines t-modules through `Mat_d(L[τ])` with `τc = c^qτ` (its §0, 'Anderson t-modules and logarithmic subspaces'). It never uses right division or the correspondence between kernels and right divisors. The README itself says only that Layers 1–2 give the ring "its structure, division and the kernel correspondence". A correct version: "DrinfeldModulesAndTModulesPartII builds its Anderson t-modules on matrices over L{τ}; this roadmap gives that ring its description by 𝔽_q-linear polynomials, its division and its kernel correspondence, which no other roadmap plans."

"Additivity and division are proved over arbitrary rings." Additivity is proved over commutative rings in which `p = 0` (1.1, `isAdditivePolynomial_iff_isPPolynomial`). A correct version: "Additivity is proved over every commutative ring in which p = 0, and division over arbitrary rings."

## N01 — `τ(0)`, `ρ(0)`, `h(0)` and `g(0)` mean the constant coefficient of an element of `k{F}` (3.3, 3.4, 5.5, 5.6), while the Conventions read `f(x)` as `twistedEval`, whose value at `0` is always `0`

Writing "constant coefficient `a_0`", as the Conventions do for `(Fⁿ, τ)` and as 2.3 does ("constant term 1"), would remove the clash.

## Questions for the author

- Russell's Theorem 2.1 (5.5) looks statable without constructing the Hopf ideal of `(Fⁿ, τ)`. One form: every `k`-group whose base change to some extension is `𝔾_a` is isomorphic to the quotient by a Hopf ideal of `O(𝔾_a²)` whose underlying ideal is spanned by `y^(pⁿ) − twistedEval p τ x`, for some `n` and some `τ` with nonzero constant coefficient. Did you consider stating it? I did not elaborate this form, so I am asking rather than requesting.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 `isAdditivePolynomial_iff_isPPolynomial` | `ℤ/4`, `x²`; `𝔽₂[ε]/ε²`, `εx³`; zero ring; `σ = ∅` | `ℤ/4`: cross term `2xy ≠ 0` while `x²` is a p-polynomial (so `p = 0` is needed); `ε(x²y+xy²) ≠ 0`; zero ring: both sides true; constants: `c = 2c` | holds | none |
| 1.3 `vectorGroupHom_bijective`, `vectorGroupHom_mul` | `[F]·[a]`, `[a]·[F]`; `[[1,F],[0,1]]·[[1,−F],[0,1]]`; `m = 0` | `y↦zᵖ↦(ax)ᵖ = aᵖxᵖ = ev(aᵖF)`; other order `axᵖ = ev(aF)`; product is the identity; one map, one matrix | holds; Mathlib `monomial n r * monomial m s = monomial (n+m) (r·φⁿ s)` gives `F·a = aᵖF` | none |
| `IsSplit`, `IsWound`, `IsSplitPart` | `α_p`, `𝔾_m`, `μ_p`, trivial group | `α_p`: `O ≠ k`, no `𝔾_a` quotient, not split; `k[x]^× = k^×`; `(f−1)ᵖ = 0 ⇒ f = 1`; `V(J) ⊆ V(I) ⇔ I ≤ J` | definitions determine (S), (W) | none |
| 2.2 (Mil15 15.48–15.49; ABCLNP26 §3.1) | `k{F}F ∩ k{F}(F−1)` over `𝔽_p`; ideal `(F, F+t)` over `𝔽_p(t)` | generator `F² − F`; `(F+t) − F = t`, a unit | holds; Mil15 p. 265 matches | none |
| 2.3 kernels (ABCLNP26 3.2–3.4) | `V = 0`, `𝔽_q`; `f = 1+ω²τ` over `𝔽₄`; `f = 1+t⁻¹τ`; `V = 𝔽_p u`, `uᵖ−u = t` | `e_V = x`, `x − x^q`; `ker f = 𝔽₂ω`, `ker fτ = 𝔽₂ω²`; `ker fτ = 0`; coefficient `(1+t/u)⁻¹ ∉ L` | holds; source misprint and error confirmed | none |
| 3.2 (Con15 1.7–1.8; Oes84 V 6.1–6.2, p. 61) | `xᵖ−x`, `xᵖ`, `xᵖ−tyᵖ`, `x²+x` (`p` odd) | `ℤ/p` étale; `α_p`; reduced, not smooth; `{0,−1}`, `−2 ∉ {0,−1}` | holds | none |
| 3.3 (Mil15 15.41–15.50, 3.52) | `U(k{F})`, `U(k{F}/k{F}F)`, `U(k{F}/k{F}(F−1))`; `g = F²−F` over `𝔽_p` | `k[t]`, `k[t]/(tᵖ)`, `k[t]/(tᵖ−t)`; `(xᵖ−x)ᵖ = x^(p²)−xᵖ`, giving `α_p × ℤ/p` | holds; Milne's proof gap is handled in the README | N01 |
| 3.4 extensions (Con15 1.14; Mil15 15.47, 16.10–16.11; Ros23 2.4–2.5) | `Σ_(0<m<p) C_(pᵉ)(mx,x)`; truncated cocycles of degree `p+1…2p−2`; `W₂` over `α_p` | `(p^(pᵉ−1) − 1)x^(pᵉ) ≡ −x^(pᵉ)`; coefficient `(d−i)bᵢ − (i+1)b_(i+1)`, so every `bᵢ = 0`; `C_p` has coefficient 1 at `x·x′^(p−1)` | holds | N01 |
| 3.6 Tits' lemma (Con15 1.11–1.13; Oes84 V 7 Lemme, p. 62) | `n = 1`; `f = yᵖ−x+axᵖ`, `h = (x, y+xᵖ)`; `k(a^(1/p))` | `n = 1`: all three ⇔ `f = 0`; `yᵖ+axᵖ` has no zero, `yᵖ+x^(p²)` has zero `(1,−1)` (also for `p = 2`); `(1,−a^(1/p))` | holds | none |
| 5.2 (Oes84 V 6.3, p. 61; Con15 Ex. 2.5) | perfect `k`, two variables; `f = x` | a zero always exists; trivial group with (W) | holds | none |
| 5.5 forms (Rus70 2.1, 1.1, 2.3, 2.3.1, 2.3.2) | `(F,1−aF)`; `(F²,1+bᵖF)`; `(F⁰,τ)`, `(Fⁿ,1)` | `(1−aF)c = c − acᵖF` in `kᵖ{F}` iff `a ∈ kᵖ`; `τ₁⁽¹⁾ = τ` with `ρ=1, σ=0, c=1`; graph; `k[y]` | holds; printed pp. 528–533 match | R01 docstring wording |
| 6.2 `isWound_iff_forall_not_surjective` (Oes84 V 3.2, pp. 58–59) | `𝔾_a`; trivial group; `𝔾_m` | `id_(k[t])` surjective and `x` nonconstant; `O = k` has no surjection onto `k[t]`; `𝔾_m` is excluded by unipotence | holds, including disconnected `G` | none |
| 6.3 (Con15 Cor. 3.3; Oes84 V 3.3, 3.5, 4.2 b)) | `N = {a=0, bᵖ=cᵖ=0} ⊂ U₃` | conjugate is `(0,b,c+a′b)`; over `k[ε]/εᵖ` the two products are `(1,ε,ε)` and `(1,ε,0)` | holds; smoothness is needed | none |
| 6.4 `exists_isSplitPart`, `isSplitPart_baseChange` (Oes84 V 5, V 7 b); Con15 3.7) | `ℤ/p`; `𝔾_a`; Con15 Ex. 3.8 | split part `1`, quotient `ℤ/p` with (W); split part `𝔾_a`; `U_split = Z` | holds | none |
| 6.5 `isWound_iff_bijective_localizationAway` (Con15 3.4, 3.6) | `h = c ≠ 0`; `h = 0`; `h = t²−a`, `p = 2` | `k[x]`, so it reduces to `IsWound`; `0` is not separable; `x − ax² = t²/(t²−a)²`, a nonconstant point | holds | none |
| 7.3 `action_hom_eq_snd_of_isWound` (Con15 4.4) | `t·x` on `𝔾_a`; `(tᵖx, ty)` on Rosenlicht's group | nontrivial, but `𝔾_a` lacks (W); preserved only when `t^(p²−p) = 1` | holds | none |
| 8.3 (Con15 Thm 5.4), absent | the trial statement of R01 with (S′), (W′) | elaborates; only warning is `sorry` | can be stated, absent | R01 |
| 8.4 (Con15 Prop. 5.11) | `GL_n`; `Res 𝔾_m` | `R = 𝔾_m`, split; `R = G` with split part `𝔾_m` | holds | none |
| 9.1 `compactSpace_points_iff_isWound` (Oes84 VI 1, pp. 63–64) | `𝔾_a`; trivial; Rosenlicht's group, `a = t` over `𝔽_q((t))`; `𝔾_m` | `K` noncompact and `𝔾_a` lacks (W); a point; `p·v(y) = 1 + p·v(x)` impossible; `K^×` noncompact | holds | none |
| 9.2 (Oes84 VI 2.1, p. 64) | `K = 𝔽_p(t)`, `{yᵖ = x − txᵖ}` | `t ∉ Kᵖ`, so (W), so compact at every place | holds | none |
| Consumer DrinfeldModulesAndTModulesPartII §0 | its t-module definition on main | uses `Mat_d(L[τ])`, `τc = c^qτ`; no division or right divisors | convention agrees | C01 |

- Source locators checked against the text: about 110, covering all fifteen sampled targets: Con15 (about 45), Oes84 V–VI (22), Mil15 (30, including 1.9, 2.24–2.29, 3.52, 5.27, 13.55, §13 j, 15.40–15.67, 16.10–16.11), Rus70 (10), ABCLNP26 (5), Ros23 (2). No locator is flagged unverified in the README.
- Library declarations opened at the pins (about 25), among them: Mathlib `SkewPolynomial.monomial_mul_monomial`, `SkewPolynomial.sum`, `Algebra.IsTranscendentalSeparable`, `IsNonarchimedeanLocalField`, `Bialgebra.IsPrimitiveElem`, `SymmetricAlgebra.instBialgebra`; Tau Ceti `smoothUnipotentCommHopfAlgProperty`, `geometricallyConnectedCommHopfAlgProperty`, `torusCommHopfAlgProperty`, `HopfIdeal.IsNormal`, `CommHopfAlgCat.coinvariants`, `GrpObj.Action`, `PointTopology.topology`, `PowerSeries.subst_X_add_X_eq_add_iff(_of_natCast_eq_zero)`, `lazardGcd`, `geometricallySolvablePointsCommHopfAlgProperty`, `exists_isMaximalTorus`, `commonKernelHopfIdeal`, `isNormal_baseChangeHopfIdeal`, `unipotentRadical`, `AdditiveGroup.coordinateHopfAlgebra`, `frobeniusBialgHom`, `comul_ι_pow`.
- Cross-roadmap citations resolved on main (about 35):
  - ReductiveGroups: Three synchronized models; Layers 0–5 (including 'Radical descent and quotient comparison'), 5P, 7 and 9D; 'Native unipotent radical'.
  - ReductiveGroupsPartII: RG2.0.1; RG2.0.2 with its three named items; RG2.0a.1–2.
  - SchemeAndStackFoundations §§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9, 2.10, 2.11.
  - GroupSchemesOverABase §§3.5, 4.5 (with its Checks) and 4.6.
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1, which covers every affine commutative `k`-group.
  - GlobalFields §2.1; AnabelianGeometryAndNonabelianChabauty Layer 2 (a); BordismFormalGroups §§1.1, 1.4; FunctionFieldArithmetic §3.1; HeightsRationalPointsAndObstructions §3.3b.
  - The six declared gaps match the README contracts, and none is already supplied (checked ReductiveGroups Layers 3, 7 and 9D, SchemeAndStackFoundations §0.11, GroupSchemesOverABase §4.5, GlobalFields §2.1).
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 49 roadmaps, 217 edges, 0 problem(s)`. All suppliers are on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else. I compared each of the 16 elaborated types against its README statement: no binder is lost, the generality matches, and the universe restrictions are the ones the Conventions declare. Nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on all nine theorems: none closes, so nothing is padding. The 8.3 probe of R01 elaborates.
- Downstream use: Oesterlé's criterion (9.1), 6 clauses: local field → Mathlib `IsNonarchimedeanLocalField`; characteristic `p` → `CharP`; `k`-group → Tau Ceti `FiniteTypeCommHopfAlgCat`; smooth unipotent → `smoothUnipotentCommHopfAlgProperty`; topology on `G(K)` → `TauCeti.PointTopology.topology` (ReductiveGroupsPartII RG2.0.1); wound → `IsWound` (5.1).
- Downstream use: Tits' split part with separable base change (6.4), 7 clauses: closed subgroup → `TauCeti.HopfIdeal`; (S) → `IsSplit`; largest → `IsSplitPart`; normal → `HopfIdeal.IsNormal`; quotient → `CommHopfAlgCat.coinvariants`; scheme product → `AlgEquiv` onto the tensor product; separable `K` → `Algebra.IsTranscendentalSeparable` with `FiniteTypeCommHopfAlgCat.baseChange` and `CommHopfAlgCat.baseChangeHopfIdeal`.
- Downstream use: morphisms of Anderson t-modules in DrinfeldModulesAndTModulesPartII §0, 4 clauses: `L{τ}` with `τc = c^qτ` → Conventions (Mathlib `SkewPolynomial`, `RingHom.powersMulSemiringAction (iterateFrobenius …)`); homomorphisms `𝔾_aᵈ → 𝔾_aᵉ` as matrices → 1.3 `vectorGroupHom_bijective`; 𝔽_q-linear entries ↔ `L{τ}` → 1.2, entrywise; composition is the matrix product → 1.3 `vectorGroupHom_mul`.

Overlap check: read ReductiveGroups (on main and at the heads of its five open revisions), ReductiveGroupsPartIII and GroupSchemesOverABase. Nothing is shared. ReductiveGroups 9D cites the separable compatibility of the split unipotent radical only in a locator list and states no target for it, so this roadmap owns 6.6. Skew-polynomial matches elsewhere (PadicDifferentialEquationsAndRigidCohomology RD.1.2, ClusterAlgebras) concern derivation-type or localised Ore extensions, which are different objects.

Source independence: 17 passages compared with 6 sources (Con15, Oes84, Mil15, Rus70, ABCLNP26, Ros23). None is shared beyond formula-forced phrases of at most six words, and the proof routes (6.2, 7.3, 9.1, 5.5) are condensed into the roadmap's own words. Largest share: Con15, with 73 of 216 source citations. Contents compared with Con15 §§1–5: independent. Layers 5–8 follow §§2–5 in an order the *Needs:* lines force (6.2 needs 5.3, 7.3 needs 6.3, 8.3 needs 7.3). Layer 4 has no counterpart in Con15, and Layers 3 and 5 take their own scope from Mil15 §15.d, Rus70 and Oes84 V 6.

Research link: Layers 6 and 9 are Tits' structure theory and Oesterlé's compactness criterion (Oesterlé 1984), which feed his Tamagawa-number theorem for unipotent groups over function fields and Conrad's finiteness theorems (Con12). Layer 8 is Conrad's 2015 structure theorem, and Rosengarten's permawound groups (Ros23) build on Layer 3's vanishing-Verschiebung groups. This rests on the README's sources and the texts I read.

## Not verifiable

- Con15, Lemma 1.11: the extraction prints "n> 1". Elsewhere in this extraction "≥" comes out as ">" (Cor. 3.3 "i> 0", Remark 3.10 "n,m > 0"), so the README's "n ≥ 1 as printed" is inferred, not seen.
- Oes84 V 2.4, V 5 and V 7 b): some statement lines are garbled by the OCR (Oes84 lines 1857, 1947, 1995). Their content was confirmed from the legible surrounding lines.
- CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96 and Tit67 are cited by locator only, as attributions; they were not opened.

## Source issues

- **Misprint** in ABCLNP26 at Proposition 3.2 (§3.1.1, p. 14): the source says the kernels range over finite-dimensional subspaces linear over the base field; it should be Galois-stable subspaces linear over `𝔽_q`; affects a stated result.
- **Error** in ABCLNP26 at Remark 3.4 (p. 15): the source says `f` and `fτ` have the same kernel because the `q`-Frobenius permutes each Galois-stable `𝔽_q`-subspace; it should be `τf`, since for `f = 1 + ω²τ` over `𝔽₄` the kernels are `𝔽₂ω` and `𝔽₂ω²`; affects a stated result.
- **Misprint** in ABCLNP26 at §3.1.1 (pp. 14–15): the source calls the bijection "Theorem 3.2" after it and in Proposition 3.3 and Remark 3.4, though it is printed as Proposition 3.2; it should be Proposition 3.2 throughout; affects nothing.
- **Gap** in Mil15 at Proposition 15.50, proof (p. 265): the source treats the cyclic factor `A/Ag` only for `g = 0`, `g = Fʳ` and `g` not divisible by `F`; it should also treat `g = hFʳ` with `r ≥ 1` and `h` nonconstant with nonzero constant term, which gives `α_(pʳ)` times an étale group; affects the proof.
- **Misprint** in Con15 at Lemma 1.12, proof (p. 7): the source orders the exponents decreasingly, then normalises `a_n = 1` by dividing by `a_n^(p^(m_n − m_i))`, a fractional power; it should normalise the coordinate with the largest exponent; affects the proof.
- **Misprint** in Mil15 at Proposition 15.52 (p. 265): the source says "commutative commutative group"; it should say the word once; affects nothing.

## For the human reviewers

- none
