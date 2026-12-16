<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35654#issuecomment-7756523785 -->
Review (claude) of 7f76675

Verdict: needs_changes

**Source independence:** 13 passages compared with 10 sources (Lev02, Vis19, Vis24, BH21, AM11, NSO09, PPR08, Rob15, CD19, MV99), none shared beyond what the mathematics forces (the axiom list of 0.1 and the four steps of 1.1 share runs of at most six words with Vis19 Definition 2.1 and Lev02 §3); largest share Lev02, 23 of 179 locators; contents compared with Lev02 (six sections): independent, since 0.1, 0.2 and 1.1 meet its §§1–3 in an order the needs lines force (0.2 needs 0.1, 1.1 needs 0.2), its §4 has no counterpart, and 0.3–0.5, 1.2 and Layers 2–12 are not in it.

**Research link:** Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8 and 10 that of Du–Vishik (2025). It rests on the README's consumers section and on RSO24 §1 and Vis24 §§1–3.2, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The triangulated structure on the homotopy category of a general stable ∞-category is used three times and supplied nowhere

   An implementer who reaches 12.1 (i) has to produce a Mathlib `CategoryTheory.Triangulated.TStructure` on the homotopy category of SH(S). That structure only makes sense once the homotopy category carries a shift and a `CategoryTheory.Pretriangulated` instance, and the package gives no place to get them from. The same input is needed by the new unit `E5:presentability.8` of `additions/generated-t-structure.md` (its first paragraph: "On the homotopy category, with the triangulated structure induced by stability (§E0.6), it is a Mathlib `CategoryTheory.Triangulated.TStructure` for the shift Σ", with `§E0.6 (*dgNerve_shift_cone_comparison*)` on its needs line) and by 6.4 (iv) of the README ("The homotopy category of SH(S) is triangulated, with shift Σ^(1,0)", line 968, citing *stableMonoidal_homotopyCategory*).

   How I know. EnhancedDerivedSheaves §E0.6 states *dgNerve_shift_cone_comparison* for "a dg category of cochain complexes closed under zero, shifts and mapping cones": for such a dg nerve it identifies the triangulated structure that stability induces with Mathlib's structure on the homotopy category of complexes. SH(S), and the general presentable stable C of the new unit, are not dg nerves of categories of complexes. §E5:abstract.4's *stableMonoidal_homotopyCategory* speaks of "the distinguished triangles of cofibre sequences" of a stable C, so it presupposes the structure; its own needs line again lists only *dgNerve_shift_cone_comparison*. §E0.4 supplies stability, fibres, cofibres and the suspension–loop equivalence, and no triangulated structure. A search of every roadmap on main for Lurie's Theorem 1.1.2.14 finds it cited in those two units and in GeometryOfNumbersAndQuadraticArithmetic §6.1a (for complex models), and stated as a target in none. At the pin, Tau Ceti has `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`) and no pretriangulated instance on the homotopy category of a stable quasicategory; Mathlib has none either. The theorem is not a formality to formalise: it includes the rotation and octahedral axioms for cofibre sequences.

   The smallest change. State it once, in EnhancedDerivedSheaves, in the same addition: a first statement of `E5:presentability.8` (or a unit of its own before it) saying that for a stable quasicategory C in the sense of §E0.4, the homotopy category with shift Σ and with the images of cofibre sequences as distinguished triangles is a Mathlib `CategoryTheory.Pretriangulated` (and triangulated) category, and that for a dg nerve of complexes it is the structure of §E0.6 (HA Theorem 1.1.2.14, p. 27, a locator EnhancedDerivedSheaves already gives in §E5:abstract.4). Then *tStructureOfCoreflective* needs that statement in place of §E0.6, and 6.4 (iv) and 12.1 (i) of the README cite it. Tested on the instance that refuted the original: with it, SH(S) = H•(S)[T⁻¹], which is stable by 6.3 (i) and is no dg nerve, has a homotopy category on which `TStructure` can be written.

**Summary.** The package needs one change before it is accepted. Three statements (the t-structure section it adds to EnhancedDerivedSheaves, and 6.4 (iv) and 12.1 (i) of the README) use the triangulated structure on the homotopy category of an arbitrary stable ∞-category, which no supplier section, no roadmap and neither pinned library states; the section cited for it covers dg nerves of complexes only. Everything else I checked holds: the Lean file elaborates with `sorry` as its only warning, its one theorem is not padding, all 54 library names the README cites resolve at the pins, the dependency check is clean, and the sampled locators agree with the sources. There are six small corrections and three format notes, none blocking.

## C01 — Two packages add different units under the ids E5:presentability.7 and E5:presentability.8

PresentableNCategories (an open pull request, and a package on the board) adds "The internal Hom of PrL" as `E5:presentability.7` and "Spectra as an idempotent algebra of PrL" as `E5:presentability.8` to the same layer of EnhancedDerivedSheaves; this package adds "Pointed objects and the smash product" and "t-structures generated by a small set" under the same two ids. The subjects differ, so nothing is duplicated. The second to merge renumbers its addition and its citations.

## C02 — The README's entry for Higher Algebra omits the proposition that the addition to MotivesAndAlgebraicCycles cites

`additions/big-DM-enhancement.md` rests the presentability of `D∞(ShNisTr k R)` on HA Proposition 1.3.5.21 (p. 129). EnhancedDerivedSheaves §E1.3 proves presentability for sheaves of modules on a ringed site, not for a general Grothendieck abelian category, so the citation is doing real work. The manifest records the locator, and I confirmed it (HA line 4874, printed page 129), but the `[HA]` entry of the README's References (line 2037) does not list it, and MotivesAndAlgebraicCycles does not cite HA at all. Add "Proposition 1.3.5.21 (p. 129)" to that entry, so that the new unit cites a locator one of the two READMEs gives.

## C03 — The addition to MotivesAndAlgebraicCycles cites the model structure without the statement that makes it apply to sheaves with transfers

Cisinski–Déglise Proposition 5.1.12 (p. 171) is about an abelian premotivic category "compatible with an admissible topology" (CD19 line 8154). That sheaves with transfers satisfy this for the Nisnevich topology is the opening of their §11.1 (p. 304; CD19 line 13369, from Proposition 10.3.17 and Corollary 10.3.15). The unit, and the paragraph "Assumed of §4.21" of the README (lines 1987–1998), cite only 5.1.12 and 5.2.16. Add §11.1 (p. 304) to both source lines; the README and MotivesAndAlgebraicCycles already cite that section.

## C04 — The Check of 0.5 compares an integral notion with a notion defined after extending coefficients

Line 317 says that for CH*, numerical triviality "is MotivesAndAlgebraicCycles §0.5's numerical equivalence". There the relation lives on `CH^j(X)_F` for a coefficient field F (rational by that roadmap's convention), while 0.5 is integral. The two agree in this sense: a class of CH*(X) is numerically trivial here exactly when its image in `CH*(X)_ℚ` is so there, because the pairing takes values in the torsion-free group ℤ. A torsion class is numerically trivial here and is zero there. Say "its image in CH*(X)_F" in the Check.

## C05 — Vishik's Definition 2.1 includes the localisation axiom, which 0.1 attributes to it without

0.1 (line 133) cites Vis19 Definition 2.1 for the notion without (EXCI), and 0.4 calls (EXCI) "a named strengthening of 0.1, not part of it". In Vishik's text the axiom is part of Definition 2.1: he writes that the only difference from Levine–Morel's definition is that the localisation axiom is imposed (Vis19 lines 179–181, p. 5), and Vis24 §2 describes Definition 2.1 as Levine–Morel's axioms plus (EXCI). The README's choice to separate the two is sound and matches Lev02. One clause in 0.1 or 0.4 saying that Vishik's "oriented cohomology theory" is 0.1 together with (EXCI) would stop a reader from applying a result of Vis19 or Vis24 to a theory of 0.1 that lacks it.

## C06 — The Conventions put all of Layer 10 over a regular base, while 10.1 builds MGL over any base

Line 76 says "In Layers 9–10 and 12.4, S is moreover regular and separated". The opening of Layer 10 (line 1274) restricts only 10.2 and 10.3, and the Examples of Layer 10 give MGL "over any Noetherian base of finite Krull dimension". Write "In Layer 9, 10.2–10.3 and 12.4" in the Conventions.

## N01 — In the References, Remark 2.2 of Vis19 is on page 6, not page 5

Vis19 line 221. Definition 2.1 and §2.1 are on page 5, as stated.

## N02 — `TauCeti.hazewinkelLift` classifies by ring maps out of ℤ[t₁, t₂, …], not out of BP_*

2.1 cites it for a bijection with ring maps out of BP_* = ℤ_(p)[t₁, t₂, …]; the declaration uses `MvPolynomial ℕ+ ℤ`. The two agree over the rings considered (every prime other than p invertible); one clause would say so.

## N03 — Hoy15 Lemma 2.2 is stated for essentially smooth morphisms, and 12.1 (iv) cites it for smooth ones

Hoy15 line 200. The README's statement is the special case its argument through f_♯ proves; it could say that the source's is wider.

## Questions for the author

- 2.1 (i), the only statement of `Suggested.lean`, is a statement about commutative p-typical formal group laws with no geometry in it. BordismFormalGroups owns p-typical laws, Araki's generators (§1.5) and the ideals I_n (§5.1), and does not state the height ideals in Araki's generators (I searched its README for `heightIdeal` and for Araki's formula). Would it be better placed there, as an addition at the end of its Layer 5 or of §1.5's group, and cited from 2.1? I did not find a rule that settles this, so it is a question.
- StableInfinityCategories, in an open pull request that is not among those whose files I was given, states generated t-structures from the same proposition of Higher Algebra on its own carriers. The addition here goes to a roadmap on main, which comes first; I raise nothing, and note it for whoever reconciles the two.

## Verified sound

**Elaboration.** `lake env lean` on `packages/MotivicHomotopyAndCobordismDictionary/Suggested.lean`, run from the content repository: one message, `declaration uses sorry` at line 57. No `set_option`, no sorried data, two `TauCeti.*` imports, both present at the pin. The elaborated type of `heightIdeal_eq_span_arakiCoeff` carries every binder (`hp`, `hunit`, `[F.IsComm]`, `hF`) and equals README 2.1 (i).

**One-tactic probe** (the file has one sorried theorem): `rfl` fails (not definitionally equal), `simp` makes no progress, `exact F.heightIdeal_eq_span hp n` is a type mismatch (Landweber's coefficients against Araki's), `infer_instance` and `aesop` fail. Not padding. No file of Tau Ceti's `RingTheory/FormalGroup` contains both `arakiCoeff` and a span statement about `heightIdeal`.

**Library names** (the 54 the README cites, and three fields of Mathlib's t-structure, opened at the pins, by `#check` where the module was built and by declaration and namespace in the source file otherwise): all exist under the names and in the files the README gives. Those whose content I relied on: `FormalGroup.heightIdeal` (`TauCeti/RingTheory/FormalGroup/Height/Ideal.lean`: span of the coefficients of `nsmulSeries p` in degrees below `p ^ n`); `FormalGroup.heightIdeal_eq_span`, `heightIdeal_succ_eq_sup_of_sub_mem`, `heightIdeal_zero`, `heightIdeal_one`, `heightIdeal_mono` (same file); `FormalGroup.arakiCoeff`, `arakiCoeff_zero`, `coeff_nsmulSeries_eq_sum_arakiCoeff` (`.../FormalGroup/Araki.lean`; the last needs p-typicality and the units hypothesis, as the README says); `TauCeti.heightIdeal_hazewinkelIntegralFormalGroup` (for n > 0 the ideal is (p) ⊔ span of v_i, i < n); `TauCeti.hazewinkelIntegralFormalGroup_zero` (value `FormalGroup.𝔾ₐ`); `TauCeti.LazardRing.grading` (ℕ-graded, a_ij in degree 2(i + j − 1), by its docstring); Mathlib `CategoryTheory.Triangulated.TStructure` with fields `le_shift : a + n' = n → le n X → le n' (X⟦a⟧)`, `ge_shift`, `ge_one_le : ge 1 ≤ ge 0` (`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`), which is the cohomological indexing 12.1 and the addition describe. The module docstring's claims that the pins lack quasi-projective morphisms and presentable ∞-categories hold (no definition of either in Mathlib or Tau Ceti; `SSet.IsStable` exists, a presentability predicate does not), and EnhancedDerivedSheaves' own Lean file declares none of the missing carriers.

**Headline theorems** (from the Summary): the formal group law of an oriented theory (not statable, named in the docstring with the missing carriers); Brown–Peterson height ideals (stated); the stable motivic homotopy category (not statable, named); KGL and KQ (not statable, named). No statable headline is absent and none is forced through a stand-in. Backticked names of the roadmap's own: one, `heightIdeal_eq_span_arakiCoeff`, declared.

**Dependency check.** Output: `depcheck: 35 roadmaps, 136 edges, 0 problem(s)`. No UPWARD or CYCLE line. All ten suppliers are on main.

**Sources: the seeded sample** (15 targets) and the flagged locators.

- 0.1: Lev02 §1 pp. 57–58 (lines 19–41), Vis19 Definition 2.1 p. 5 (lines 184–209). Axioms, the rank convention of (PB) and the degree shift agree; see C05.
- 0.4: Vis19 (EXCI) p. 6 (line 212), Definition 2.4 p. 7 (line 253), the remark on Ω*, CH*, K₀ against MGL, motivic cohomology and K-theory at §2.1 p. 5 (lines 181–182), characteristic 0 (line 175). Holds.
- 1.1: Lev02 §3 pp. 59–60 (lines 112–137): four steps, the bound r > dim in step 2, the regrading in step 4; Theorem 3.6 p. 59; Theorem 5.13 p. 63. Holds.
- 2.1: the Lean docstring's Vis24 §3.2 (lines 294–296: I(m) = (v₀, …, v_(m−1))). Holds; the route is the README's own.
- 2.2: Vis24 §3.2 pp. 6–7 (lines 255–307): BP, K(p, m), P(m), P{m} and the chain of maps; §1 p. 3 (line 95) for m = ∞; Vis19 Proposition 4.9(2) (line 934). Holds.
- 3.2: BH21 §2.2 p. 13 (lines 647–666): H(S), finite products, the generating maps, f_*; MV99 §3.2 Definition 2.1 on printed p. 106. Holds.
- 5.2: AM11 Definitions 2.1.2, 2.1.4 (p. 10), 2.1.8, Lemmas 2.1.9, 2.1.11, Examples 2.1.6, 2.1.10 (p. 11), curves on p. 12, Theorem 2.4.3. Holds.
- 6.1: Hov01 Definition 1.1 (line 214), Definition 3.1 with "U-spectrum" (line 526); PPR09K Definitions A.25, A.28, A.29, Theorem A.30. Holds.
- 6.3: Rob15 Definition 5.10 p. 101, Corollary 5.11 p. 102 (lines 4656, 4682), Remark 4.17 p. 88; BH21 §4.1 p. 19 (line 948). Holds.
- 7.3: RSO24 §1 (lines 57–61): Λ a localisation of ℤ, later ℤ[1/c]. Holds.
- 8.2: NSO09 §6.2 pp. 16–17 (lines 482–486): the class restricts to the suspended unit; PPR08 Definition 1.2.1 pp. 3–4 (lines 120–127): −Σ(1), and the Chern class there is that of O(−1). Holds.
- 10.1: PPR08 §1.2 p. 3, Example 1.2.3 p. 4, Definition 2.1.1 p. 10, naturality of Thom classes p. 5; SO12 Theorem 5.7 p. 22; BH21 Theorem 16.13 p. 96. Holds.
- 10.2: PPR09K Definition 2.1 and Remark 2.2 p. 5, Remark 2.5 p. 6, Theorem 3.6, Corollary 3.8; the class [O(−1)] − [O] (line 177); BH21 Remark 15.24 p. 90. Holds.
- 10.3: PW18 (7.1) p. 20, Definition 7.1, Theorems 7.2, 7.5 p. 21, Theorem 1.5 p. 4; Sch17 Definition 9.1 p. 77, Theorems 9.6–9.7 p. 81, 9.8 p. 82, 9.10 and Lemma 9.12 p. 85. Holds.
- 11.1: Rob15 Theorem 5.2, Remark 5.3 p. 98, Corollary 5.4, Remark 5.5 p. 99; HA Proposition 4.8.1.10 p. 710; CD19 Definition 11.1.1 (printed p. 304), 11.2.16 (printed pp. 317–318), Definition 11.2.17 (p. 318), Proposition 5.1.12 (p. 171), Definition 5.2.16 (p. 190). The pages of CD19 and MV99 in the README are the printed ones (CD19's file pages run 40 ahead of them; MV99's printed pages run 43 ahead of the file's). Holds; see C03.
- HA Propositions 1.4.4.11 (p. 160), 1.3.5.21 (p. 129), Example 4.8.1.21 (p. 715), Proposition 4.8.2.11 (p. 720), Corollary 4.8.1.12 and Remark 4.8.1.13 (p. 711): all at the stated pages.
- All 28 cited works are in the manifest, each under one key.

**Adversarial table** (values computed on each side).

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| `heightIdeal_eq_span_arakiCoeff` (2.1 (i)) | n = 0; n = 1; p = 2, n = 3 on F_BP; zero ring | n = 0: ⊥ = span ∅. n = 1: span{p} on both sides (a₀ = p). p = 2: log x = x − (v₁/2)x² + …, F = x + y + v₁xy + v₁²(x²y + xy²) + …, [2](x) = 2x + v₁x² + 2v₁²x³ + (v₂ + 4v₁³)x⁴ + …, so c₂ − v₂ = 4v₁³ ∈ (2, v₁) and (2, v₁, v₂ + 4v₁³) = (2, v₁, v₂). Zero ring: both sides ⊥ | holds | none |
| route of 2.1 (i): c_i − a_i ∈ (a₀, …, a_(i−1)) | general | F(G, a_i x^(pⁱ)) = G + a_i x^(pⁱ) + terms of degree > pⁱ, G with coefficients in (a₀, …, a_(i−1)) | holds | none |
| 2.1 (iii): K(p, m) has height m | p-series v_m x^(p^m) | coefficients below p^m: all 0; below p^(m+1): the unit v_m | holds | none |
| 2.1 Check: killing v_i, i ≥ 1 | Araki's recursion | pℓ_n = p^(pⁿ)ℓ_n, so ℓ_n = 0 for n ≥ 1 | holds | none |
| 0.2 (vi): [ℙ¹]_A = −a₁₁ | CH*; K₀[β, β⁻¹] | push-forward of u + v + a₁₁uv: [ℙ¹] = 2[ℙ¹] + a₁₁. CH: a₁₁ = 0, [ℙ¹] = 0 ∈ CH^(−1)(k) = 0. K: a₁₁ = −β, π_*(1) = χ(O)β^(0+1) = β | holds | none |
| 0.3: F = u + v − βuv, c₁ = (1 − L^∨)β⁻¹ | L, M line bundles; ℙ¹ | 1 − L^∨M^∨ = (1 − L^∨) + (1 − M^∨) − (1 − L^∨)(1 − M^∨); π_*c₁(O(1)) = (1 − 0)β⁻¹β = 1 | holds | none |
| 0.1 (PB), degrees | rank 1; zero theory | rank 1: basis {1}, ℙ(L) = X. Zero ring: the zero module is free on any basis | holds | none |
| 0.4 (EXCI) | Z = ∅; Z nonreduced | A_*(∅) = 0 (empty colimit), so j* is an isomorphism; A_*(Z) = A_*(Z_red) since smooth V map through Z_red | holds | none |
| 0.5 numerical quotient | CH* of ℙⁿ; a torsion class | ⟨hⁱ, h^(n−i)⟩ = 1; a torsion class pairs to 0 in ℤ | holds | C04 |
| 1.1 steps 2–4 and Check | ℙ¹ × ℙ¹ with O(1, 0), O(0, 1) | squares of c̃₁ vanish by step 2 (r = 2 > dim ℙ¹); c̃₁c̃₁ gives a point, 1; the diagonal gives [ℙ¹]: [ℙ¹] = 2[ℙ¹] + a₁₁. ϑ[ℙ¹] ∈ CH₁(k) = 0 | holds | none |
| 2.2 P(m), K(p, m) | m = 0, 1, ∞ | I(0) = 0: BP; I(1) = (p): BP/p; BP_*/I(∞) = 𝔽_p with the additive law (Hazewinkel's law at 0) | holds | none |
| 3.1 Check: the square over ℚ | p(s) = s² + 2s on 𝔸¹ ∖ {−1, −2} | p′ = 2s + 2 vanishes only at −1 (removed); p⁻¹(0) = {0, −2}, −2 removed; fibre {0} with residue field ℚ | holds | none |
| 3.2 (i): Day convolution of the product | comma category of X → X₀ × X₁ | (X, X, diagonal) is terminal: a map to it is the pair of components; value F(X) × G(X) | holds | none |
| 4.3 conventions | Gr(0, 0) → Gr(1, 2); Gr(1, 1)² → Gr(2, 3) | new coordinate last: kernels ⟨e₂⟩ and ⟨e₁⟩; first: ⟨e₂⟩ both ways. Block sum: kernels ⟨e₃⟩ and ⟨e₂⟩; runs: ⟨e₃, e₄⟩ both ways. Base point: e₁ ↦ 1, e₂ ↦ 0 is [1 : 0] = ∞ | holds | none |
| 5.2 | Spec L, L ≠ k finite separable; 𝔾_m; real conic | π₀ = Spec L has no k-point; units of O(U)[t] = units of O(U) for reduced U; no real point | holds | none |
| 6.1, 6.2 | A = S⁰; truncated suspension prespectrum; C = Δ[0] | Ω_A = id; Map(F_m(A^∧m ∧ X), E) = Map(X, Ω_A^m E_m) = Map(X, E₀); level 0 is ∗ against X | holds | none |
| 6.3 Σ^(p,q) | (2, 1), (1, 1), (1, 0) | (S¹)^∧(p−2q) ∧ T^∧q: T; S⁻¹ ∧ T ≃ 𝔾_m; S¹ | holds | none |
| 7.2 bidegrees | m = 1, 2, 4 | Hopf construction S^(4m−1,2m) → S^(2m,m): (1, 1), (3, 2), (7, 4); real points of h: θ ↦ [cos θ : sin θ], degree ±2 | holds | none |
| 7.3 (i) | M = {1}; M = powers of 2; m_i = μ₁ ⋯ μ_i | identity; colimit along 2; every m = μ_k divides m_j for j ≥ k | holds | none |
| 8.2 (iii): F ↦ −F(−x, −y) | x + y − βxy; KGL | −(−x − y − βxy) = x + y + βxy. On K₀: here c(L) = 1 − L^∨; in PPR08 c(L) = β(L^∨ − 1), from c(O(−1)) = (−β)([O] − [O(1)]) | holds | none |
| 10.2: Bott class and −b | levels (−1)ⁿ | (−1)^(n+1)b = (−b)(−1)ⁿ; b = [O] − [O(−1)] = [O₀], push-forward [O_S] | holds | none |
| 10.3: th = uβ, levels uⁿ | bonding maps | u^(n+1)β = (uβ)uⁿ; H(F(β) ∪ x) = β ∪ H(x) | holds | none |
| 10.3 (i), 12.4 Check | p = q = 0 over a field | KQ^(0,0)(k) = π₀KO^[0](k) = GW(k); [𝟙, kq] = [𝟙, KQ] since 𝟙 is very effective | holds | none |
| 11.2 (iv) | reduced motive of ℙ^N | Hom(R(i)[2i], R(1)[2 + s]) = Hom(R(i−1)[2i−2], R[s]) = reduced H^*(𝔾_m^∧(i−1), R) = 0 for i ≥ 2; lim¹ term Hom(R(1)[2], R(1)[1]) = Hom(R, R[−1]) = 0 | holds | none |
| 12.1 (i), indexing | 𝟙, Σ^(1,0)𝟙, Σ^(−1,0)𝟙 | `le_shift` with a = 1: 𝟙 ∈ le 0 gives Σ𝟙 ∈ le (−1); a = −1 gives Σ⁻¹𝟙 ∈ le 1; SH_(≤n) = ge (−n) | indexing holds; the structure it is stated on is not supplied | R01 |
| addition E5:presentability.8 | G = ∅; G = {S}; G = {ΣⁿS}; ge-reading | C⟨∅⟩ = 0; connective spectra, [ΣⁿS, E] = π_n E; all of Sp; `ge_shift` with a = −1 and `ge_one_le` would put Σ⁻¹S in C′, but π₋₁(Σ⁻¹S) = ℤ | statements hold; triangulated structure not supplied | R01 |
| addition E5:presentability.7 | C = Spaces; finite sets with 2 and 3 points | (X × Y)₊: 2·3 + 1 = 7 points; S⁰ ∧ S⁰ has 2 points, S⁰ × S⁰ has 4 | holds | none |
| addition 4.21 | two-point scheme; ℤ → ℤ/2; R → 0; R(1) | M(S × S) = R⁴; ℤ/2 ⊗^L ℤ/2 has ℤ/2 in degrees 0 and −1; zero functor; M(X)(1) is a summand of M(X × 𝔾_m)[−1], Hom(L(1), R[n]) = 0 against Hom(R, R) = R | holds | C02, C03 |

**Supplier citations** (every section is new in this package; each cited section was opened in the roadmap on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicVectorBundles §4.2 | yes | yes | relative Spec as a right adjoint |
| 0.2 | BordismFormalGroups §1.2 | yes | yes | Lazard ring |
| 0.2 | BordismFormalGroups §1.3 | yes | yes | invariant differential |
| 0.3 | SchemeAndStackFoundations §5.1 | yes | yes | Chow groups |
| 0.3 | SchemeAndStackFoundations §5.2 | yes | yes | proper push-forward, flat pullback, localisation |
| 0.3 | SchemeAndStackFoundations §5.3 | yes | yes | first Chern class |
| 0.3 | SchemeAndStackFoundations §5.4 | yes | yes | projective bundles; it records the comparison with the quotient convention |
| 0.3 | SchemeAndStackFoundations §5.5 | yes | yes | refined Gysin maps |
| 0.3 | SchemeAndStackFoundations §5.6 | yes | yes | intersection products on smooth varieties |
| 0.3 | SchemeAndStackFoundations §5.7 | yes | yes | K₀, G₀ and the K-theoretic push-forward |
| 0.3 | SchemeAndStackFoundations §5.13 | yes | yes | `chow_affine_bundle` |
| 0.3 | SchemeKTheoryOperations §5.2 | yes | yes | regular K-theory |
| 0.3 | SchemeKTheoryOperations §5.5 | yes | yes | projective bundle equivalence |
| 0.5 | MotivesAndAlgebraicCycles §0.5 | yes | yes, with coefficients | C04 |
| 1.1 | SchemeAndStackFoundations §5.2 | yes | yes | |
| 1.1 | SchemeAndStackFoundations §5.3 | yes | yes | |
| 2.1 | BordismFormalGroups §1.5 | yes | yes | p-typical laws, Araki's generators |
| 2.1 | BordismFormalGroups §5.1 | yes | yes | I_n = (p, v₁, …, v_(n−1)) |
| 3.1 | SchemeAndStackFoundations §2.12 | yes | yes | |
| 3.1 | SchemeAndStackFoundations §2.13 | yes | yes | squares and the sheaf criterion |
| 3.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | *spaceSheaves* |
| 3.1 | SchemeKTheoryOperations §4.12 | yes | yes | cited as the same argument, not consumed |
| 3.2 | GeneralizedCohomology §2.11 | yes | yes | Day convolution by left Kan extension, with its universal property |
| 3.2 | EnhancedDerivedSheaves §E0.3 | yes | yes | |
| 3.2 | EnhancedDerivedSheaves §E0.8 | yes | yes | *presheaf_isPresentable*, *isPresentable_iff_accessibleLocalization* |
| 3.2 | EnhancedDerivedSheaves §E2.7 | yes | yes | |
| 3.2 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization*, *adjointFunctorTheorem* |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | tensor-compatible localization |
| 3.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects* |
| 3.2 | SchemeKTheoryOperations §6.9 | yes | yes | the pointed A¹-homotopy category over a regular base; Check only |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.7 | in the addition | yes | reviewed below |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor* |
| 3.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.13 | yes | yes | `ofZariski` |
| 4.2 | AlgebraicVectorBundles §4.2 | yes | yes | |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes | Quot schemes |
| 4.3 | SchemeKTheoryOperations §6.9 | yes | yes | infinite Grassmannian over a regular base |
| 5.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | truncations |
| 6.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit_right* |
| 6.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 6.1 | EnhancedDerivedSheaves §E0.3 | yes | yes | |
| 6.2 | EnhancedDerivedSheaves §E3.2 | yes | yes | *localization_mapEquiv* |
| 6.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *spectra* |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversion*, with the cyclic-permutation hypothesis for the telescope |
| 6.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E3.3 | yes | yes | *exact_preservesColimits_iff_coproducts* |
| 6.4 | EnhancedDerivedSheaves §E5:abstract.4 | yes | no, for (iv) | the monoidal descent is stated; the triangulated structure is presupposed: R01 |
| 7.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *operadicAlgebras*, *commutativeAlgebras* |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §1.6 | yes | yes | resolution property |
| 9.1 | SchemeKTheoryOperations §2.1 | yes | yes | K(X) |
| 9.1 | SchemeKTheoryOperations §4.12 | yes | yes | descent on squares for presheaves of spectra |
| 9.1 | SchemeKTheoryOperations §5.2 | yes | yes | A¹-invariance on regular schemes |
| 9.1 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §6.9 | yes | yes | representability by ℤ × Gr; Check only |
| 9.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | coherent nerve, Spaces |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.4 | yes | yes | |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes | yes | dg categories with duality |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | 6.10.1 the triangle GW^[r] → K → GW^[r+1], 6.10.2 the periodicity, both with 2 invertible |
| 9.2 | SchemeKTheoryOperations §1.6 | yes | yes | |
| 9.2 | SchemeKTheoryOperations §4.2 | yes | yes | excision on elementary squares |
| 9.2 | SchemeKTheoryOperations §5.2 | yes | yes | |
| 9.2 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.2 | yes | yes | Check only |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.5 | yes | yes | Check only |
| 9.2 | QuadraticFormInvariants §4A | yes | yes | `TauCeti.WittGrothendieckRing` |
| 10.2 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 10.2 | SchemeKTheoryOperations §6.9 | yes | yes | Check only |
| 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | |
| 10.3 | QuadraticFormInvariants §4A | yes | yes | |
| 11.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes | unbounded DM_eff, compact generation |
| 11.1 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation |
| 11.1 | MotivesAndAlgebraicCycles §4.11 | yes | yes | cyclic condition over a perfect field, DM_gm |
| 11.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes | M(𝔾_m) |
| 11.1 | MotivesAndAlgebraicCycles §4.21 | in the addition | yes | reviewed below |
| 11.1 | GeneralizedCohomology §2.11 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversionUniversal* |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | in the addition | yes | *smashProduct_universal* |
| 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | relative adjunctions |
| 11.2 | MotivesAndAlgebraicCycles §4.4 | yes | yes | |
| 11.2 | MotivesAndAlgebraicCycles §4.6 | yes | yes | Hom into local complexes as hypercohomology |
| 11.2 | MotivesAndAlgebraicCycles §4.9 | yes | yes | |
| 11.2 | MotivesAndAlgebraicCycles §4.12 | yes | yes | M(ℙⁿ) over a perfect field |
| 11.2 | MotivesAndAlgebraicCycles §4.18 | yes | yes | its Check: CH^b(X) ⊗ R ≃ Hom(M(X), R(b)[2b]) |
| 11.2 | MotivesAndAlgebraicCycles §4.21 | in the addition | yes | |
| 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 12.1 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | no | the Mathlib t-structure needs the triangulated structure: R01 |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | yes | *generatedSubcategory_localizing* |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | |
| 12.3 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | yes | *generatedSubcategory* |
| 12.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *presentableCoreflector* |
| addition E5:presentability.7 | EnhancedDerivedSheaves §§E0.3, E0.4, E3.2, E5:abstract.2, E5:abstract.3, E5:presentability.2 | yes | yes | |
| addition E5:presentability.8 | EnhancedDerivedSheaves §E0.6 | yes | no | dg nerves of complexes only: R01 |
| addition E5:presentability.8 | EnhancedDerivedSheaves §§E0.4, E3.2, E5:presentability.2 | yes | yes | |
| addition 4.21 | MotivesAndAlgebraicCycles §§4.2, 4.3, 4.6, 4.9, 4.12 | yes | yes | |
| addition 4.21 | EnhancedDerivedSheaves §E1.3 | yes | yes for stability and the homotopy category of a Grothendieck abelian category; presentability there is for ringed sites | the unit cites HA for presentability: C02 |
| addition 4.21 | EnhancedDerivedSheaves §§E3.2, E5:abstract.3, E5:presentability.1 | yes | yes | |

**The three additions.** Placement and ids: `E5:presentability.6` is the last unit of its layer on main and `4.20` the last of Layer 4 of MotivesAndAlgebraicCycles; neither README mentions the new ids; the units take the form of the layers' last units (a `###` heading with bold-labelled statements; a `###` heading with prose, source parentheses and labelled Checks). None carries a record line, a gap or a hidden span. Each belongs to its supplier's subject and is stated in its generality (any presentably symmetric monoidal C; any presentable stable C and small G; any field and coefficient ring, with perfectness only in (iv)). Sources: Robalo Corollary 5.4 and Remark 5.5 (p. 99) and HA Example 4.8.1.21, Propositions 4.8.2.11 and 1.4.4.11 are in the README's References and say what the units say (Rob15 lines 4570–4588; HA lines 27230, 27413, 6013). The route of `E5:presentability.8` for the orthogonal and for the case closed under Σ⁻¹ follows from what it cites, apart from R01.

**Duplication audit.** Mathlib and Tau Ceti: no statement of the Lean theorem; no smash product on pointed objects of a presentable ∞-category, no generated t-structure, no ∞-categorical DM. Roadmaps on main and at open heads, searched by object (oriented cohomology theories, algebraic cobordism, motivic spaces, SH, KGL, MGL, slices, very effective spectra, A¹-connectedness, free theories, T-spectra): no other owner. SchemeKTheoryOperations §6.9 owns the pointed A¹-homotopy category, the infinite Grassmannian and K-representability over a regular base as preliminary targets; this roadmap states the general-base forms, says so in its scope section, and cites §6.9 in Checks. BordismFormalGroups owns the Lazard ring, p-typical laws, Araki's generators and invariant ideals; 2.1 cites them and adds one statement (see the first question). No id this README cites is dropped by an open pull request; no other pull request changes this roadmap; it is no second copy of a roadmap on main.

Overlap check: read BordismFormalGroups, MotivesAndAlgebraicCyclesPartII, EnhancedDerivedSheaves, QuasicoherentSheavesOnPrestacks; shared: the Lazard ring, p-typical laws and I_n (owner BordismFormalGroups, cited here); pointed objects with the smash product and generated t-structures (owner EnhancedDerivedSheaves, through this package's additions); nothing shared with MotivesAndAlgebraicCyclesPartII (Berkovich motives) or QuasicoherentSheavesOnPrestacks.

**Completeness and form.** Every layer has its dependencies; every target has hypotheses and a locator or a derivation; no machine path, pull-request number, date or process word in the README, the Lean file, the manifest or the additions; mathematics in Unicode. The organisation is the roadmap's own: thirteen layers named by their mathematics, none after a source's chapter.

Downstream use: KGL^(2n,n)(X) ≅ K₀(X) for S regular, Noetherian, separated of finite Krull dimension, X ∈ Sm_S, n ∈ ℤ, 6 clauses: the base → Conventions and Layer 9; Sm_S → 3.1; SH(S) → 6.3 (EnhancedDerivedSheaves *tensorInversion*); KGL → 10.2 with 9.1 (SchemeKTheoryOperations §§2.1, 4.12, 5.2, 5.5); E^(p,q)(X) → 7.1; the isomorphism → 10.2 (i)–(ii).

Downstream use: π_(0,0)kq = GW(k) for a field k of characteristic not 2, 5 clauses: KQ → 10.3 with 9.2 (GeometryOfNumbersAndQuadraticArithmetic §§6.8a, 6.10); the very effective cover → 12.3 (addition E5:presentability.8, EnhancedDerivedSheaves §E3.2); π_(p,q) → 7.1; GW(k) → Tau Ceti `TauCeti.WittGrothendieckRing`; the identification → 12.4 (i) and 10.3 (i).

Downstream use: the homotopy t-structure of SH(S) as a Mathlib `TStructure`, 4 clauses: the generators → 12.1; the connective part and truncations → addition E5:presentability.8; the indexing → 12.1 (i); the pretriangulated homotopy category of SH(S) → no provider (R01).

Downstream use: P(m)*_Num(X) for X smooth projective over a field of characteristic 0, 5 clauses: Ω_* → 1.1; the free theory → 1.2; I(m) → 2.1 (Tau Ceti height ideals); the degree pairing → 0.5; the ring structure and push-forwards of Ω* as an oriented theory → the hypothesis of 1.2 (i), which the README states as cited from Lev02 Theorem 3.6 and not proved.

In Lean: the one statement statable at the pins is in the file and elaborates; the others are named in the module docstring with reasons that hold against the suppliers as they are now.

Source independence: 13 passages compared with 10 sources (Lev02, Vis19, Vis24, BH21, AM11, NSO09, PPR08, Rob15, CD19, MV99), none shared beyond what the mathematics forces (the axiom list of 0.1 and the four steps of 1.1 share runs of at most six words with Vis19 Definition 2.1 and Lev02 §3); largest share Lev02, 23 of 179 locators; contents compared with Lev02 (six sections): independent, since 0.1, 0.2 and 1.1 meet its §§1–3 in an order the needs lines force (0.2 needs 0.1, 1.1 needs 0.2), its §4 has no counterpart, and 0.3–0.5, 1.2 and Layers 2–12 are not in it.

Research link: Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8 and 10 that of Du–Vishik (2025). It rests on the README's consumers section and on RSO24 §1 and Vis24 §§1–3.2, which I read.

## Not verifiable

- LM07 (Levine–Morel, *Algebraic Cobordism*): recorded as uncertified, behind a paywall. Definition 1.1.2 and Chapter 2 were not read. Both are corroborated by texts I did read: Vis19 p. 5 and Vis24 §2 quote Definition 1.1.2, and Lev02 §3 gives the construction.
- The unsampled locators of DI13, Voe02, Bac17, ARO20, LP09, DV25, Fas25, LS25 and AHI25 were checked only for the existence of the cited numbers where I searched (DI13 Remarks 2.8, 4.3, Example 2.12, Definition 4.7; Voe02 p. 2 of the file for SH^eff; Bac17 Proposition 4; ARO20 (1.6), Definition 2.1, Remark 2.2), not line by line.
- Ownership against open pull requests was checked through the search of all open heads, and by reading only the closest roadmaps named above.

Automatic checks set aside as false positives: the unresolved citation of MotivesAndAlgebraicCycles §4.21 is the unit this package adds to that roadmap, so it resolves once the addition is applied.

## Source issues

- **Misprint** in PPR09K at the paragraph before Corollary 3.8, printed page 18: the source says the spectrum satisfies the conditions of a definition whose cross-reference was left unresolved; it should be Definition 2.1; affects nothing.

## For the human reviewers

- Scope: the README says (lines 11–13) that no representability, universality or computation theorem is proved; the roadmap is definitions with checked examples, and its one Lean statement is a formal-group-law identity (`Suggested.lean` line 57).
- Scope: algebraic cobordism as an oriented theory, and everything built on it in Layers 1–2, is conditional on Levine–Morel's theorem in characteristic 0, which 1.1 and 1.2 (i) cite and do not prove.
- Not tested: LM07 is cited by locator without its text (manifest status uncertified); the two locators into it were not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7f76675dd1be37bbf14dc6becbb0b3fcc9c5d74b", "job": "REV-PKG-MotivicHomotopyAndCobordismDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
