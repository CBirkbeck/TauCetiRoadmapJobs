<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7748054809 -->
Review (claude) of 84a1a5b

Verdict: accepted

**Source independence:** 13 passages compared with 7 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26), none copied; the two closest are in C01 (longest common run 11 words, a defining hypothesis of GPS24a Definition 1.7); largest share GPS24a, 79 of 305 locators; contents compared with GPS24a: independent.

**Research link:** Layers 1–8 are the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) state stop removal, the Künneth embedding, generation and sectorial descent; Layers 9–10 that of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende for microsheaves and perverse microsheaves, used by Gunningham–Safronov and Hedicke–Shelukhin. Rests on the README's Downstream consumers and on GPS24a §1, NS20 §6 and CKNS §§4–6 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of round 2 (a null-homotopy of `X → BU → B(U/O)` identified with a finite-rank real form over any base) is repaired, and the three small corrections and two of the three format notes are applied; the third format note is settled as belonging to the port. `Suggested.lean` elaborates with `sorry` as its only warning, no sorried theorem closes under the one-tactic probe, and all fifteen sampled targets hold at their locators. There is one small correction and one format note, neither blocking.

## C01 — Two sentences stay closer to the wording of GPS24a than the rest of the text does

The handle description of the linking disk in §6.6 (line 988, "attach to `(Y, Λ)` near `p` a cancelling pair … is a properly embedded `ℝⁿ` in the symplectization") compresses the two sentences of GPS24a §5.3 after Figure 9 (GPS24a lines 2575–2580) in their order, clause for clause; the longest runs in common are 7 words ("transverse to Λ and on which the") and 6 words ("has a critical point of index"). The definition of mostly Lagrangian in §1.5 (line 224) shares an 11-word run with GPS24a Definition 1.7 (GPS24a line 356, "contained in the smooth image of a second countable manifold of dimension"). Both are defining conditions, and I do not count them as copied; they are, though, the two places where a reader with the paper open would recognise its sentences, and each has a wording of the roadmap's own at hand.

For §6.6, the description GPS24a itself gives next is shorter and is in the vocabulary of §2.2: "Equivalently, in the local model `T*(ℝ_s × Λ)` of the symplectization near `p`, deform the Liouville field by the Hamiltonian lift of a vector field on `ℝ_s × Λ` with a cancelling pair of zeros of indices `ℓ` and `ℓ + 1`, for any `0 ≤ ℓ < n`; `D_p` is the cotangent fibre over either zero (GPS24a §5.3, (5.6))." For §1.5, reuse the phrasing of the bullet eight lines above it: "a closed set contained in the image of a smooth map from a second-countable manifold of dimension `< n`".

## N01 — §10.2 could say why `Pic(C)` is a small space

§10.2 takes the core of the invertible objects of a presentable `C` and feeds it to the Γ-space machine, which wants a small input. One clause would do: the unit is `κ`-compact for some regular `κ`, and then so is every invertible `L`, since `Map(L, −) ≃ Map(1, L⁻¹ ⊗ −)` and `L⁻¹ ⊗ −` preserves colimits; the `κ`-compact objects are essentially small.

## Verified sound

**Round 2, item by item.**

- F01 (P2), repaired. §5.4, third bullet, now reads: "a null-homotopy of `X → BU → B(U/O)` is a lift of that map to `BO` over `BU`. A stable real form of `E` … is such a lift through `BO(n + k)`, so it determines a null-homotopy … Conversely, every null-homotopy comes from a stable real form when `X` has the homotopy type of a CW complex of finite dimension `d` … Over a base of infinite dimension the converse fails (Checks)", with the new last Check on `X = U/O`. Recomputed below (rows 1–4). The pattern was searched for in the rest of the text: §5.3 (first "Prove"), §10.2 (last "Prove") and §10.3 use only the direction "polarization gives null-homotopy", which holds over every base.
- C01, repaired: "(CalibratedGeometry §5.2, which states the quotient and its comparison with the unoriented Lagrangian locus; GPS24b §5.3; CKNS Definition 3.1)", with the `*Needs:*` line, the Layer 5 Dependencies, a `### From TauCetiRoadmap.CalibratedGeometry` entry and the Scope paragraph ("the Lagrangian Grassmannian `U(n)/O(n)` of each finite rank, whose colimit is `U/O`, is CalibratedGeometry §5.2's").
- C02, repaired: "connective `ko` and `ku` (§5.4); the complexification `c : ko → ku` is built in §5.4 above".
- C03, repaired: the docstring says "README §9.1 states the agreement for a single sheaf placed in degree `0`".
- N01, repaired: the contact manifold of §§5.3, 10.2 is `V`; no formula uses `U` for a manifold. N02, repaired: no micro sign remains in the README, the Lean file or the two units. N03, settled as not actionable in the package (a board package carries each addition as the unit alone); the reason is right and the note is not raised again.

**Elaboration.** `lake env lean packages/WrappedFukayaCategoriesDictionary/Suggested.lean` from the content checkout (main at 00a4abf): five warnings, all `declaration uses sorry` (lines 118, 130, 147, 193, 206), no error. No `set_option`, no sorried data, no `lemma`, imports are individual Mathlib and Tau Ceti modules. `#check @name` on the declarations: types unchanged from round 2 and equal to the README statements; `IsWeinstein` carries no `FiniteDimensional` binder (its type does not mention one and §2.1 asks for finite dimension only at the theorems), the three Weinstein theorems carry `[FiniteDimensional ℝ E] [T2Space M] [I.Boundaryless]`, the two inertia theorems `[FiniteDimensional ℝ V]`. With `pp.explicit`, both norms in `IsWeinstein.gradientLike` (`‖Z x‖` and the operator norm of `mvfderiv I φ x`) resolve through the `RiemannianBundle` instance, not through the norm of the model space, so the inequality is the one §2.1 states.

**One-tactic probe**, all five sorried theorems, on a copy of the file with `first | rfl | simp | infer_instance | simp [inertiaIndex, inertiaForm, liouvilleSkeleton] | (intros; exact?) | (intros; simp_all) | (intros; omega) | (intros; aesop)`: five failures, nothing closes. No padding, no `example`.

**Headline theorems** (README Summary). (1) The Weinstein skeleton: stated (`IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion`, `IsWeinstein.isClosed_subcritical`); the predicate "mostly Lagrangian" is named in the docstring as not statable. (2) The inertia index: stated (`inertiaIndex_modEq`, `inertiaIndex_eq_signature_lerayForm`). (3) Integrality of the microstalk shift and the zero-section microstalk: the first is `inertiaIndex_modEq` applied in `T_p(T*M)`, the second is named as not statable (no unbounded derived category of sheaves with `RΓ_Z` at the pins; only single-sheaf supported `Ext` exists, opened below). Every backticked name the README presents as its own (`liouvilleSkeleton`, `IsWeinstein`, `inertiaForm`, `inertiaIndex` and the five theorems) is declared in `Suggested.lean`.

**Library declarations opened at the pin.** Tau Ceti: `TauCeti.IsLiouvilleDomain` (`Geometry/Symplectic/Liouville/Domain.lean`: compact, in the interior, `dα = ω`, outward field along a level), `TauCeti.IsLiouvilleCompletion` and `.existsUnique_flowOf_eq` (`Liouville/Completion.lean`: complete field, every point carried into `W` in some time; `[FiniteDimensional ℝ E] [T2Space M] [I.Boundaryless]`), `TauCeti.isLiouvilleCompletion_closedBall` (`Liouville/Ball.lean`), `TauCeti.IsLiouvilleVectorField`, `TauCeti.IsContactType`, `TauCeti.IsLinearAtInfinity` (`F = a r + b` off a compact set) and `TauCeti.liouvilleRadialCoordinate`, `TauCeti.IsExactLiouvilleEmbedding` with `isExactLiouvilleEmbedding_id` and `.comp` (`Liouville/Embedding.lean`), `TauCeti.SmoothTwoForm.hamiltonianVectorField` (`Hamiltonian/Manifold.lean`), `TauCeti.CotangentBundle.symplecticForm`, `IsLagrangianEmbedding`, `IsExactLagrangianMap`, `IsIsotropicMap`, `TauCeti.IsLegendrianEmbedding`, `IsRealPolarization`, `TauCeti.TotallyRealLoop.maslovIndex`, `TauCeti.SymplecticForm` (`AlmostComplex.lean`), `.orthogonal` and `.IsLagrangian` (`Lagrangian/Basic.lean`: `ω.orthogonal L = L`), `.exists_compatible`, `LinearMap.BilinForm.lerayForm` and `lerayForm_mk_eq_lerayGraphForm` (`LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.lean`), `LinearMap.BilinForm.lerayGraphForm` (`Leray/Basic.lean`: `½ B(y, T y)` with `T y = −π₀ y`, and its header's value `q_T(c e₁) = −c²/2`), `TauCeti.flowOf` (the maximal flow, total with junk values), `TauCeti.IsMorse`, `TauCeti.manifoldMorseIndex`, `TauCeti.exists_isMorse_isProperMap_bddBelow` (`[SigmaCompactSpace M]`), `TauCeti.AInfinityCategory`, `TauCeti.AInfinityFunctor`, `SSet.catInfty`, `TopCat.locallyConstantRingCatSheaf`, `TopCat.sheafModuleCatEquivLocallyConstant`, `CategoryTheory.Sheaf.supportedSubmodule`, `supportedModuleH`, `supportedSubmoduleSheaf`, `rightDerivedSupportedSubmoduleSectionsIso`, `TauCeti.tensorEnrichedCategory` (used by the DGAInfinity unit). Mathlib: `sigPos`, `sigNeg` (root namespace) and `QuadraticForm.sigPos_add_sigNeg_add_radical` (`LinearAlgebra/QuadraticForm/Signature.lean`), `LinearMap.BilinMap.toQuadraticMap`, `Bundle.RiemannianBundle`, `IsContinuousRiemannianBundle`, `Manifold.IsImmersion`, `Manifold.IsSmoothEmbedding`, `IsProperMap`, `mvfderiv`, `ModelWithCorners.boundary`, `IsCoveringMap`, `Matrix.unitaryGroup`, `Matrix.orthogonalGroup`. All exist with the stated content.

**Sampled locators** (15 targets; each read in the extraction and found to support the statement).
§1.1: GPS20 §2.2 and Examples 2.2, 2.3 (GPS20 lines 344–379); HS26 §2.3 (the definition of a Liouville manifold and `Skel = ⋂_(t<0) f_t(U)`); Eli18 §1 (Eli18 lines 45–50). §1.2: HS26 §2.3 (free `ℝ`-action off the skeleton, quotient contact structure, symplectization). §3.1: GPS20 §2.4, Definition 2.4 and the paragraph after it, Lemma 2.5, Example 2.7, Remark 2.8, Definition 2.10 and (2.2), Lemma 2.11, Proposition 2.25, Definition 2.26, Example 2.27, Proposition 2.28 (GPS20 lines 398–533, 789–850); GPS24a §12.3 after Example 12.16 ("symplectic boundary", GPS24a lines 4761–4763). §3.2: GPS20, the paragraph after Definition 2.4, and Example 2.7 (lines 430–433, 470–474). §3.4: GPS20 Lemma 2.21 and its proof (lines 637–672: tangency assumed, `I_X + I_Y` modified over the two problem regions), Remark 2.12; GPS24a Lemma 12.12, Remark 12.13, Example 12.16, §8.4 (lines 4698–4760, 3640). §5.2: GPS24b §5.3 and Remark 5.2 (lines up to (5.6), read again for the "isomorphism of infinite loop spaces" sentence); the Sei00 examples stand as read in round 2. §5.4: NS20 Lemma 9.1 and its proof (NS20 lines 1816–1832), for the repaired bullet; the CKNS and NS20 §10.1 locators as read in round 2. §6.2: as read in round 2 (GPS24a Definitions 2.9, 2.25, 2.34–2.41; GPS20 Definition 2.42, Lemmas 2.43–2.44); text unchanged. §6.3: GPS20 Definition 3.25, Proposition 3.23, Lemma 3.26 (lines 1898–1952); GPS24a Lemma-Definition 2.28 (i)–(ii) (lines 1695–1713). §6.4: GPS20 §3.4 and Lemma 3.27 (lines 1975–1995); GPS24a Definition 2.11 (iii) and the formula after Lemma-Definition 2.28 (lines 1356–1361, 1717–1720); AS10 §3g, Lemma 3.12 with (3.39)–(3.40), Remark 3.13 (AS10 lines 1154–1250), not read in round 2. §6.5: GPS20 Definitions 3.34–3.36, 3.10, 3.17, Lemma 3.37, Proposition 3.39 (lines 2172–2246, 1531, 1640); GPS24a Definitions 2.15, 2.31, Lemma 2.16 (lines 1421–1436, 1733). §6.6: GPS24a §5.3, Figures 8–9 and the handle description (lines 2546–2610), Theorems 1.10, 1.13, 1.20 (lines 409, 475, 594). §9.3: Gui23 Notation 1.2.2 and Example 1.2.3 (i) (Gui23 lines 500–511); NS20 §6 and Remark 6.1. §9.5: Gui23 (1.4.1)–(1.4.4), Proposition 1.4.1, Definition 1.4.2, Example 1.4.5, the opening of §10.5 (lines 983–1048 and the first paragraph of §10.5); GPS24b §4.4, (4.9), Lemma 4.9, Proposition 4.10 (GPS24b lines 1077–1115). §10.2: NS20 Lemma 9.1, Definitions 9.2, 9.4, 10.16, 10.18 (NS20 lines 1816–1856, 2549–2594); CKNS Theorem 4.22, Definitions 4.23–4.24, Corollary 4.25 (CKNS lines 771–815), Corollary 5.11 and Definition 6.12 for the normalization used in §§10.3–10.4; the remaining §10.2 locators as read in round 2. No locator was flagged by the author as unverified.

**Adversarial pass** (changed passages, sampled targets, headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.4: a real form gives a null-homotopy | `B ⊗ ℂ ≅ E ⊕ ℂ^k` | lift `X → BO(n+k) → BO` over `BU`; fibre sequence `BO → BU → B(U/O)` | true over every base | none |
| §5.4: `U(m)/O(m) → U/O` is `m`-connected | long exact sequences; `m = 1` | `O(m) → O` is `(m−1)`-connected (`O(m+1)/O(m) = S^m`), `U(m) → U` is `2m`-connected; five lemma: iso on `π_i`, `i < m`; onto `π_m` using `π_(m−1) O(m)` onto and `π_(m−1) U(m)` injective. `m = 1`: `S¹ → U/O`, `π₁`: `ℤ → ℤ` iso; `π₂`: `0 → ℤ/2` not onto, so not `2`-connected | true, and exact for `m = 1` | none |
| §5.4 converse for `dim X = d ≤ m` | obstruction groups | `H^i(X; π_(i−1) fibre)`, `i ≤ d`, fibre of the map of fibres `(m−1)`-connected: vanish for `i ≤ m` | true | none |
| §5.4 new Check, `X = U/O` | torus `(U(1)/O(1))^(m+1)` | tautological line over `ℝP¹ = U(1)/O(1)` is the Möbius bundle; `w = ∏(1 + a_j)`, `w_(m+1) = a₁⋯a_(m+1) ≠ 0`; a rank-`m` bundle has `w_(m+1) = 0`; the torus has `d = m + 1` and rank `m + 1` works | converse fails for every finite `m`; bound `m ≥ d` sharp | none |
| §5.4 Checks 1–4 | rank one; `π₂`; `S²`; realification | `det²` of `θ ↦ e^(iθ)ℝ`, `θ ∈ [0, π]`: degree 1; `π₂ BU → π₁(U/O)` is `×2`, cokernel `ℤ/2 = π₁ BO`; `π₃ BU = 0`, `π₂ BO = ℤ/2 → ℤ` zero, so `π₂(U/O) = ℤ/2`; `c₁(TS²) = 2 ↦ 4`; `ku → ko` is `×2` on `π₀`, cofibre `π₀ = ℤ/2` | all true | none |
| §5.3 non-co-orientable example | `ker(cos θ dx + sin θ dy)`, `θ ∈ ℝ/πℤ` | the form changes sign under `θ ↦ θ + π`; `g(θ + π) = −g(θ)` impossible for `g` of one sign | true | none |
| §1.1 Checks | `ℂⁿ`; `T*ℝ`; `ℝ × Y` | `φ_t(z) = e^(t/2) z`, skeleton `{0}`; zero section fixed and non-compact; at a point of smallest `s` of `X₀` the backward flow leaves `X₀`, so `∂_s` is not outward; `(−5, y)` reaches `s = 0.5` at `t = 5.5` | true | none |
| §1.2, §1.3 Checks | `{y = 1} ⊂ ℂ`; `I = y`; `[Z, X_I]` | `λ = −½ dx` on the line, `Z` has `∂_y`-component `½`; `Z y = ½ y`, `X_y = ∂_x`, `[Z, ∂_x] = −½ ∂_x = (½ − 1)∂_x`; in general `ι_([Z, X_I]) ω = L_Z dI − dI = (α − 1) dI` | true | none |
| §3.1 Checks | half-plane; `T*[0, 1]`; `λ + dg` | `ω(∂_x, ∂_y) = 1`, `C = ∂_y`, `dy(∂_y) = 1`, `Z y = ½ y`; `ω(∂_q, −∂_p) = 1`, `d(−p)(−∂_p) = 1`, `Z(−p) = −p`, while `dp(−∂_p) = −1`; `ι_(∂_x)(dx ∧ dy) = dy`, so the field is `Z + ∂_x` near `0`, inward | true; the sign remark on GPS20's `X_I` agrees with GPS20 line 424 | none |
| §3.1 exact boundary | paraphrase against GPS20 (2.2) | `λ = π*λ_F + dg`, `g` compactly supported, gives `∫_C λ = 0`; conversely `g = ∫_(−∞)^t λ` is compactly supported and `λ − dg` is basic | equivalent to GPS20's `∫_C λ ≡ 0` | none |
| §3.2 composition; domain version | `ι′ ∘ ι` | `λ″ ↦ λ + d(f + f′ ∘ ι)`, support compact by properness; the six fields of `IsExactLiouvilleEmbedding` read off an inclusion with `ι(X₀) ⊆ int X′₀` | true | none |
| §3.4 Check | `I = y + g` on the half-plane | `Z(I ∘ pr₁) − ½ I ∘ pr₁ = (Z_X g − ½ g)(x₀)`, independent of the `Y`-coordinate, at points leaving every compact set | true | none |
| §2.1 Checks | `ℂⁿ`; `T*S¹`; `|z|⁴` | `δ(¼ + 4) r² ≤ r²`, `δ = 4/17`; `div Z = ε cos θ + 1 − ε cos θ = 1`, `ι_Z(dp ∧ dθ) = p dθ − ε d(p sin θ)`, `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`, indices `0` at `(0,0)`, `1` at `(π,0)`, `θ̇ = 0` on `θ = π`; `|Z|² = |dφ|² = 2|z|⁴` for `8|z|² g_std`, `δ = ½` | true | none |
| `IsWeinstein.skeleton_eq` | dimension 0; arbitrary metric | point: both sides `{pt}`; pointwise the inequality gives `dφ(Z) ≥ 0` with equality only where `Z = 0`, so `φ` is constant on an `ω`-limit set, which is a connected subset of the finite zero set | holds without continuity of the metric | none |
| `IsWeinstein.exists_isotropic_immersion` | `ℂⁿ`; `(π, 0)` in `T*S¹`; index 0 | stable set `{0} = ` image of `ℝ⁰`; zero section minus `(0,0)`, dimension 1 = index; near `p`, `xᵀHAx ≥ δ′|x|²` forces `dim E^s = ind H`; `σ(v, w) = e^(−t) σ(dψ_t v, dψ_t w) → 0` | holds | none |
| `IsWeinstein.isClosed_subcritical` | `T*S¹`; flow line out of an index-`n` zero | subcritical union `{(0,0)}`, closed; a flow line in a properly embedded unstable `ℝⁿ` leaves every compact set, so it converges to no zero | holds | none |
| `inertiaIndex_modEq` | `V = 0`; lines in `ℝ²`; `L₁ = L₃`; all equal | `0 ≡ 0`; `q = ab + bc − ca`, eigenvalues `½, ½, −1`, `τ = 1 ≡ 1`; `τ = 0 ≡ n + 0 + 0 + n`; `τ = 0 ≡ 4n`; radical computed from the polar form: `x₂ − x₃ ∈ L₁`, `x₃ − x₁ ∈ L₂`, `x₁ − x₂ ∈ L₃`, parametrized by `(b + c, a + c, a + b)` | holds | none |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))`, `σ(e₀, e₁) = 1` | `q = ab − bc − ca`, eigenvalues `1, −½, −½`, `τ = −1`; `e₁ = −e₀ + (e₀ + e₁)`, `T(c e₁) = c e₀`, `½σ(c e₁, c e₀) = −c²/2`, the value in the header of Tau Ceti's `Leray/Basic.lean` | signs agree with the library | none |
| §6.3 Checks | `a ∈ HF(L₀, K)`; concatenation | `a ∘ c ∈ HF(L₁, K)` with `c ∈ HF(L₁, L₀)`; `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)` | directions agree with GPS24a (2.25)–(2.26) | none |
| §6.4, §6.7 Checks | `𝔣 ⊆ 𝔣′` | wrappings avoiding `𝔣′` avoid `𝔣`: `HW_(𝔣′) → HW_𝔣`; `(X, 𝔣′) → (X, 𝔣)` is an inclusion by §4.1 (`𝔣 ⊆ 𝔣′`) | consistent with §4.1 | none |
| §6.5 direction | `O(L, K)` | nonzero only for `L` at least as wrapped; GPS20 (3.52): `CF(L₀, L₁)` for `L₀ > L₁` | agrees with Conventions 5 | none |
| §6.6 Checks | `ℂ`, one and two stops | `S_p = {p e^(±iε)}`; ends slide to `±i` inside `S¹ ∖ {±1}` | true | none |
| §7.1 fifth Check | graph of `d(cos q)` times a fibre | tangent `∂_(q₁)`, `∂_(p₂)` at `((π/2, −1), (0, s))`; `Z = −∂_(p₁) + s ∂_(p₂)`, not tangent; rescaled points `((π/2, −1/s), (0, 1))` | true | none |
| §8.2 `z³ − 3z` | paths to `∓2` | `z³ − 3z + 2 = (z − 1)²(z + 2)`, `z³ − 3z − 2 = (z + 1)²(z − 2)`; cycles `{0, √3}`, `{−√3, 0}` | directed `A₂` | none |
| §9.1–§9.2 Checks | `k_ℝ`, `k_([0,∞))`, `k_((0,∞))` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]`; conormals `ξ ≥ 0` for the closed, `ξ ≤ 0` for the open half-line | agree with Gui23 Example 1.2.3 (iii) | none |
| §9.3 Checks | `Λ = ∅ ⊆ T*M`; `∅ ⊆ S*M` | `supp F = π(SS F) = ∅`, so `F = 0`; second convention gives `Sh_(0_M)`, containing `k_M` | true | none |
| §9.5 normalization | `k_ℝ` at `(0,0)` with `∓x²/2`; `k_([0,∞))` at `(0, ξ)`; `k_N`, codimension `c` | `k[−1][½(1 + 1)] = k`, `k[½(−1 + 1)] = k`; shift `½(0 + 1 − 1) = 0`; `τ = c − n`, `d_p = c`, shift `0`; Gui23's shift `d + ½n + ½τ` gives `½c`, `½` and `−½`, the values of Gui23 Example 1.4.5 (1)–(2); `μ_p ≃ L[s − ½d_p]` | consistent with Gui23 Proposition 1.4.1 and (1.4.4) | none |
| §9.5 integrality | transverse graph | `τ ≡ n + d_p + 0 + 0`, so `τ + n − d_p` even; without `d_p`: `½(0 + 1) = ½` for `k_([0,∞))` | true; the negative control is right | none |
| §10.3–§10.4 Checks | `k₀` on `ℂ`; a line in `ℂ²` | `μ_p(k₀) = k`, `c = 1`: `ω⁻¹ = k[1]`, `[−1]` gives `k`; `μ_p(k_N[1]) = k[1]`, `ω⁻¹ = k[2]`, `[−2]` gives `k`; `Re(y dx) = y₁ dx₁ − y₂ dx₂` | agree with CKNS Corollary 5.11 and Definition 6.12 | none |
| DGAInfinity §2.5 unit, DG Check | `(id ⊗ g)(f ⊗ id)` | `(−1)^(|g||f|) f ⊗ g` against `(f ⊗ id)(id ⊗ g) = f ⊗ g` | Koszul sign as stated | none |
| EnhancedDerivedSheaves E2.10 unit, third Check | `{0, 1} → Δ[1]` | cores: two points each; `core Fun(Δ¹, −)`: two arrows against three | true | none |

**Supplier citations**, the changed sections first (each opened on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | CalibratedGeometry §5.2 | yes | yes | "State the unoriented quotient `U(n)/O(n)` separately" and "give the `U(n)/O(n)` comparison with the unoriented Lagrangian locus" |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | stable complex and unoriented real Grassmannian classification, fixed-rank carriers and their colimits |
| §5.4 | GeneralizedCohomology §2.4 | yes | yes | the stable category and its operations |
| §5.4 | GeneralizedCohomology §2.8 | yes | yes | Γ-spaces, very special ones, the Ω-spectrum, the K-theory multifunctor (Elmendorf–Mandell, Theorem 1.1), from which `c` is read off |
| §5.4 | GeneralizedCohomology §4.0 | yes | yes | `Sp(r)` connected and simply connected, first-column fibration `Sp(r−1) → Sp(r) → S^(4r−1)` |
| §5.4 | GeneralizedCohomology §4.5 | yes | yes | stable `BSp` through the designated inclusions |
| §5.4 | GeneralizedCohomology §5.4 | yes | yes for `ko`, `ku` | connective `ku`, `ko` from the bipermutative inner-product categories; complexification is built in §5.4 here |
| §5.4 | AlgebraicTopology §8.8c | yes | yes | abelian Eilenberg–MacLane models |
| §5.4 | CharacteristicClasses §3.2 | yes | yes | Stiefel–Whitney classes, for the new Check |
| §5.3 | ContactGeometry §5.1 | yes | yes | isotropic submanifolds and the conformal symplectic normal bundle; text changed by a letter only |
| §10.2 | ContactGeometry Layers 4–5 | yes | yes | symplectization and contactization; Legendrian neighbourhoods; text changed by letters only |
| §10.2 | GeneralizedCohomology §§2.8, 2.11 | yes | yes | Γ-space machine; cores, straightening, rectification, monoidal foundations |
| §7.1 | DGAInfinity §2.5 | added by this package | yes | Layer 2 ends with §2.4; the id 2.5 is free (the one "Section 2.5" in the README follows an author's name); the unit cites Conventions 5 and 8, §§0.2, 2.3 and `TauCeti.tensorEnrichedCategory`, all present |
| §10.1 | EnhancedDerivedSheaves E2.10 | added by this package | yes | Layer E2 ends with E2.9; E2.10 is mentioned nowhere; the unit cites E0.2–E0.5, E0.8, E2.7, E3.2 (*accessibleLocalization*), all present |
| §1.1 | DGFloer §6.2 | yes | yes | "Liouville domains": domains, Liouville fields and completions on Tau Ceti's `IsLiouvilleDomain`, `IsLiouvilleCompletion` |
| §1.2 | ContactGeometry §§4.1, 4.3 | yes | yes | the symplectization of a contact structure; Liouville fields and collars of contact-type hypersurfaces |
| §1.3 | DGFloer §6.0 | yes | yes | Hamiltonian vector fields `X_f = (ω♭)⁻¹ df`, symplectic maps and linearized flows |
| §1.3 | ContactGeometry §2.2 | yes | yes | flows of contact vector fields, with the conformal factor of the pulled-back form |
| §1.4 | ContactGeometry Layer 2, §5.3 | yes | yes | Reeb dynamics, contact vector fields and local flow; Legendrian submanifolds |
| §1.5 | CotangentLagrangian §2.3 | yes | yes | tangent-image predicates (isotropic and Lagrangian maps, embeddings) |
| §2.1 | MorseTheory §§1.2, 3.2 | yes | yes | critical Hessians and counts; proper Morse exhaustions bounded below |
| §2.1 | CerfTheory §3.1 | yes | yes | gradient-like vector fields of a Morse function |
| §2.1 | HeegaardFloer §1.0a | yes | yes | local stable dynamics: stable and unstable manifolds at hyperbolic zeros |
| §2.2 | GeometricTopology §1.3 | yes | yes | gluing along the boundary and handle attachment |
| §2.2 | CerfTheory §3.2 | yes | yes | attaching spheres, belt spheres, descending and ascending discs |
| §2.2 | ContactGeometry §5.3 | yes | yes | Legendrian submanifolds; the isotropic attaching spheres are stated in §2.2 here |
| §2.3 | ContactGeometry Layer 2, §5.4 | yes | yes | Reeb and contact vector fields; the strict Legendrian neighbourhood theorem |
| §3.1 | DGFloer §6.0 | yes | yes | Hamiltonian vector fields, for the defining function linear at infinity |
| §3.5 | DGFloer §6.2 | yes | yes | Liouville completions |
| §3.5 | GeometricTopology §1.3 | yes | yes | gluing along the boundary with collars |
| §4.1 | ContactGeometry §§5.3, 5.6 | yes | yes | Legendrians; unit cosphere bundles and unit conormals |
| §5.1 | CotangentLagrangian §2.3 | yes | yes | Lagrangian tangent images |
| §5.1 | CharacteristicClasses §3.2 | yes | yes | Chern classes, for `2c₁` |
| §5.2 | FukayaTheory FK1.1, Conventions | yes | yes | geometric and orientation carriers (background class, relative spin lifts); grading and sign conventions |
| §5.2 | CharacteristicClasses §3.2 | yes | yes | Stiefel–Whitney classes, for `w₂` |
| §5.2 | AlgebraicTopology §8.8c | yes | yes | functorial abelian Eilenberg–MacLane models |
| §6.1 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangians and their primitives |
| §6.1 | HeegaardFloer §5.1 | yes | yes | the Liouville setting for compact exact Lagrangians; the cylindrical non-compact notion is stated in §6.1 here |
| §6.2 | HeegaardFloer §§4.1, 5.1–5.2 | yes | yes | compatible almost complex structures; no-escape confinement; action and energy of strips |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | perturbation data and domain-dependent almost complex structures |
| §6.2 | FukayaTheory FK2.1, FK2.1a | yes | yes | universal domains and gluing data; the allowed-data carrier with its Liouville instance |
| §6.3 | HeegaardFloer §5.2 | yes | yes | action and energy identities |
| §6.3 | FukayaTheory Layer 9, Conventions | yes | yes | continuation in the Liouville exact branch; degree and sign conventions |
| §6.5 | DGAInfinity §§2.3, 5.2, 7.3 | yes | yes | `A∞` categories and functors; twisted complexes; `A∞` quotients |
| §6.5 | FukayaTheory Layer 9 | yes | yes | continuation maps, for the comparison with compact branes |
| §6.6 | ContactGeometry §§3.2, 5.3 | yes | yes | the Darboux theorem for contact forms; Legendrians |
| §6.7 | DGAInfinity §§2.3, 7.3 | yes | yes | `A∞` functors; the universal property of the quotient |
| §6.8 | DGAInfinity §§2.3, 7.3 | yes | yes | `A∞` categories and quotients, as for §6.5 |
| §7.1 | DGAInfinity §§2.3–2.4 | yes | yes | `A∞` categories, functors, modules and bimodules |
| §8.1 | DGFloer §6.2 | yes | yes | Liouville domains and completions |
| §8.1 | ContactGeometry §5.3 | yes | yes | Legendrians |
| §8.1 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangians |
| §8.2 | DGAInfinity §2.3 | yes | yes | `A∞` categories |
| §8.2 | FukayaTheory Layer 9 | yes | yes | continuation and the compact exact categories |
| §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes | yes | the enhanced derived category; tensor, internal Hom, pullback, pushforward |
| §9.1 | TopologicalSheafCohomology §0.1 | yes | yes | the constant-ring adapter and the cohomology comparison |
| §9.1 | Hyperfunctions §0.1 | yes | yes | supported cohomology and local cohomology sheaves |
| §9.5 | CotangentLagrangian §1.2 | yes | yes | the Liouville and canonical forms of `T*M` |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2 | yes | yes | coherent nerves, `Cat∞` and spaces; sheaves of spaces and descent (E2.7) |
| §10.1 | GeneralizedCohomology §2.11 | yes | yes | the quotient of a small stable category by a full stable subcategory, stable and initial |
| §10.3 | ContactGeometry §1.2 | yes | yes | the annihilator line, local contact forms and coorientations |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | the abstract heart of a t-structure and its cohomology |

The rows of the unchanged sections were resolved again by heading on main; so were the citations made outside the needs lines (DGFloer §6.3; ContactGeometry §6.4; HeegaardFloer and FukayaTheory in the layer Dependencies; DGAInfinity §5.5; EnhancedDerivedSheaves E0.8, E2.7; Hyperfunctions Layer 3a): all present. RealAnalyticGeometry says in its own words that subanalytic sets are outside it, as the Scope paragraph reports.

Dependency check: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Every supplier is on main; none is on the never-cite list.

**Duplication and ownership.** Searched the READMEs on main and at the open heads, by object, for Liouville sectors, wrapped and partially wrapped Fukaya categories, Weinstein manifolds, linking disks, microsupport, microsheaves, Maslov data, the stable Lagrangian Grassmannian and the inertia index of three Lagrangians: no other roadmap or board package states any of them ("inertia index" elsewhere is the negative index of a Hessian or Sylvester's law). The Leray form of a triple is MetaplecticAutomorphicForms's (its Layer 2) and is in Tau Ceti; this roadmap cites the library declaration and states only the comparison of its own inertia index with it. Lefschetz fibrations in FourManifolds are the topological four-dimensional ones, as the Scope paragraph says. No open pull request changes this roadmap or drops an id it cites, and no other pull request or package adds the ids 2.5 or E2.10.

Overlap check: read ContactGeometry, CotangentLagrangian, DGFloer (main), FukayaTheory, EmbeddedContactHomologyDictionary, GaugeQuiltFieldTheory (open); nothing shared.

Downstream use: GPS24b Theorem 1.1 (`Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`), 6 clauses: `W(T*M, Λ)` → §6.8; `Perf` → DGAInfinity §5.5; `Sh_Λ(M)` → §9.3 with Conventions 6; compact objects → EnhancedDerivedSheaves E0.8; grading/orientation data of the fibre polarization → §§5.2–5.3; `M` real-analytic and `Λ` subanalytic → declared outside the roadmap, with the roadmap that states the theorem as owner.
Downstream use: GPS24a Theorem 1.5 (Künneth embedding), 4 clauses: `W(X, 𝔣)` → §6.5; product stop → §4.3; cylindrization → §7.1; functor with two entries → DGAInfinity §2.5 (addition).
Downstream use: CKNS Theorem 6.13 (perverse t-structure), 5 clauses: complex contact `V` and `Ṽ` → §10.3; `μsh` → §10.1; canonical Maslov datum → §5.4 with §§10.2–10.3; `ω_p^(−1)` and the shift `[−n]` → §§10.3–10.4; hearts → EtaleDualityAndPerverseSheaves §2.1.
None of the three is statable at the pins (no carrier for sectors, wrapped Floer cohomology or unbounded sheaf categories with supports), and the module docstring says so for each strand.

**Principles.** No route-specific shortcut, no re-planned roadmap, a single direction of supply, no algorithm, no gap token or "must provide" line, no machine path, pull-request number or process word in the README, the Lean file, the manifest or the two units. All sixteen cited works are in the manifest (fifteen certified from an open repository, KS90 uncertified). The layers are the roadmap's own: beside GPS24a's contents (foundations, basic properties, cobordisms, linking disks, exact triangle, products, Künneth, generation, stopped inclusions, pushouts, sectorial hypersurfaces, descent) the README places sectors with corners (its §12) in Layer 3, linking disks (its §5) inside Layer 6, and has no layer for its §§3–4, 6, 9–11, 13–14.

Source independence: 13 passages compared with 7 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26), none copied; the two closest are in C01 (longest common run 11 words, a defining hypothesis of GPS24a Definition 1.7); largest share GPS24a, 79 of 305 locators; contents compared with GPS24a: independent.

Research link: Layers 1–8 are the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) state stop removal, the Künneth embedding, generation and sectorial descent; Layers 9–10 that of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende for microsheaves and perverse microsheaves, used by Gunningham–Safronov and Hedicke–Shelukhin. Rests on the README's Downstream consumers and on GPS24a §1, NS20 §6 and CKNS §§4–6 as read.

## Not verifiable

- KS90 (uncertified, no text): its locators stand beside Gui23 locators that were read, except the parity formula of §9.4, which the README proves and which was recomputed above.
- Lyu15 beyond §0.25, GS26, Syl19, GiP17, Sei00 and Sei01 were outside this round's sample; their locators stand as read in the earlier rounds.
- Automatic checks set aside as false positives: the lead that `IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion` and `IsWeinstein.isClosed_subcritical` occur nowhere at the pins (they are this roadmap's own and `Suggested.lean` declares them); the lead that EnhancedDerivedSheaves has no E2.10 (the package adds it); the unknown identifier `about` (a word of the module docstring); the lead that `IsWeinstein` lost `[FiniteDimensional ℝ E]` (its type does not mention it).

## Source issues

- **Error** in GPS24b at Remark 5.2, printed pages 37–38: the source says `ℤ × B(ℤ/2) ≃ Pic ℤ` is an isomorphism of infinite loop spaces and deloops it to a product in (5.6); it should be an equivalence of spaces only, the delooped target having a nonzero k-invariant; affects a stated result.
- **Error** in HS26 at §2.3, printed page 10: the source says the boundary of a Weinstein manifold is connected; it should be so in dimension at least four, since the cotangent bundle of the circle has two boundary circles; affects nothing.
- **Misprint** in Eli18 at condition (L1), §1: the source says the Lyapunov inequality is strict at every point; it should be non-strict, since both sides vanish at the zeros of the Liouville field; affects nothing.
- **Misprint** in NS20 at §6, printed page 26: the source says the kernel consists of sheaves microsupported in the base minus the open set, with restriction maps from the smaller open set to the larger; it should be the cotangent bundle minus the open set, with maps from the larger to the smaller; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions and proves no research theorem (README Summary, first paragraph); its three headline statements are elementary, and the research theorems it serves are cited remarks.
- Licence: NS20 and Gui23 are cited in the References as arXiv texts only; KS90 is uncertified and its citations were not read.
- Not tested: the bibliographic data of CKNS, GS26 and HS26 (journal volumes dated 2026 in the References) were not checked against the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84a1a5bbf448a6f44d64929e0c14581b8cad9190", "job": "REV-PKG-WrappedFukayaCategoriesDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
