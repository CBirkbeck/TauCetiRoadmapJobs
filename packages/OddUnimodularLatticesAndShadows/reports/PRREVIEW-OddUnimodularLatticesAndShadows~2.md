# Review of OddUnimodularLatticesAndShadows (pull request #7220 at 8e9b8ed)
**Verdict:** needs changes

**Summary.** Changes are needed. The folder is unchanged since the previous review, so its three findings stand and none is repaired: the Rains–Sloane bound is stated for every rank n ≥ 1 although it fails in rank 23 (the shorter Leech lattice has minimum 3); §1.2 and `Suggested.lean` restate theta constants and laws that the pinned Tau Ceti already defines and proves; and two Summary headlines that can be stated at the pins are missing from `Suggested.lean`. Every other statement was recomputed and holds. There are five small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P1) — The Rains–Sloane bound is stated for every rank n ≥ 1, but it fails in rank 23

Not repaired: the passages are as they were. An implementer is asked to prove a false statement, and the acceptance test `exists_ne_zero_norm_sq_le` (`Suggested.lean`, line 181) cannot be proved, since its only rank hypothesis is `0 < finrank ℝ E`. §5.2 (lines 551–553) says a unimodular lattice "of rank `n ≥ 1` has a nonzero vector of norm at most `2⌊n/24⌋ + 2`", and the Summary (lines 29–30) says the same, with the rank-23 bound added as a further clause and not as an exception.

At n = 23 the bound is 2⌊23/24⌋ + 2 = 2, while the shorter Leech lattice O₂₃ is unimodular of rank 23 with least norm 3. The roadmap says so itself: the Check at line 585 states that the bound fails for O₂₃, the Check at line 476 gives N₂(O₂₃) = 0, and the route at line 576 reaches its contradiction only "unless `n = 23`". Rains and Sloane's Theorem 1 carries the exception ("unless n = 23", RainsSloane98 line 54), and their Remark (1) names O₂₃ as the reason.

The smallest change: state the first clause for n ≥ 1 with n ≠ 23, in the Summary, in §5.2 and in Lean as an added hypothesis `(h23 : finrank ℝ E ≠ 23)`. That statement elaborates at the pins.

## R02 (P2) — §1.2 sets as targets theta constants and laws that the pinned Tau Ceti already has, and `Suggested.lean` defines its own copies

Not repaired. `delta₈`, `xi` and Hecke's theorem are built on `theta₂`, `theta₃`, `theta₄` (`Suggested.lean`, lines 45–53), parallel to `TauCeti.jacobiThetaTwo`, `TauCeti.jacobiThetaThree`, `TauCeti.jacobiThetaFour` of `TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.lean`. An implementer must first bridge the copies or reprove the laws for them. The objects are the same: `theta₂ τ = TauCeti.jacobiThetaTwo 0 τ` closes by one `simp` with `jacobiThetaTwo_def` and `thetaMultiplier_def` (elaborated), and `theta₄ τ = jacobiTheta (τ + 1) = Σ (−1)ᵐ 𝔮^{m²}` is `jacobiThetaFour 0 τ`.

§1.2 (lines 116–125) asks to "prove" laws the pin proves for every `z`, hence at `z = 0`:
- holomorphy: `TauCeti.differentiableOn_uncurry_jacobiThetaTwo` and its companions;
- `τ ↦ τ + 1`: `jacobiThetaTwo_add_one`, `jacobiThetaThree_add_one`, `jacobiThetaFour_add_one`;
- inversion with the principal `(−iτ)^{1/2}`: `jacobiThetaTwo_neg_inv`, `jacobiThetaThree_neg_inv`, `jacobiThetaFour_neg_inv`;
- nonvanishing: `jacobiThetaTwo_zero_ne_zero`, `jacobiThetaThree_zero_ne_zero`, `jacobiThetaFour_zero_ne_zero`;
- Jacobi's identity: `jacobiThetaThree_zero_pow_four`.

None of these is listed under "From Tau Ceti" (lines 650–678), which names only `TauCeti.jacobiTheta_ne_zero`.

The smallest change: define `theta₂` and `theta₄` as the values at `z = 0` of Tau Ceti's functions (or use those directly); name the declarations above in §1.2 and in the supplier contracts; and keep as targets of §1.2 only what the pin lacks, namely the three laws at the cusp `1`, the expansions with integer coefficients and the bound on `|θ₂|`.

## R03 (P2) — Two Summary headlines that can be stated at the pins are missing from `Suggested.lean`, and its docstring does not say so

Not repaired. The first is the classification in rank less than 12: the Summary lists it (lines 26–28) and §4.3 promises it "in both models" (lines 486–488), but the Lean file has no such statement. The second is Hecke's theorem: the Summary (lines 15–19) includes the constant term 1, the shadow formula and the degree `(n − m)/8`, while `existsUnique_polynomial_thetaSeries` (lines 127–131) states only existence and uniqueness in degree at most `⌊n/8⌋`.

Both are statable. The two statements below elaborate against the file's own definitions once `TauCeti.LinearAlgebra.IntegralLattice.PosDef.SmallRankUnimodular` is imported; the constant term is `P.coeff 0 = 1`, and the degree clause needs only `IsCharacteristic` and `natDegree`. Add them, or name in the module docstring what is left out and why.

```lean
theorem nonempty_isometry_of_finrank_lt_twelve {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L : TauCeti.IntegralLattice V) (hpos : L.IsPosDef) (hL : L.IsUnimodular)
    (hn : finrank ℤ L < 12) :
    Nonempty (TauCeti.IntegralLattice.Isometry
      (TauCeti.IntegralLattice.unitLattice (Fin (finrank ℤ L))) L) ∨
    Nonempty (TauCeti.IntegralLattice.Isometry
      ((TauCeti.IntegralLattice.unitLattice (Fin (finrank ℤ L - 8))).orthogonalSum
        TauCeti.IntegralLattice.typeE₈RootLattice) L) := by sorry

theorem shadowTheta_eq_polynomial (hL : ZLattice.IsUnimodular L) (P : Polynomial ℤ)
    (hP : ∀ τ : ℍ, ZLattice.thetaSeries L τ =
      theta₃ τ ^ finrank ℝ E * (P.map (Int.castRingHom ℂ)).eval (xi τ)) (τ : ℍ) :
    shadowTheta L τ = theta₂ τ ^ finrank ℝ E *
      (P.map (Int.castRingHom ℂ)).eval (xi ((ModularGroup.T * ModularGroup.S) • τ)) := by sorry
```

## C01 — The Liouville statement of §1.4 is Mathlib's weight-zero theorem once boundedness at the cusps is shown

The route at lines 185–194 rebuilds the reduction to level one by symmetric functions over the three cosets. Mathlib's `ModularForm.eq_const_of_weight_zero` (`Mathlib/NumberTheory/ModularForms/NormTrace.lean`) proves that a modular form of weight 0 on any arithmetic subgroup is constant by that reduction, and `Mathlib/NumberTheory/ModularForms/ArithmeticSubgroups.lean` gives the instance for a finite-index subgroup of `SL(2, ℤ)`, so it applies to `Γ_θ`. What §1.4 still has to prove is boundedness at every cusp from the two hypotheses. Cite the declaration in the route and on the *Needs:* line. The sentence "Mathlib has no theta group and no modular form on it" (line 648) can be read as saying Mathlib's `ModularForm` cannot be used on `Γ_θ`; "Mathlib has no theta group" is enough.

## C02 — Layers 1 and 2, §3.1 and the reduction bullet of §4.1 carry no locator, though the cited sources state these results

A reader cannot check these statements against the literature the README already lists. The locators are: for §1.1, Elkies, *A characterization of the ℤⁿ lattice*, the paragraph introducing `Γ⁺` (index 3, index 2 over `Γ(2)`, the description modulo 2); for §2.1 at `v = 0` and unimodular `L`, the same paper, eq. (8); for §2.3, its eqs. (11), (17) and (20), and Rains–Sloane §4, eq. (16), for the factor `(det L)^{1/2}`; for the norms of the shadow in §2.2, Rains–Sloane Theorem 7 and Remark (1) after it; for §3.1, eq. (23) and the proof of the Theorem in Elkies' first paper. The fourth bullet of §4.1 (line 412) is cited to the first paper, which does not state it; it is the first paragraph of "Estimates for unimodular lattices" in *Lattices and codes with long shadows*.

## C03 — The pull request description misstates the hypothesis of Elkies' bound on vectors of norm 2

The description says "his bound on vectors of norm 2 for shadow minimum `n − 8`". §4.2 proves `N₂ ≥ 2n(23 − n)` for every unimodular lattice without vectors of norm 1; equality holds exactly when the least characteristic norm is `n − 8` or more, and the least norm of the shadow is then `(n − 8)/4`. Text that would be right: "his bound `N₂ ≥ 2n(23 − n)` for lattices without vectors of norm 1, with equality exactly when no characteristic vector has norm less than `n − 8`". Once R01 is repaired the last clause should read "the Rains–Sloane bound on the minimum, with its exception in rank 23".

## C04 — `metadata.toml` lacks the line `core = true`

The file holds only `topic = "math.NT"`. The roadmap is number theory (lattices, theta series, modular forms on the theta group), which the repository's README counts among the core areas, and a core roadmap without the key is passed over by workers that choose their own work. Add `core = true` after the topic line.

## C05 — The Check of §5.2 says the bound is "attained" in rank 1 by `ℤ`, whose least norm is 1 and not 2

Lines 580–582 list rank 1 among the ranks where the bound is attained, with "least norm `1 ≤ 2`" in parentheses: the bound `2` holds there strictly. Say that it is attained in ranks 8 and 24 and holds strictly in rank 1; after R01, that O₂₃ attains the exceptional bound 3.

## N01 — `levelOne_weight_zero_const` (lines 203 and 647) is `ModularFormClass.levelOne_weight_zero_const` in Mathlib; the name is given without its namespace.

## N02 — IntegralLattices units are cited as "milestone 1L" and "milestones 1L and 6C" (lines 281, 329, 442, 501, 504, 517, 621)

On *Needs:* lines and in Dependencies paragraphs the house form is the roadmap's name with a sign, `IntegralLattices §1L` and `IntegralLattices §§1L and 6C`, as other roadmaps on main cite these units.

## N03 — The third form of §4.1 spells out the parity condition that Tau Ceti names `LinearMap.BilinForm.IsCharacteristic`

The definition is in `TauCeti/LinearAlgebra/BilinearForm/Characteristic.lean` (`∀ x, 2 ∣ B w x − B x x`). Using it in `exists_basis_bilin_eq_ite`, or noting the equivalence in §4.1, would tie the statement to the library's lemmas on characteristic elements.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 theta group | T, TS, ST²S⁻¹, (TS)T(TS)⁻¹, six classes mod 2 | T: ab=1; TS=(1 −1;1 0): ab=−1; ST²S⁻¹=(1 0;−2 1); (TS)T(TS)⁻¹=(0 1;−1 2)=S⁻¹T⁻², fixes 1; 2 of 6 classes pass | holds; index 3, cusps of widths 2 and 1 | none |
| 1.2 theta constants | τ=i; cusp 1; θ₂⁸ | θ₃(1−1/τ)=θ₄(−1/τ)=(−iτ)^{1/2}θ₂; (e^{πi/4})⁴=−1; θ₂⁸=256q(1+8q+⋯); θ₃ⁿ: 2n, 2n(n−1) | holds | R02 |
| 1.3 Δ₈, ξ | expansions, cusp 1, products | Δ₈: 1, −8, 28, −64; ξ: 1, −24, 300; Δ₈(1−1/τ)=−τ⁴θ₃⁴θ₄⁴/16; −4096qξ♭=1−24q+276q²; ξ♭θ₂²⁴=−2¹²η(2τ)²⁴ | holds | none |
| 1.4 polynomials in ξ | F=ξ, 1/ξ, 1/ξ+ξ | ξ: P=X, lead (−4096)(−1/4096)=1; (1/ξ)♭→0 but 1/ξ unbounded at ∞; 1/ξ+ξ meets d=1 at cusp 1 only | holds | C01 |
| 2.1 inversion, every rank | ℤ with v=0, ½; n=2k; τ=i | Poisson: f̂(m)=(−iτ)^{n/2}e^{πi⟨m,m⟩τ}; v=½ gives (−iτ)^{1/2}θ₄; both sides Θ_L(i) at τ=i | holds | none |
| 2.2 shadow | ℤ, E₈, D₁₂⁺, √2ℤ | S(ℤ)=ℤ+½; D₁₂⁺: 2e₁ characteristic, glue norm 3 odd, 24 vectors of norm 4; √2ℤ: S=ℤ/√2, index 2 | holds | none |
| 2.3 shadow theta | ℤ, E₈, √2ℤ | 2.1 at L^∨, v=s: covol L·(i/τ)^{n/2}Θ_L(1−1/τ); √2ℤ: √2(i/τ)^{1/2}(−iτ/2)^{1/2}=1 | holds | none |
| 3.1 invariant ratio | E₈, ℤⁿ | R♭=Θ_S/θ₂ⁿ; E₈: k=1, limit 1/256; ℤⁿ: k=0, limit 2ⁿ/2ⁿ=1 | holds | none |
| 3.2 Hecke | E₈, D₁₂⁺, ℤ⊕E₈, O₂₄, n=0 | c₂=N₂−2n(n−1)−c₁(2n−24); N′: E₈ 1, D₁₂⁺ 24; O₂₄: c₂=−1104+1152=48, N′₈=48; n=0: P=1 | holds | R03 |
| 4.1 Elkies, ℤⁿ | n<8, E₈⊕ℤⁿ⁻⁸, (1)⊕(−1), √3ℤ, n=0 | m≡n (8), 0≤m≤n ⇒ m=n; (0;1,…,1) norm n−8; a²−b² unbounded below; √3ℤ: least 3≥1 | holds | none |
| 4.2 Elkies, Theorem 1 | E₈, D₁₂⁺, E₈², O₂₃, Leech, n=0, n≥24 | 240=2·8·15; 264=2·12·11; 480−224=2⁸; O₂₃: 2¹²·23=94208; N₃=8n(n−8)(28−n)/3 rederived: 4600, 2048; n≥24: both sides of the iff false | holds | none |
| 4.3 rank < 12 | n₀=9, 10, 11, 12 | 2^{n₀−11}n₀ = 9/4, 5, 11 (not even integers); 24 for D₁₂⁺ | holds | R03 |
| 5.1 coefficient γ_{2μ} | n=8, n≤23, n=23, n=24 | γ₂=144−384=−240; γ₂=2n(n+1)−48n=−2n(23−n); n=23: l=μ=1, r₁(2)=0; n=24: μ=2, j=2, r₂₄(2)>0 | holds | none |
| 5.2 Rains–Sloane | n=23 (O₂₃), 24, 8, 1 | n=23: bound 2, least norm 3; Leech 4=4; E₈ 2=2; ℤ 1<2; β formula and −qξ♭′/ξ♭=1+24Σ(2k−1)q^{2k−1}/(1−q^{2k−1}) rederived | FALSE at n=23 | R01, C05 |
| Lean `mem_thetaGroup_iff`, `index_thetaGroup` | six classes mod 2 | Even(ab)∧Even(cd) holds for 1 and S only; index 6/2=3 | holds | none |
| Lean `card_norm_sq_eq_two_eq_iff` | n=0, 8, 24 | n=0: 0=0, 0≤0+8; n=8: 240=240, m=0; n=24: left false (N₂≥0>−48), right false (d≤1 would force N₂<0) | holds | none |
| Lean `card_isCharacteristic_norm_sq_add_eight` | n=0, 8, 12 | 0=2⁰·0; 2¹¹·1=2⁸·8; 2¹¹·24=2¹²·12 | holds | none |
| Lean `exists_basis_bilin_eq_ite` | rank 0, (1), E₈ form | rank 0: empty basis; (1): w odd, 1≤w²; E₈: w=0 characteristic, 8≤0 fails, hypothesis excludes it | holds | N03 |
| Lean `theta₂`, `theta₄` | unfold | e^{πiτ/4}·jacobiTheta₂(τ/2, τ)=Σe^{πi(m+½)²τ}; equals `jacobiThetaTwo 0 τ` by one `simp` | Tau Ceti's object | R02 |

- Previous findings at this head: R01, R02, R03 not repaired (no line of the folder changed); its small corrections and format notes are carried, with two added (C04, C05).
- Source locators checked against the text: 12 (Elkies95a: Introduction, the Γ⁺ paragraph, eqs. (8), (11), (17), (20), the Theorem and its proof; Elkies95b: Theorem 1, eqs. (8)–(11), the paragraph after the list of lattices, eq. (12); RainsSloane98: Theorem 1 with Remark (1), §4 eq. (16), Theorem 7, Corollary 3, §6 proof of Theorem 1).
- Library declarations opened at the pins: Mathlib `ModularGroup.S`, `ModularGroup.T`, `CongruenceSubgroup.Gamma`, `jacobiTheta_T_sq_smul`, `jacobiTheta_S_smul`, `hasSum_nat_jacobiTheta`, `differentiableAt_jacobiTheta`, `ModularFormClass.levelOne_weight_zero_const`, `ModularForm.eq_const_of_weight_zero`, the `IsArithmetic` instance; Tau Ceti: all 22 names of "From Tau Ceti" found in the files given (`ZLattice.thetaCoset_S_smul` assumes `finrank ℝ E = 2 * k`), the theta-function declarations of R02, `LinearMap.BilinForm.IsCharacteristic`, `IsPosDef.nonempty_isometry_of_isUnimodular_of_finrank_le_nine`.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only. `#check @name` types compared with the README for the headline declarations: no binder lost. In a probe copy of the file the two statements of R03 and the Rains–Sloane bound with `n ≠ 23` elaborate; one-tactic probes (`simp`, `decide`) fail on `index_thetaGroup`, `xi_smul` and `mem_shadow_iff_isCharacteristic`, so they are not padding.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Changes outside the pull request's own folders: none.
- Downstream use: Elkies' theorem in Mathlib's vocabulary (FourManifolds §5.4 at this head), 6 clauses: free of finite rank → Mathlib `Module.Free`, `Module.Finite`; symmetric and positive → hypotheses; unimodular → `Function.Bijective B`; characteristic → inline parity condition; least norm ≥ n → hypothesis `h`, supplied there by BauerFurutaInvariants §3.2 applied to `−Q_M`; orthonormal basis → §4.1.
- Downstream use: Rains–Sloane bound, 5 clauses: unimodular → `ZLattice.IsUnimodular`; rank → `finrank`; shadow series → §2.3; coefficient argument → §§3.2, 5.1 and FormalLagrangeInversion §§4.3, 4.4; exception in rank 23 → missing (R01).
- Downstream use: Hecke's theorem, 5 clauses: θ₃ → `jacobiTheta`; ξ → §1.3; Θ_L → `ZLattice.thetaSeries`; P ∈ ℤ[X] → Mathlib `Polynomial`; shadow and degree clauses → statable, absent (R03).

Overlap check: read ThetaSeries, HalfIntegralWeightModularForms, LatticePackingsAndPerfectForms, BarnesWallLattices, and the suppliers IntegralLattices, SpecialFunctionsTheta and ModularFormsPartII. Theta series and the even-rank inversion: ThetaSeries, cited. Rational characteristic vectors and rank ≤ 9: IntegralLattices 1L, 6C, cited. `λ(1 − λ)/16` and its product: ModularFormsPartII §6.8, cited; that section names the theta group but sets no target on it. Hecke's theorem of LatticePackingsAndPerfectForms is the one on theta series with harmonic coefficients, a different statement. No roadmap on main or open states the shadow, Elkies' theorems or the Rains–Sloane bound. Nothing is owned twice.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsTheta §1.3 | yes | yes | `τ ↦ τ + 1` |
| 1.2 | SpecialFunctionsTheta §2.2 | yes | yes | quartic identity |
| 1.2 | SpecialFunctionsTheta §3.1 | yes | yes | inversion, principal root |
| 1.2, 1.3 | SpecialFunctionsTheta §4.2 | yes | yes | products, theta constants |
| 1.3 | ModularFormsPartII §6.8 | yes | yes | product in the nome `exp(πiτ)` |
| 2.1 | ThetaSeries §1.1 | yes | yes | Poisson summation |
| 2.1 | ThetaSeries §1.4 | yes | yes | dual-lattice transport |
| 2.1 | ThetaSeries §1.6 | yes | yes | Gaussian in every rank with `cpow`; `(τ/i)^{−n/2}` at `−1/τ` is `(−iτ)^{n/2}` |
| 2.1, 2.2 | ThetaSeries §2.3 | yes | yes | covolume of the dual |
| 2.1, 2.3 | ThetaSeries §3.1 | yes | yes | convergence |
| 2.2 | ThetaSeries §2.1 | yes | yes | predicates |
| 2.2, 4.1 | ThetaSeries §2.4 | yes | yes | comparison of models |
| 2.2 | IntegralLattices 1L | yes | yes | van der Blij |
| 2.3, 3.1, 3.2 | ThetaSeries §3.3 | yes | yes | nome expansion, bounded at `i∞` |
| 2.3 | ThetaSeries §3.4 | yes | yes | orthogonal sums |
| 2.3, 3.1, 4.1 | ThetaSeries §3.5 | yes | yes | `Θ_ℤ = jacobiTheta`, `ℤⁿ` |
| 2.3, 3.1 | ThetaSeries §4.1 | yes | yes | period 2 for integral `L` |
| 4.1, 4.3 | IntegralLattices 6C | yes | yes | rank ≤ 9, uniqueness of `E₈` |
| 5.1, 5.2 | FormalLagrangeInversion §4.3 | yes | yes | `ℚ`-algebra corollary |
| 5.2 | FormalLagrangeInversion §4.4 | yes | yes | applied to `H·(1 − Xφ′/φ)`: `H(f)(1 − Xφ′(f))` since `f = Xφ(f)` |

Source independence: 10 passages compared with 3 sources (Summary, §§1.1, 2.3, 4.1–4.3, 5.1, 5.2 statements and routes, two docstrings), none shared beyond theorem statements the mathematics forces; largest share RainsSloane98, 3 of 7 locators in the layers; contents compared with RainsSloane98 §§1–7: independent.

Research link: Layer 4 is Elkies' characterisation of ℤⁿ (Elkies 1995), which with Seiberg–Witten theory reproves Donaldson's diagonalisation theorem (Elkies95a, Introduction) and which FourManifolds §5.4 uses; Layer 5 is the bound of Rains and Sloane (1998) from shadow theory. Rests on the sources read.

Scope: mainstream mathematics — Elkies, Math. Res. Lett. 2 (1995), 321–326 and 643–651; Rains–Sloane, J. Number Theory 73 (1998), 359–389; Conway–Sloane, Springer 1993; journal references verified on the arXiv abstract pages; no cited author is the pull request's author.

## Not verifiable

- Conway–Sloane, *Sphere Packings, Lattices and Groups*, Chapter 7, Theorem 7 and pp. 416–417: no open copy; the locators agree with Elkies' citations of the book (Elkies95b line 60, Elkies95a line 192).
- Serre, *A Course in Arithmetic*, Chapter V: no open copy; Elkies cites Ch. V, Thm. 2 for the same congruence (Elkies95a line 92).

Automatic checks set aside as false positives: the scan for TeX-only subscripts flagged the formulas of §2.3 (lines 291–292 and 296); the first is a code span that runs over two lines and the second is inside a fenced block indented in a list item, so both are already code.

## Source issues

- **Misprint** in Elkies95b at eq. (12), the discussion after the list of fourteen lattices: the source says the congruence holds for every even unimodular lattice without norm-1 vectors, excepting two even lattices of rank 16; it should be every integral unimodular lattice without norm-1 vectors, with those two exceptions; affects nothing.

## For the human reviewers

- none
