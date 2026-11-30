# Review of NilsequenceEquidistribution (pull request #3272 at 31271bc)

**Verdict:** needs changes

**Summary.** Changes are needed: two headline statements are false as written. The conclusion of Leng's theorem (3.1) is stated with kernels of `ℝ/ℤ`-valued characters, which always contain `Γ`, so it can never hold; and the Lean definition of `δ`-equidistribution admits a negative Lipschitz constant, which makes the Lean forms of 3.2 and 4.3 false on a one-point nilmanifold. Six further findings concern the Fourier approximation bound of 0.3, the non-strict hypothesis of 0.4, the Lean form of 4.1 (a stand-in that is provable trivially on `ℝ²`), a second owner for Ruzsa covering, a `sorry` inside a definition, and a wrong formula in the basepoint route. There are five small corrections and three format notes; two points are left for the human reviewers.

## R01 (P1) — In 3.1 the conclusion quantifies over the kernels of `ℝ/ℤ`-valued characters, which contain `Γ`, so the second alternative is never satisfiable and the theorem as stated is false

Convention 6 (README line 99) makes a horizontal character a homomorphism `η : G → ℝ/ℤ` trivial on `Γ`, and the theorem (line 458) asks for `ξ([[[w₁, w₂], …], w_t]) = 0` "for all `w₁, …, w_t ∈ ⋂_j ker η_j`". Every `γ ∈ Γ` lies in each such kernel, and `ξ` is a nonzero frequency on `G_(t)`, so it is nonzero on some `t`-fold commutator of lattice elements. Witness: `G = ℝ`, `Γ = ℤ`, `t = 1`, `ξ = id`, `F = e(x)`, `g ≡ 0`. The average is `1 ≥ δ`; every admissible `η(x) = kx mod 1` has `1 ∈ ker η` and `ξ(1) = 1 ≠ 0`; so the theorem would force `min N_i ≤ (M/δ)^{C d^E}` for every box. The Lean statement has the same defect (`Suggested.lean` line 333: `(∀ i j, η j (w i) = 1) → ξ (…) = 0` with `η j : G →* Multiplicative UnitAddCircle`); I checked in a scratch copy that `IsHorizontalCharacter` gives `η j (w i) = 1` for all lattice-valued `w`. Leng and LSS use real-valued characters and their connected kernels (Leng line 187 ff., Definition 2.9 at Leng line 438; LSS line 907 ff.: "orthogonal to all of `η₁, …, η_r`"), and the README's own Check for `G = ℝ` ("`η = x`", kernel `0`) only works with the real kernel.

The smallest change: in 3.1 (and in the summary bullet, line 18) take the kernel of the real lift `x ↦ k_j · ψ(x)`, for instance "for all `w_i` with `k_j · ψ(w_i) = 0` for every `j`"; in Lean replace `η j (w i) = 1` by `∑ l, (k j l : ℝ) * P.coord (w i) l = 0` for the integer vectors `k j` of `HorizSizeLE`. The same reading is needed in 2.3 (the kernel is a rational, hence connected, subgroup), 2.5 lemma I (`G̃ = ⋂_j ker η_j`) and 4.2; one sentence in Convention 6 fixing "`ker η` means the kernel of the real lift" would cover them.

## R02 (P1) — `IsEquidistributedOn` quantifies over all real `L`, including `L < 0`; on a one-point quotient nothing is then `δ`-equidistributed, and the Lean forms of 3.2 and 4.3 are false

The definition (`Suggested.lean` lines 247–252) asks `‖avg − ∫F‖ ≤ δ * (A + L)` for every `F`, `A`, `L` with `‖F‖ ≤ A` and `‖F x − F y‖ ≤ L * nilDist x y`. When `G` is trivial, `nilDist = 0`, so `F = 0`, `A = 0`, `L = −1` satisfies the hypotheses and the conclusion reads `0 ≤ −δ`. I proved `¬ IsEquidistributedOn P μ g S δ` for `[Subsingleton G]` and `0 < δ` in a scratch copy of the file. Consequences:

- `exists_horizontalCharacter_of_not_equidistributed` (line 341) is false at `d = 0`: the hypothesis `¬ IsEquidistributedOn …` holds, the only character is trivial, and `∃ i, N i ≤ (M/δ)^(C * 0^E)` fails for large `N` whatever `C`, `E` are. The README is right here ("If `d = 0` every sequence is `0`-equidistributed", line 506); the Lean is not the README's notion.
- `exists_factorization` (line 398) is false for `G = ℝ`, `Γ = ℤ`, `ℓ = 1`, `N = 1`, `A = 3`: total equidistribution on the one-point progression `{0}` forces `G′` trivial (on the circle a single point is not `δ`-equidistributed for `δ < 1/6`, the README's Check in 2.1, and `M^{−3} ≤ 1/8`), and with `d′ = 0` the conclusion is unsatisfiable by the above.
- `exists_frequency_of_not_equidistributed_torus` (line 198) has the same defect at `m = 0`: with `L = −A − 1` the hypothesis `δ * (A + L) < 0` holds for constant `F`, and no `k : Fin 0 → ℤ` is nonzero.

The smallest change: add `0 ≤ L` to the binder list of `IsEquidistributedOn` and to the hypotheses of the torus theorem (or take `L : ℝ≥0`).

## R03 (P2) — The bound `Σ_k |a_k| ≤ (δ/(CL))^{−3m²}` of 0.3 is not homogeneous in `L` and fails for small `L` (and at `m = 0` for `L > 1`)

In 0.3 (README lines 185–188) take `m = 1`, `f = L₀ e(x)`, so `‖f‖_Lip = L = (1 + 2π) L₀`, and `δ = 1/100`. Any approximant within `3Lmδ` in sup norm has `|a₁ − L₀| ≤ 3Lδ`, hence `Σ|a_k| ≥ L(1/(1+2π) − 0.03) > 0.1 L`, while the stated bound is `(100 C L)³`, which is smaller than `0.1 L` once `L < 10^{−3.5} C^{−3/2}`. At `m = 0` the bound is `1` and the constant function `L > 1` violates it. The statement is Leng's Lemma A.5 as printed (Leng line 1917); its proof normalises `‖f‖_Lip ≤ 1`, obtains `(C/δ)^{3d²}` and then multiplies by `L` (Leng lines 1930–1962), which gives `L (C/δ)^{3m²}`. The proof also truncates at `(C₁/δ)^{3d}`, not at the printed `(Cδ)^{−2d−1}`, in which `C ≥ 1` sits on the wrong side.

The smallest change: state the bounds as `|k| ≤ (C/δ)^{3m}` and `Σ_k |a_k| ≤ L (C/δ)^{3m²}` for `m ≥ 1` (or keep the printed forms under the extra hypothesis `L ≥ 1`), and say that "`L`-Lipschitz" means `‖f‖_Lip ≤ L`.

## R04 (P2) — The hypothesis of 0.4 is non-strict, so `F = 0` satisfies it and the stated conclusion fails

README line 199 assumes `|E_{n ∈ [N⃗]} F(p(n)) − ∫ F| ≥ δ ‖F‖_Lip`. For `F = 0` this is `0 ≥ 0`, for every `p`. With `m = ℓ = 1`, `p(n) = √2 n` and `N → ∞`, neither alternative holds: `N` is large, and `‖k · p‖_{C^∞[N]} = N ‖k√2‖` is unbounded for each fixed `k ≠ 0`. The Lean statement has the strict inequality (line 202). Write `>` in the README, as the negation of the definition in 2.1.

## R05 (P2) — The Lean form of 4.1 asks only that `H` be closed and `T` central, and is then satisfied trivially; it is a stand-in for the theorem

In `exists_factorization_of_verticalFrequency` (`Suggested.lean` lines 368–390) the output is any closed subgroup `H` with `ξ = 0` on `H ∩ T`, and `T` is any subgroup of the centre; the docstring says the rationality "is not prototyped", and calls `T` connected and "given by its coordinates", which the signature does not say. Without connectedness the conclusion has no content: for `G = ℝ²`, `Γ = ℤ²`, `T = ℝ × 0`, `ξ(x, 0) = x` and any affine `g(n) = a + bn`, take `γ = 0`, `ε` a perturbation of size below `1/N` making the second coordinates of `a − ε(0)` and `b − ε₁` rationally independent, `g′ = g − ε` and `H = ℤ g′(0) + ℤ (g′(1) − g′(0))`. `H` is a closed discrete subgroup with `H ∩ T = 0`, so the conclusion holds for every `g`, whatever `F` is. On the hypothesis side, `T = Z(G) ∩ Γ` with any integer-valued `ξ` satisfies every hypothesis for every `F`.

The smallest change: carry `H` the way `exists_factorization` carries `G′`, by a `MalcevPresentation` of `H` with lattice `Γ ∩ H`, the restricted filtration and complexity at most `(M/δ)^(C d^E)` (this forces `H` connected and bounds its rationality), and give `T` the same treatment; or remove the theorem and name it in the module docstring as not statable, with the missing carrier (rational subgroups relative to a Mal'cev presentation).

## R06 (P2) — Ruzsa covering for measurable sets has two owners: 1.1 here and AlmostPeriodicityAndBohrSets 3.1

1.1 (README lines 235–238) states and plans to prove Ruzsa covering for bounded measurable `A, B ⊆ ℝ^m`, and Scope and ownership lists "Ruzsa covering for bodies in `ℝ^m`" as owned (line 662). The open roadmap AlmostPeriodicityAndBohrSets (pull request #3191), section 3.1 "Ruzsa calculus for measures", states the covering lemma on a measured group: if `0 < μ B < ∞` and `μ(A * B) ≤ K μ B` then `A ⊆ F * (B * B⁻¹)` with `#F ≤ K` (its README line 351). For `ℝ^m` with Lebesgue measure and the roles of `A`, `B` exchanged this is the `vol(A + B)/vol(A)` bound of 1.1, and applied to `−A` it is the `vol(A − B)/vol(A)` bound. The scope paragraph names that roadmap only for Bohr sets and coset progressions.

The smallest change: in 1.1 cite AlmostPeriodicityAndBohrSets 3.1 for the covering lemma (keeping the one-line specialisation to `ℝ^m` as a remark), add it to the `*Needs:*` line and the supplier contracts, and move the item in Scope and ownership from "owns" to the AlmostPeriodicityAndBohrSets entry.

## R07 (P2) — `weightedFiltration` has `antitone := sorry` inside a `def`

`Suggested.lean` lines 82–85. Every headline that says `IsPolynomialMap (weightedFiltration …)` depends on a definition containing `sorry`. The field is provable in place; this proof elaborates at the pins:

```lean
  antitone := by
    intro i j hij
    by_cases hi : i = 0
    · simp [hi]
    · have hj : j ≠ 0 := by omega
      simp only [hi, hj, ite_false]
      exact AddSubgroup.closure_mono (fun x ⟨a, ha, hx⟩ => ⟨a, le_trans hij ha, hx⟩)
```

## R08 (P2) — The formula for `g̃` in the basepoint route of 2.4 does not give `|ψ(g̃(e_i))| ≤ 1/2`

README line 372 sets `g̃(n) = {g(0)}⁻¹ g(n) [g(0)]⁻¹ ∏_i [g(e_i)]^{−n_i}` with the integer parts of the original `g(e_i)`. On `G = ℝ` with `g(n) = 0.7 + 0.9 n`: `{g(0)} = −0.3`, `[g(0)] = 1`, `[g(e₁)] = [1.6] = 2`, so `g̃(n) = −1.1 n` and `|g̃(e₁)| = 1.1`. Leng takes the integer parts of the already normalised sequence `g₁(n) = {g(0)}⁻¹ g(n) [g(0)]⁻¹` (Leng lines 497–505), which here gives `[0.9] = 1` and `g̃(n) = −0.1 n`. Replace `[g(e_i)]` by `[g₁(e_i)]` with `g₁` as above.

## C01 — Two conclusions of the README are missing from the Lean statements

`exists_horizontalCharacters_of_verticalFrequency` has `1 ≤ r` but not `r ≤ dim G/[G, G]` (README line 456), and `exists_factorization` has `IsRationalSeq P M γ` but not the periodicity of `(γ(n)Γ)` with period at most `M` (README line 588), which by 2.2 does not follow from `M`-rationality with that bound. Add them, or say in the docstrings that they are omitted.

## C02 — 4.3 claims no lower bound on `N` for `ℓ = 1`, but its only input 4.2 assumes `min_i N_i ≥ (M/δ)^{C d^E}` for every `ℓ`

README lines 563 and 595–596. For `ℓ = 1` the first alternative of 3.2 is absorbed, so 4.2 holds without the bound, as GT Proposition 9.2 is stated (GT line 2361). Stating 4.2 as "assume `min_i N_i ≥ …` when `ℓ ≥ 2`" makes the route of 4.3 close.

## C03 — The multiparameter corrections to Green–Tao are in a published erratum that the README does not cite

The README adds a smallness alternative to 3.2 and a lower bound to 4.3 and says "GT's Theorem 10.2 has no such hypothesis" (line 596). The version cited (arXiv:0709.3562v6) carries a note at Theorem 8.6 saying that small `N_i` must be excluded, that the printed proof is incorrect, and that similar corrections apply to the next two sections, with a pointer to the erratum arXiv:1311.6170 (GT lines 2321–2324). Citing the erratum at 3.2, 4.2 and 4.3 and in the references gives these hypotheses a source.

## C04 — The description's list of boundaries omits the SuccessiveMinima roadmap

The description says "Tau Ceti supplies successive minima"; the README also consumes SuccessiveMinima Layer 2 (the lower inequality of Minkowski's second theorem) in 1.1 and lists it under the supplier contracts. Add the line "SuccessiveMinima Layer 2 supplies the lower inequality of Minkowski's second theorem".

## C05 — In the route of 3.2, "of which `η₁` is nontrivial" should be "one of which is nontrivial"

README line 503. Theorem 3.1 does not make the first character nontrivial; what follows from `ξ ≠ 0` is that not all `η_j` vanish.

## N01 — TeX outside a code span in the references

Line 787, `U^{s+1}[N]` in the title of LSS: put it in a code span or write it in Unicode.

## N02 — The module docstring describes the file as suggesting forms for "key definitions" and lists what is "not stated here" without saying whether each item is statable

Say which headline theorems are not statable at the pins and which carrier each lacks (after R05 this includes 4.1, if it is removed), and that the first section's thirteen declarations are prototypes of supplier objects kept only to state the headlines.

## N03 — "`L`-Lipschitz" and "`M`-Lipschitz" are used in 0.3, 2.4, 2.6 and 3.1 without a definition

Convention 1 defines `‖F‖_Lip`; add "`F` is `M`-Lipschitz when `‖F‖_Lip ≤ M`" (Leng line 432), since the other reading (Lipschitz constant at most `M`) makes 0.3 false for large constants.

## Questions for the author

- In the many-shifts lemma (0.2, README line 171) the integer `q` multiplies the whole phase `σ(h) · n + Σ_i P(e_i) n_i + Σ_{i,j} ∂_{e_i}∂_{e_j}Q(0) n_i h_j`; Leng's Lemma 4.2 prints `q` on the `σ(h) · n` term only (Leng lines 1064–1066). Which is intended? I read the statement and the start of the proof but did not follow the proof far enough to decide.
- Is the Mal'cev-presentation complexity `ComplexityLE` (heights of the coefficients of the product polynomials) polynomially equivalent, with exponent `C d^E`, to the structure-constant complexity of Leng (Definition 2.4) and LSS (Definition 3.5), in which every efficient bound of Layers 2–4 is stated? The comparison belongs to NilmanifoldsAndNilsequences 2.3–2.4, which I did not check for the efficient exponent.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 smoothness norm, Checks | `p = n²/2`; `p = binom(n,2)` | `α₁ = 1/2`, `α₂ = 1 ≡ 0`, norm `N/2`; `β₂ = 1/2`, `β₁ = −1/2`, `q = 2` clears | Checks true | none |
| 0.1 slow variation (Lean) | `N i = 0`; `ℓ = 0` | box empty; `Σ_j ‖α_j‖ N^j/N_i ≤ (s+1)^ℓ ‖p‖/N_i` | true | none |
| 0.2 recurrence | `N = 1`, `ε = 0`, `p = α₁ n` | hypothesis holds, `‖qα₁‖ = 0` impossible | counterexample to GT 4.5/Leng A.11 confirmed; lower bound needed | none (source issue) |
| 0.3 Fourier approximation | `m = 1`, `f = L₀e(x)`, `δ = 0.01`; `m = 0` | `Σ|a| > 0.1L` vs `(100CL)³`; bound `1` vs `L` | false for small `L` | R03 |
| 0.4 Weyl on tori | `F = 0`, `p = √2 n`; `m = 0` with `L < 0` (Lean); Check `p = n/2`, `F = cos 4πx` | `0 ≥ 0`; `δ(A+L) < 0`; average `1`, integral `0`, `‖2p‖ = 0` | README false at `F = 0`; Lean false at `m = 0`; Check true | R04, R02 |
| 0.5 lag correlations | `ℓ = 1`; positive-orthant shifts for `ℓ = 2` | `Σ_h C(h) = |Σb|²`, `C(−h) = conj C(h)`; positive-definiteness along multiples `kw` gives `≳ δ^{12}|N⃗|` shifts | true | none |
| 1.1 progressions | Leng Prop. 3.1, Lemma 3.3 | `O(d)^{−7d/2}` matches `(Cm)^{−7m/2}` | locator supports | R06 (ownership) |
| 1.2 refined bracket lemma | `d = 0`; `d = 1, a = 0`; `d = 1, α = 0` | `r = 0` trivial; `r = 1`, `|w·a| = 0`; `r = 0`, `‖η·α‖ = 0` | Checks true; matches Leng 3.1 | none |
| 2.1 equidistribution (Lean) | trivial `G`, `L = −1`; circle, `F = 1/2 − ‖x‖` | `0 ≤ −δ` fails; `1/4 = (1/6)(3/2)` | Lean definition wrong at a point; Check true | R02 |
| 2.2 smooth, rational | LSS vs GT smoothness; `n/N`, `n/2` | `K + Σ n_i K/N_i ≤ (ℓ+1)K`; steps `1/N`, `1/2` | true; matches LSS 3.16, Leng 2.6 | none |
| 2.3 rational subgroups | LSS Fact 3.7, Remark 5.3; `ℝ/ℤ` kernel of `η = x` on `ℝ` | kernel `ℤ`, not connected | needs real kernel | R01 |
| 2.4 normalisations | `g = 0.7 + 0.9n` | README formula `−1.1n`; Leng's `−0.1n` | route formula wrong; statements match Leng 2.1, 2.2, A.6 | R08 |
| 2.5 factorisation lemmas | Leng A.1, A.2; LSS B.1, B.2 | hypotheses and bounds agree item by item | supported | none |
| 2.6 Leibman squares | Leng A.3, A.4, 4.1, bracket formula | formula at Leng line 1205 agrees term by term | supported | none |
| 3.1 Leng's theorem | `G = ℝ`, `t = 1`, `ξ = id`, `g = 0`; `t` larger than the step; `d = 0` | `1 ∈ ker η`, `ξ(1) = 1`; hypotheses contradictory; vacuous | false as stated | R01, C01 |
| 3.2 quantitative Leibman | `d = 0` (Lean); `ℓ = 0`; Heisenberg Check | hypothesis true, no character, `N` unbounded; `cInftyNorm = 0`; `N‖aα + bβ‖` | Lean false at `d = 0`; README true | R02, C05 |
| 4.1 central frequency | `G = ℝ²`, `T = ℝ × 0`, `H` a generic lattice; `T = Z(G) ∩ Γ` | `H ∩ T = 0` for every `g`; hypotheses hold for every `F` | Lean is a stand-in; README matches LSS 5.4, 5.5 | R05 |
| 4.2 poorly distributed | `ℓ = 1`, small `N` | GT 9.2 has no bound; README assumes one | weaker than needed by 4.3 | C02 |
| 4.3 factorisation | `G = ℝ`, `N = 1`, `A = 3` | README: `G′` trivial works; Lean: `d′ = 0` unsatisfiable, `d′ = 1` needs a point `1/8`-equidistributed | README true, Lean false | R02, C01 |
| 4.4 Ratner-type | GT Cor. 1.20 | `q ≤ δ^{−C}`, lengths `≥ δ^C N`, complexity `1/δ` agree | supported | none |

- Source locators checked against the text: 58 (Leng 24, LSS 16, GT 18), all at the stated numbers.
- Library declarations opened at the pins: `Subgroup.lowerCentralSeries` (Mathlib/GroupTheory/Nilpotent/LowerCentralSeries.lean:61), `Height.mulHeight₁` (Mathlib/NumberTheory/Height/Basic.lean:110), `UnitAddTorus.mFourier` (Mathlib/Analysis/Fourier/AddCircleMulti.lean:53), `ZLattice.successiveMin` (TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean:111), `exists_linearIndependent_gauge_eq_successiveMin` (same file, 407), `prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean:626), `binomialPolynomialBasis` (TauCeti/RingTheory/Polynomial/BinomialBasis.lean:153).
- Cross-roadmap citations resolved at the open heads or on main: NilmanifoldsAndNilsequences (sections 0.2–0.5, 2.1–2.6, 3.2–3.4, 4.1–4.4, 5.3, 5.4 and 17 names), PolynomialOrbitsAndCubeGroups (0.4, 2.1–2.3, 3.2, 4.1, 5.1, 5.2 and 5 names), ProbabilisticAndMetricNumberTheory §2.5a (5 names, at the head of its open revision), NilpotentLieHeightsAndFiltrations (1.1–1.3, 2.3, 4.2–4.3), SuccessiveMinima Layer 2 (2.1.4); all found.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins (Mathlib `1b1ccf4b`, Tau Ceti `2fd255d9`): 11 warnings, all `declaration uses sorry`, one of them on the definition `weightedFiltration` (R07). Elaborated types of the 36 declarations compared with the README; the one flagged for a dropped binder (`SmoothNormLE`, `[TopologicalSpace G]`) does not need it.
- One-tactic probe (`simp`, `rfl`, `exact?`) on `binomPhase_injective`: not closed. No padding found.
- No change outside the roadmap folder.
- Overlap check: read GowersInverseTheorem, PolynomialOrbitsAndCubeGroups, NilmanifoldsAndNilsequences, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, SuccessiveMinima and AlmostPeriodicityAndBohrSets; Ruzsa covering for measurable sets is shared with AlmostPeriodicityAndBohrSets 3.1, which owns it (R06); nothing else shared, and the four nilsequence neighbours each hand quantitative equidistribution and factorisation to this roadmap.

Source independence: 58 passages compared with 3 sources, none shared beyond formulas and hypothesis lists; largest share Leng, about 25 of 71 locators; contents compared with Leng (§§2–4, Appendices A–B) and GT (§§3–10): independent (Layer 1 draws on Leng §3 and 3.1 on Leng §4, but Layers 0, 2 and 4 are assembled from all three; the order 3.2 → 4.2 → 4.3 is forced by the `*Needs:*` lines).

Research link: Layers 3–4 state Leng's efficient equidistribution theorem (2023), the Green–Tao quantitative Leibman and factorisation theorems (2012) and the Leng–Sah–Sawhney central-frequency factorisation (2024), the equidistribution input to their quasipolynomial inverse theorem for the Gowers norms; rests on the README summary and the three sources read.

## Not verifiable

- Tao–Vu, *Additive combinatorics* (Lemmas 3.14 and 3.33 as cited by Leng): no legal open copy; checked only through Leng's restatements (Leng lines 640–660).
- The erratum arXiv:1311.6170 to Green–Tao: not opened; known only from the note in GT at lines 2321–2324.
- The repository named under Provenance (openai/math at `adc7f124`): not opened.

Automatic checks set aside as false positives: four names reported as declared nowhere (the fundamental-domain theorem, the two metric comparison theorems and the coordinate criterion for polynomial maps) are names of NilmanifoldsAndNilsequences' `Suggested.lean`, listed as such in the supplier contracts, and exist at that roadmap's head; the dropped-binder lead on `SmoothNormLE` concerns an instance the definition does not use.

## Source issues

- **Error** in GT at Lemma 4.5, printed page 22: the source says a polynomial that is `ε`-recurrent on `δN` points of `[N]` has a bounded multiple of smoothness norm `≪ ε δ^{−O(1)}`, for every `N ≥ 1`; it should be assumed that `N ≥ C δ^{−C}` (at `N = 1` any linear phase is a counterexample as `ε → 0`); affects a stated result.
- **Error** in Leng at Lemma A.11, printed page 45: the source says the multiparameter recurrence lemma holds with no lower bound on the `N_i`; it should be assumed that `min_i N_i ≥ C δ^{−C}`; affects a stated result.
- **Error** in Leng at Lemma A.5, printed page 42: the source says the coefficient sum is at most `(δ/CL)^{−3d²}`; it should be `L (C/δ)^{3d²}`, as its proof gives (the printed bound fails for small `L`); affects a stated result.
- **Misprint** in Leng at Lemma A.5, printed page 42: the source says frequencies are truncated at `(Cδ)^{−2d−1}` with `C ≥ 1`; it should be `(C/δ)^{3d}`, as in the proof; affects a stated result.
- **Misprint** in Leng at Lemma 3.2, printed page 13: the source says `r` for both the number of parameters and the number of vectors `w_i`; it should be two letters (Corollary 3.1 uses `d′`); affects nothing.
- **Misprint** in Leng at Definition 2.2, printed page 8: the source says the smoothness norm "`≤ sup …`"; it should be "`:= sup …`"; affects nothing.
- **Error** in GT at Theorem 8.6, printed page 47: the source says the multiparameter theorem holds for all `N_i ≥ 1`; it should exclude small `N_i` or assume equal sides; affects a stated result; corrected in print at the note on page 47 and the erratum arXiv:1311.6170.
- **Misprint** in GT at Definition 8.5, printed pages 46–47: the source says a sum over `P` is compared with the integral; it should be the average over `P`; affects nothing.
- **Misprint** in LSS at Definition 3.13, printed page 15: the source says the height is the supremum of `|ξ(x) − ξ(y)|/d(xΓ, yΓ)` on `T/(Γ ∩ T)`, where real-valued `ξ` is not defined; it should use `e(ξ(·))` or the distance to `ℤ`, as in Leng Definition 2.12; affects nothing.

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not opened, so whether any declaration of `TauCetiRoadmap/NilsequenceEquidistribution/Suggested.lean` is adapted from it was not checked.
- Supply: ProbabilisticAndMetricNumberTheory §2.5a, cited at README lines 180, 214, 227 and 687, exists only in the open revision #3267 of a roadmap on main; the description names that pull request as a dependency.
