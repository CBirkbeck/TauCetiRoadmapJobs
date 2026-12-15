<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7744953823 -->
Review (claude) of 6dbaa95

Verdict: needs_changes

**Source independence:** 22 passages compared with 8 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26, Sei00), none shared beyond what a definition forces; largest share GPS24a, 80 of 299 source mentions; contents compared with GPS24a (and GPS20, the second largest): independent — the ten layers do not map onto either paper's sections, and the one run in a source's order (§§6.3, 6.4, 6.5, 6.7 against GPS20 §§3.3–3.6) is forced by the `*Needs:*` lines of §§6.4, 6.5 and 6.7.

**Research link:** Layers 1–8 are the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) state sectorial descent, the Künneth embedding and generation; Layers 9–10 that of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende for microsheaves and perverse microsheaves, used by Gunningham–Safronov and Hedicke–Shelukhin. Rests on the README's Downstream consumers and on GPS24a §1 and CKNS §1.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The classifying spaces and maps that define a Maslov datum in §10.2 and the canonical datum in §10.3 are supplied by no cited section

   An implementer of §10.2 has to write "a null-homotopy of `U → BU → B(U/O) → B²Pic(C)`" (the definition of a `C`-Maslov datum, line 1357) and prove that a stable polarization gives one "by composing its null-homotopy of `U → B(U/O)` with `B(U/O) → B²Pic(C)`" (line 1364). The `*Needs:*` line of §10.2 (line 1375) offers one homotopy-theoretic supplier, AlgebraicTopology §8.8, and the supplier contracts describe it as "§8.8 (classifying spaces)". I opened that section on main: it is "Nonabelian classifying spaces", the bar/nerve construction `Bπ` "for every discrete group π", proved to be a `K(π, 1)`. `BU` is not a `K(π, 1)`, and the section states neither the classifying space of a topological group, nor `U/O` with a delooping, nor the space `Pic(C)` of invertible objects of a symmetric monoidal stable ∞-category with its deloopings, nor the map `B(U/O) → B²Pic(C)`. §10.3 uses `S → BSp → BU → B(U/O) → B(τ_(≤2)(U/O))` (line 1387) and its `*Needs:*` line (line 1412) names no supplier for any of these at all. A search of the roadmaps on main and at the open heads finds `B²Pic` nowhere, and `U/O` only in HomotopySpheres (which may not be cited as a supplier) and in an unrelated arithmetic roadmap; the introduction of CharacteristicClasses attributes the numerable `BO`/`BU` classification to TopologicalKTheory T1.

   The Eilenberg–MacLane half of the story is fine: §5.2's maps to `K(ℤ, 1)` and `K(ℤ/2, 2)` rest on AlgebraicTopology §8.8c, which does state those models. The smallest repair is therefore confined to §§10.2–10.3: cite, by roadmap and section, an owner for the classifying map `U → BU` of a stable complex bundle and for `BSp → BU` (and drop §8.8 from the two lines unless something else there is used); and state the objects nobody owns — `U/O` and `B(U/O)`, `Pic(C)` as a grouplike `E∞`-space with `B²Pic(C)`, the truncation `τ_(≤2)(U/O)`, and the map `B(U/O) → B²Pic(C)` — either in a section of this roadmap with the locators already used (NS20 Definition 10.16, CKNS Lemma 3.7 and Definition 4.23, GPS24b Remark 5.2 for `C` the derived category of `ℤ`), or as an addition at the end of the layer of the roadmap where a text on that subject would state them, cited like the two additions the package already makes. The third Check of §10.2 (`Pic(C) = ℤ × B(ℤ/2)`) then has a defined left-hand side.

**Summary.** The package is in good shape: `Suggested.lean` elaborates with `sorry` as its only warning, every sampled locator supports the statement made at it, the signs and normalizations of the inertia index and of the microstalk agree with each other and with the sources, and no other roadmap owns any of its objects. One finding blocks: the Maslov data of §§10.2–10.3 are built from `BU`, `B(U/O)`, `Pic(C)` and its deloopings, and the only supplier cited for them states classifying spaces of discrete groups. There are three small corrections and two format notes, none blocking.

## C01 — The cited fact of §3.5 keeps one of the two hypotheses of GPS20 Lemma 2.31

§3.5 (line 568) says that "for extensions `f` bounded in `C^∞`, `X̄` is a Liouville manifold". GPS20 Lemma 2.31 (GPS20 line 878) asks in addition that the extension still satisfy the two properties listed in Proposition 2.25: support inside `F₀ × ℂ` for a Liouville domain `F₀ ⊆ F`, and agreement with functions `f_(±∞)` on `F` for `|I|` large (GPS20 lines 795–796). For `F` a point both are automatic or harmless, so I have no instance on which the shortened sentence fails; it is a cited remark that states less than its source. Add "and satisfying the two conditions of Proposition 2.25".

## C02 — §9.1 and the module docstring do not mention the supported cohomology the pinned Tau Ceti already has

§9.1 compares its `RΓ_Z` only with Hyperfunctions §0.1, described as supported cohomology "for bounded-below complexes of complex vector spaces", and the docstring of `Suggested.lean` says the pinned libraries do not have sections with supports. At the pin, `TauCeti/Topology/Sheaves/SupportedCohomology/` (`Sections.lean`, `Derived.lean`) has, for a closed `S`, a commutative ring `R` and a sheaf of `R`-modules `F`, the supported sections `Γ_S(W, F)` and their right derived functors, identified with `Extⁿ(Q_S(W), F)`; Hyperfunctions §0.1 itself opens by consuming exactly that. What is missing at the pin is the object the roadmap needs, `RΓ_Z F` for an unbounded complex with its stalks, so the "not statable" verdict stands. Say so precisely in both places, name the Tau Ceti carrier under "From Tau Ceti", and add to §9.1 the agreement in the case of a single sheaf in degree `0` (the cohomology of `RΓ_Z F` is the library's supported cohomology), which is the comparison a reader will look for.

## C03 — The proved `example` on `inertiaForm` unfolds the definition

The `example` after `inertiaIndex` in `Suggested.lean` closes by `simp [inertiaForm]` and restates the formula in the docstring of `inertiaForm`; it also mirrors the fourth Check of §9.4 (the cyclic order). It asks nothing of an implementer. Delete it from `Suggested.lean`; the README keeps the Check, which is the stronger test since it computes the signature `−1` against `+1`.

## N01 — `IsWeinstein` is stated for a finite-dimensional manifold in the README and without that hypothesis in Lean

The structure's type does not mention `[FiniteDimensional ℝ E]`, so the section variable is not part of it; the three theorems carry it. Nothing changes mathematically. Either say "finite-dimensional" at the theorems rather than at the definition in §2.1, or leave it.

## N02 — The two additions cite works their suppliers' reference lists lack

The unit for DGAInfinity §2.5 cites Lyubashenko's *A∞-morphisms with several entries* and the unit for EnhancedDerivedSheaves E2.10 cites Nadler–Shende; neither supplier lists the work under its References, and neither names this roadmap among its downstream consumers. The port adds those list lines with the units. In E2.10 the `*Needs:*` line stands after the Checks, where the layer's last unit (E2.9) puts it before them.

## Questions for the author

- §6.4 attributes to AS10 §3 a definition of `HW` as a direct limit over slopes. The introduction of AS10 (AS10 lines 65–80) describes the direct limit and then replaces it by a homotopy direct limit at chain level; I did not read §3 closely enough to say which of the two it defines. Is the cohomology-level limit what §3 states?
- EnhancedDerivedSheaves (its section on stable subcategories) attributes the stable quotient `C/D` to BordismFormalGroups F6.5, while §10.1 here cites GeneralizedCohomology §2.11, which does state it (a bullet near the end of that section). Both exist on main; is §2.11 the intended owner?

## Verified sound

**Elaboration.** `lake env lean` on `packages/WrappedFukayaCategoriesDictionary/Suggested.lean` from the content checkout: five warnings, all `declaration uses sorry` (lines 114, 126, 143, 194, 207); no error, no `set_option`, no sorried data. Elaborated types of all nine declarations compared with the README statements (`#check @name` output): generality agrees; the only difference is N01. The norm in `IsWeinstein.gradientLike` is the Riemannian one (instance `instNormedAddCommGroupOfRiemannianBundle…`, checked with `pp.explicit` on a scratch copy), not the model norm of `E`.

**One-tactic probe**, all five sorried theorems, on a scratch copy with `first | rfl | simp | infer_instance | simp [inertiaIndex, inertiaForm] | exact?`: none closes. No padding among the theorems (the `example` is C03).

**Headline theorems.** (1) Weinstein skeleton: stated (`IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion`, `IsWeinstein.isClosed_subcritical`); the "mostly Lagrangian" predicate is named in the docstring as not statable. (2) Inertia index: stated (`inertiaIndex_modEq`, `inertiaIndex_eq_signature_lerayForm`). (3) Microstalk shift and zero-section microstalk: named in the docstring as not statable (reason checked, C02); its linear-algebra content is (2).

**Library declarations opened at the pin** (all exist with the stated content): Tau Ceti `IsLiouvilleDomain` (`Geometry/Symplectic/Liouville/Domain.lean`), `IsLiouvilleCompletion`, `IsLiouvilleCompletion.existsUnique_flowOf_eq` (`Liouville/Completion.lean`), `isLiouvilleCompletion_closedBall` (`Liouville/Ball.lean`), `IsLiouvilleVectorField`, `IsContactType`, `IsLinearAtInfinity` (`F = a·r + b` off a compact set), `liouvilleRadialCoordinate`, `IsExactLiouvilleEmbedding`, `isExactLiouvilleEmbedding_id`, `IsExactLiouvilleEmbedding.comp`, `SmoothTwoForm.hamiltonianVectorField` (`ι_X σ = df`), `CotangentBundle.symplecticForm` (`−dλ`, `Σ dqᵢ ∧ dpᵢ`), `IsLagrangianEmbedding`, `IsExactLagrangianMap`, `IsLegendrianEmbedding`, `IsRealPolarization`, `TotallyRealLoop.maslovIndex`, `SymplecticForm`, `SymplecticForm.orthogonal`, `SymplecticForm.IsLagrangian` (`ω.orthogonal L = L`), `LinearMap.BilinForm.lerayForm`, `lerayForm_mk_eq_lerayGraphForm` (`Leray/Reduction.lean`), `flowOf`, `IsIsotropicMap`, `IsMorse`, `manifoldMorseIndex`, `exists_isMorse_isProperMap_bddBelow` (σ-compact), `AInfinityCategory`, `AInfinityFunctor`, `SSet.catInfty`, `TopCat.locallyConstantRingCatSheaf`, `TopCat.sheafModuleCatEquivLocallyConstant`, `TauCeti.tensorEnrichedCategory`; Mathlib `sigPos`, `sigNeg` (root namespace), `QuadraticForm.sigPos_add_sigNeg_add_radical`, `Bundle.RiemannianBundle`, `IsContinuousRiemannianBundle`, `mvfderiv`, `Manifold.IsImmersion`, `Manifold.IsSmoothEmbedding`, `ModelWithCorners.boundary`. Duplication by object: no inertia or triple index, skeleton, Weinstein or microsupport declaration at either pin.

**Sampled locators** (15 targets, all read in the extractions; every one supports the statement):
§1.1 HS26 §2.3 (HS26 lines 458–468), GPS20 §2.2, Examples 2.2–2.3 (GPS20 lines 344–379); §1.2 HS26 §2.3 (lines 469–475), GPS20 line 361; §1.4 GPS20 Definition 3.22 (line 1886), GPS24a §2.1 (line 974); §2.1 HS26 §2.3 (lines 476–494), GiP17 Definition 1.8 (line 95), GPS24a §1.3 (lines 368–382), Eli18 (L1) (line 59), HS26 §1 (lines 104–105); §2.3 GPS24a §1.1 (lines 250–254), GPS20 Definitions 2.14, 2.17, Example 2.15 (lines 563, 596–602, 579), HS26 §2.4 (lines 503–518); §3.5 GPS20 §2.7, (2.16)–(2.17), Remarks 2.29–2.30, Lemmas 2.31–2.32 (lines 850–917), see C01; §4.2 GPS24a after (1.5) (lines 300–303), GPS20 Remark 2.16 (line 586); §5.1 Sei00 §2b (b), (c), Lemmas 2.2–2.3, Example 2.10 (lines 185–233, 347); §5.2 GPS24b §5.3, Remark 5.2, (5.6) (lines 1460–1526), Sei00 Example 2.7 (line 307); §6.1 GPS24a Definition 2.25, Lemma 7.2 (lines 1618, 3025); §6.3 GPS20 Definition 3.25, Proposition 3.23, Lemma 3.26 (lines 1928, 1898, 1936), GPS24a Lemma-Definition 2.28 (line 1695); §6.4 GPS20 §3.4, Lemma 3.27 (lines 1974–1995), GPS24a Definition 2.11 (iii) (line 1356); §6.5 GPS20 Definitions 3.34–3.36, Lemma 3.37, Proposition 3.39 (lines 2172–2240), GPS24a Definitions 2.15, 2.31, Lemma 2.16; §10.1 NS20 §6 and Remark 6.1 (lines 1105–1159), CKNS Definitions 4.4–4.5 (lines 481–496), Gui23 Definition 10.1.1, Remark 10.1.3, Theorem 1.3.8; §10.3 CKNS Definitions 2.1, 2.3, 6.12, Example 2.2, Lemma 3.7, Definition 3.8, Corollaries 1.3, 5.11, Proposition 6.9 (lines 164–194, 342–346, 109–113, 1128, 1326–1328, 1384). Outside the sample I also read Gui23 Definition 1.2.1, Example 1.2.3, (1.4.1)–(1.4.4), Proposition 1.4.1 and Example 1.4.5, and GPS24a Definition 1.7 and Example 1.9, because the headline statements rest on them. No locator was flagged by the author as unverified.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 skeleton, `liouvilleSkeleton` | `ℂⁿ`; `T*ℝ`; symplectization `ℝ × Y`; empty `M` | `φ_t(z) = e^(t/2) z`, only `0` stays bounded; zero section of `T*ℝ` fixed and non-compact; `(−5, y)` reaches `[0,1] × Y` at `t = 5.5` but `∂_s` is inward at `s = 0`; both sides empty | holds | none |
| §1.2 cylindrical | line `{y = 1}` in `ℂ` | `Z = ½(x∂_x + ∂_y)` not tangent; `λ` restricts to `−½ dx` | Check true | none |
| §1.3 `[Z, X_I] = (α−1)X_I` | `I = y` on `ℂ` | `X_y = ∂_x`, `[½x∂_x, ∂_x] = −½∂_x`, `α − 1 = −½` | holds | none |
| §1.4 positivity | `iℝ` in `ℂ`; fibre of `T*ℝ` | contact form `½ dθ`; `dx` at `p = 1`, `−dx` at `p = −1` | Checks true | none |
| §2.1 `IsWeinstein` | `ℂⁿ`, `φ = ‖z‖²`; `T*S¹` with `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p`; `φ = ‖z‖⁴` with metric `8‖z‖² g`; `dim 0` | `1 ≥ δ(¼ + 4)` so `δ = 4/17`; divergence `ε cos θ + 1 − ε cos θ = 1`, `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`, indices `0` at `(0,0)`, `1` at `(π,0)`; `‖Z‖² = ‖dφ‖² = 2‖z‖⁴`, `dφ(Z) = 2‖z‖⁴`, `δ = ½`; point: both sets `{pt}` | definition separates Morse from non-Morse only through `isMorse`, as the README says | none |
| `IsWeinstein.skeleton_eq` | route re-derived for an arbitrary family of inner products | `dφ(Z) ≥ δ‖Z‖²` pointwise gives `Z = 0` on the `ω`-limit set; zeros finite since `Z = 0 ⇔ dφ = 0`; smoothness of `Z` from `interior_eq` and nondegeneracy | true without continuity | none |
| `IsWeinstein.exists_isotropic_immersion` | index `0`; index `n`; `T*S¹` at `(π, 0)` | `ℝ⁰ ↦ {p}`; linearization `(−ε, 1 + ε)`, stable dimension `1 = n`; `σ(v,w) = e^(−t) σ(dψ_t v, dψ_t w) → 0` | true | none |
| `IsWeinstein.isClosed_subcritical` | limit of index-`<n` stable sets inside an index-`n` stable set | forces a point `y ≠ q` of the unstable set of `q` in the (closed) skeleton, so its forward limit `q′ ≠ q` lies in the closed image of the cocore: impossible for a rest point | true; only closedness of the cocore is used | none |
| §2.3 open book | `S³ ⊂ ℂ²`, page `θ = 0` | `α = ½(x₁dy₁ − y₁dx₁)`, `dα = dx₁ ∧ dy₁` | Check true | none |
| §3.5 completion | `F = pt`; `ℂ_(Re≥0)²`; `α = 1` | `ℂ`; `ℂ²`; `T*Bⁿ ↦ T*ℝⁿ` (GPS20 Remark 2.30) | Checks true | C01 |
| §4.2 relative skeleton | `𝔣 = ∅`; `(ℂ, {e^(iθ₀)})`; monotonicity | `𝔠_X`; closed ray; `𝔣 ⊆ 𝔣′ ⇒ ⊆`; compact iff `𝔣 = ∅` | holds | none |
| §5.1 Maslov coverings | `N = 2`; `S²` | `2c₁ ≡ 0`; `2c₁ = 4`, zero mod `4`, nonzero in `ℤ` | Checks true | none |
| §5.2 torsor | `L = S¹`; Klein bottle in `T*Q` | `H⁰(ℤ) ⊕ H¹(ℤ/2) = ℤ ⊕ ℤ/2`; `w₁(TL) + w₁(ξ) = 2w₁ = 0` | Checks true | none |
| §6.1 branes | `iℝ`, `ℝ` in `(ℂ, {±1})`; `{y = 1}` | ends `±i` off the stop; ends `±1` on it; not cylindrical | Checks true | none |
| §6.3 direction | `c ∈ HF(L₁, L₀)`, `a ∈ HF(L₀, K)` | `m₂(a, c) ∈ HF(L₁, K)`; concatenation `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)` | agrees with GPS20 (3.44) and Conventions 5 | none |
| §§4.1, 6.4, 6.7 stop removal | `𝔣 ⊆ 𝔣′` | inclusion `(X, 𝔣′) → (X, 𝔣)`; `HW_(𝔣′) → HW_𝔣` | same direction in all three, and in GPS24a (1.1) | none |
| §6.5 directed category | `O(L, K)` | `CF` for `L > K`, `ℤ` on the diagonal, `0` otherwise (GPS20 (3.52)) | holds | none |
| §8.2 `z³ − 3z` | fibre over `0`, paths to `∓2` | `{0, ±√3}`; `0, √3 → 1`; `−√3, 0 → −1`; one common point | `A₂` | none |
| §9.1 `RΓ_Z` | `k_ℝ`, `Z = {0}`; `Z = {x ≤ 0}`; `k_((0,∞))` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]` | Checks true | C02 |
| §9.2 microsupport | `k_([0,∞))`, `k_((0,∞))` | `ξ ≥ 0` (closed, inward), `ξ ≤ 0` (open, outward): Gui23 Example 1.2.3 (iii) | agree | none |
| `inertiaForm`, `inertiaIndex` | `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x ∓ ∂_ξ))`; `λ₁ = λ₃`; all equal; `V = 0`; `−σ`; third term reversed | `q = ab + bc − ca`, eigenvalues `½, ½, −1`, `τ = +1`; `q = ab − bc − ca`, `τ = −1`; `q = σ(x₁ − x₃, x₂)`, `τ = 0`; `q = 0`; `0`; signs flip; `ab + bc + ca`, `τ = −1` | definition pinned by the cyclic order | none |
| `inertiaIndex_modEq` | transverse lines; `λ₁ = λ₂ ⋔ λ₃`; all equal; `n = 0` | `±1 ≡ 1`; `0 ≡ n + n`; `0 ≡ 4n`; `0 ≡ 0`; radical map `(a,b,c) ↦ (b+c, a+c, a+b)` checked into and out of the radical | true | none |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀+e₁))`; middle inside first | `e₁ = −e₀ + (e₀ + e₁)`, `Ty = c e₀`, `½σ(ce₁, ce₀) = −c²/2`, both sides `−1`; `q = σ(x₃−c, x₁−a) + σ(a,c)` and `σ(a,c) = 2·½σ(y, Ty)`; zero form on the zero space, `τ = 0` | true; sign matches `lerayGraphMap` (`y + Ty ∈ L₂`) | none |
| §9.5 microstalk | `k_ℝ` at `(0,0)` with `∓x²/2`; `k_([0,∞))` at `(0, ξ > 0)`; `k_N`, codimension `c` | `k[−1][1] = k` and `k[0] = k`, consistent with Gui23 Proposition 1.4.1 (`½(τ₀ − τ₁) = −1`); shift `½(0 + 1 − 1) = 0`; `τ = c − n`, `d_p = c`, shift `0`; Gui23 shift `d + ½n + ½τ = ½c`, equal to Gui23 Example 1.4.5 | normalization consistent with the source's examples | none |
| §10.1 `μsh^pre` | `Ω = ∅`; `M = pt`; inclusion `Ω′ ⊆ Ω` | `Sh/Sh = 0`; `Sh(pt)`; kernels grow as `Ω` shrinks, so restriction goes `Ω → Ω′` | holds (NS20 prints the opposite direction, see Source issues) | none |
| §10.2 Maslov datum | providers of `BU`, `B(U/O)`, `B²Pic(C)` | AlgebraicTopology §8.8: `K(π,1)` of discrete `π` only | not supplied | R01 |
| §§10.3–10.4 normalization | `k₀` on `ℂ`; `k₀[1]`; line in `ℂ²` | `μ_p = k`, `ω⁻¹ = k[1]`, `[−1]`: `k`; `k[1]` not in `C^(≥0)`; `μ_p(k_N[1]) = k[1]`, `[1][−2]`: `k` | agrees with perversity of `k₀`, `k_N[1]` and with CKNS Corollary 5.11 | none |
| Addition DGAInfinity §2.5 | DG functor out of `A ⊗ B`, `f`, `g` odd | `(id ⊗ g)(f ⊗ id) = (−1)^(‖f‖‖g‖) f ⊗ g`, `(f ⊗ id)(id ⊗ g) = f ⊗ g` | Koszul sign in the `k = l = 1` equation is right | none |
| Addition EnhancedDerivedSheaves E2.10 | point space; `{0,1} → Δ[1]` | only the value on `∅` changes; cores `2, 2`; arrows `2` against `3` | Checks true and separating | none |

**Supplier citations.** Every cited section exists on main; `depcheck: 33 roadmaps, 131 edges, 0 problem(s)` (no UPWARD, CYCLE or `moved:` line). DGAInfinity's Layer 2 ends with §2.4 and EnhancedDerivedSheaves' Layer E2 with E2.9, so the ids 2.5 and E2.10 are the next free ones; neither id is mentioned in its supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes | yes | `ι_X ω = df` read in §6.0 |
| Conventions, §§1.2–1.4, 2.2–2.3, 4.1, 5.3, 6.6, 8.1, 10.2–10.3 | ContactGeometry §1.2, Layer 2 with §2.2, §3.2, Layer 4 with §§4.1, 4.3, Layer 5 with §§5.1, 5.3, 5.4, 5.6, §6.4 | yes | yes | `ω = −dλ` and the adapter to `ω = dλ_D` read in Conventions 7 and §6.4 |
| Conventions, §§1.5, 5.1, 6.1, 8.1, 9.5 | CotangentLagrangian §§1.2, 2.2, 2.3 | yes | yes | by heading |
| 1.3 | ContactGeometry §2.2 | yes | yes | flows of contact vector fields: the field of a function `H` and the converse, that a field whose local flow preserves `ξ` is `X_(α(X))`, which is what the bijection with `1`-linear functions uses |
| §2.1 | HeegaardFloer §1.0a | yes | yes | stable manifolds at hyperbolic zeros of general `C^k` fields, injectively immersed parametrizations |
| §§6.1–6.3 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | §5.1 has the proper cylindrical exact-pair sector with disjoint Legendrian ends |
| 6.2 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | §4.1 compatible and tame almost complex structures; §5.1 cylindrical `J` on a finite-type Liouville completion; §5.2 the strip complex, with `ι_(X_H) ω = dH` as in Conventions 2 |
| §§5.2, 6.2–6.3, 6.5, 8.2 | FukayaTheory Conventions, FK1.1, FK2.1, FK2.1a, Layer 9 | yes | yes | `ι_(X_H) ω = −dH` and the input order read in Conventions |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | by heading |
| §§6.5, 6.7–6.8, 7.1, 8.2 | DGAInfinity §§2.3, 2.4, 5.2, 7.3 (and §5.5 from Downstream consumers) | yes | yes | |
| §7.1 | DGAInfinity §2.5 | added by this package | yes | reviewed above |
| Addition §2.5 | DGAInfinity Conventions 5 and 8, §§0.2, 2.3 | yes | yes | coaugmented `TauCeti.TensorWords` in §0.2 |
| §2.1 | MorseTheory §§1.2, 3.2 | yes | yes | by heading |
| §§2.1–2.2 | CerfTheory §§3.1, 3.2 | yes | yes | |
| §§2.2, 3.5 | GeometricTopology §1.3 | yes | yes | by heading |
| §§5.1–5.2 | CharacteristicClasses §3.2 | yes | yes | |
| §5.2 | AlgebraicTopology §8.8c | yes | yes | Eilenberg–MacLane models |
| §10.2 | AlgebraicTopology §8.8 | yes | **no** | discrete groups only: R01 |
| Conventions, §§9.1, 10.1 | EnhancedDerivedSheaves E0.5, E1.3, E1.4 (and E0.8 from Downstream consumers) | yes | yes | *enhancedDerived.isStable*, *enhancedPullback*, *enhancedPushforward* read |
| §10.1 | EnhancedDerivedSheaves E2.10 | added by this package | yes | reviewed above |
| Addition E2.10 | EnhancedDerivedSheaves E0.2, E0.3, E0.4, E0.5, E0.8, E2.7, E3.2 | yes | yes | E3.2 (*accessibleLocalization*) is in a later layer; E2.7 already uses accessible localization, no cycle |
| Conventions, §9.1 | TopologicalSheafCohomology §0.1 | yes | yes | |
| §10.1 | GeneralizedCohomology §2.11 | yes | yes | the bullet on `C/D` for small stable `C`; see Questions |
| §9.1 | Hyperfunctions §0.1 | yes | yes, for the comparison | see C02 |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | |

**Duplication and ownership.** Searched the READMEs on main and at the open heads for Liouville sector, Weinstein manifold or domain, wrapped Floer or Fukaya, mostly Legendrian, Maslov covering, graded Lagrangian, stable polarization, microsupport, microstalk, microsheaves, Kashiwara–Schapira, Kashiwara or inertia index of a triple, Fukaya–Seidel, sheaves of ∞-categories, functors with two entries: no owner anywhere ("inertia index" occurs in MorseTheory and CerfTheory for the index of a Hessian, a different object; "Lefschetz fibration" in FourManifolds is the topological notion the README already sets apart). The board's package index holds no roadmap on these subjects either.

Overlap check: read ContactGeometry, CotangentLagrangian, FukayaTheory (main), DGFloer, EmbeddedContactHomologyDictionary, GaugeQuiltFieldTheory (open); nothing shared (GaugeQuiltFieldTheory uses a chosen fourfold Maslov cover on compact monotone manifolds and defines no general notion). The symplectization, Liouville collars and Legendrians stay with ContactGeometry, exact Lagrangians with CotangentLagrangian, compact branes and their Floer data with FukayaTheory, completions with DGFloer, all cited by section.

Downstream use: GPS24b Theorem 1.1 (`Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`), 6 clauses: `W(T*M, Λ)` → §6.8; `Perf` → DGAInfinity §5.5; `Sh_Λ(M)` → §9.3 with Conventions 6; compact objects → EnhancedDerivedSheaves E0.8; grading/orientation data from the fibre polarization → §§5.2–5.3; `M` real-analytic and `Λ` subanalytic → declared outside the roadmap, with RealAnalyticGeometry's exclusion of subanalytic sets confirmed in its introduction.
Downstream use: GPS24a Theorem 1.5 (Künneth embedding), 4 clauses: `W(X, 𝔣)` → §6.5; product stop → §4.3; cylindrization → §7.1; functor with two entries → DGAInfinity §2.5 (addition).
Downstream use: CKNS Theorem 6.13 (perverse t-structure), 5 clauses: complex contact `V` and `Ṽ` → §10.3; `μsh` → §10.1; canonical Maslov datum → §§10.2–10.3, provider of its classifying spaces missing (R01); `ω_p^(−1)` → §10.3; hearts → EtaleDualityAndPerverseSheaves §2.1.
None of the three is statable at the pins; the docstring says so for each strand.

**Principles.** No route-specific shortcut (definitions are stated at GPS generality, with `α`-defining functions, open sectors and arbitrary closed stops); no re-planned roadmap; single direction of supply; no algorithm; no gap token or "must provide" line; no machine path, pull-request number or process word in the README, the Lean file, the manifest or the additions.

Source independence: 22 passages compared with 8 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26, Sei00), none shared beyond what a definition forces; largest share GPS24a, 80 of 299 source mentions; contents compared with GPS24a (and GPS20, the second largest): independent — the ten layers do not map onto either paper's sections, and the one run in a source's order (§§6.3, 6.4, 6.5, 6.7 against GPS20 §§3.3–3.6) is forced by the `*Needs:*` lines of §§6.4, 6.5 and 6.7.

Research link: Layers 1–8 are the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) state sectorial descent, the Künneth embedding and generation; Layers 9–10 that of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende for microsheaves and perverse microsheaves, used by Gunningham–Safronov and Hedicke–Shelukhin. Rests on the README's Downstream consumers and on GPS24a §1 and CKNS §1.

## Not verifiable

- KS90 (uncertified, no text): Definition 5.1.2, Theorem 6.1.2, Proposition 7.5.3, §A.3 and Theorem A.3.2 are cited by locator only. Each is paired in the README with a Gui23 locator that I did read, except the parity formula of §9.4, which the README proves and which I recomputed.
- Sei01, Syl19, Lyu15, GS26 and the GiP17 statements of §8.1 were not in the sample and were not opened beyond GiP17 Definition 1.8.
- The LeanSearch half of the library near-match list timed out for every declaration; the duplication audit rests on my own searches of the pinned sources.
- Automatic checks set aside as false positives: the lead that `IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion` and `IsWeinstein.isClosed_subcritical` occur nowhere (they are this roadmap's own and `Suggested.lean` declares them); the lead that EnhancedDerivedSheaves has no E2.10 (the package adds it); the reported unknown identifier `about` (a word of a docstring).

## Source issues

- **Error** in HS26 at §2.3, printed page 10: the source says the boundary of a Weinstein manifold is connected; it should be restricted to dimension at least 4, since `T*S¹` has two boundary circles; affects nothing.
- **Misprint** in Eli18 at §1, condition (L1): the source says the Lyapunov inequality between `dφ(Z)` and `c‖Z‖²` is strict; it should be non-strict, since both sides vanish at the zeros of `Z`; affects nothing.
- **Misprint** in NS20 at §6, printed page 26: the source says the restriction maps of the presheaf go from the smaller open set to the larger and writes the kernel with `M ∖ U`; it should be from larger to smaller, with kernel the sheaves microsupported in `T*M ∖ U`; affects nothing.
- **Misprint** in Sei00 at Example 2.7: the source says the fibre of the two-fold covering is the orientations of `Λ ⊗ ξ_x`; it should be those of `det Λ ⊗ ξ_x`, since for even `n` the former do not depend on `ξ`; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions and proves no research theorem (README Summary, first paragraph); its three headline statements are elementary. The research theorems it serves are all cited remarks.
- Licence: NS20 and Gui23 are cited in the References as arXiv texts only; KS90 is uncertified and its nine citations were not read.
- Not tested: the bibliographic data of CKNS, GS26 and HS26 (journal volumes dated 2026 in the References) were not checked against the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6dbaa95b73330511b5ebc3973c997ba40b436020", "job": "REV-PKG-WrappedFukayaCategoriesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
