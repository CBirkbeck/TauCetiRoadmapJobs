<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7748802483 -->
Red team round 1 pass a (claude) of 84a1a5b

Verdict: needs_changes

**Source independence:** 12 passages compared with 7 sources (GPS24a, GPS20, NS20, Gui23, CKNS, HS26, Lyu15), none shared beyond formulas and standard names; largest share GPS24a, 80 of 321 locators; contents compared with GPS24a (its sections 1–12 against Layers 1–10): independent, no run of layers maps onto a run of its sections.

**Research link:** The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; it rests on the README's Summary and on those texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The addition E2.10 asserts that sheaves of spaces on a manifold are hypercomplete, which no cited section states and the cited remark does not say

   An implementer of EnhancedDerivedSheaves E2.10 is asked to deliver "stalks detect equivalences of
   `Cat∞`-valued sheaves on a manifold" as a consequence of the section, but the section proves only
   the conditional criterion (*catInftySheaf_stalkwise*, under the hypothesis that every sheaf of
   spaces on X is hypercomplete). The unconditional manifold case needs the theorem that sheaves of
   spaces on a paracompact space of finite covering dimension are hypercomplete. That theorem is not
   in the unit's `*Needs:*` (E0.2–E0.5, E0.8, E3.2, E2.7): E2.7 of EnhancedDerivedSheaves defines the
   hypercomplete subcategory and says nothing about manifolds, and no roadmap on main states it (I
   searched main for hypercompleteness together with manifolds, covering dimension and homotopy
   dimension). The sentence cites Nadler–Shende, Remark 6.1, but that remark only says that the
   stalkwise criterion is imported from simplicial spaces; it does not mention hypercompleteness
   (NS20 lines 1144–1146). The same claim is repeated in the README: in the supplier contract for
   E2.10 ("and when sheaves of spaces are hypercomplete, in particular on a manifold, stalks detect
   equivalences", line 1908) and, implicitly, in the last Check of §10.1 ("which is why the
   sheafification is taken in `Cat∞`", line 1466).

   Smallest repair: in `additions/cat-valued-sheafification.md`, replace the sentence "In particular
   stalks detect equivalences … on a manifold, where sheaves of spaces are hypercomplete (…)" by one
   that keeps the hypothesis, for example "Nadler–Shende, Remark 6.1, use this criterion on a manifold;
   hypercompleteness of the sheaves of spaces there is a hypothesis of *catInftySheaf_stalkwise* and is
   not proved in this section", and make line 1908 of the README say the same ("when sheaves of spaces
   on the space are hypercomplete"). Nothing else changes: §10.1 defines `μsh` by sheafification
   alone and uses the stalk criterion in no target. The alternative is to add the hypercompleteness
   of sheaves of spaces on a paracompact space of finite covering dimension to E2.10 as a statement of
   its own with a route; that needs a source locator that neither README gives at present.

One finding (P2), three small corrections, one format note. The finding concerns one sentence of the
supplier addition E2.10 and the two places of the README that repeat it; no statement of
`Suggested.lean` is affected.

## C01 — The closed-ball completion is cited under a name the library does not have

§1.1 (first Check, line 127, and the `*Needs:*` line 141) and the Tau Ceti contracts (line 1762)
name `TauCeti.isLiouvilleCompletion_closedBall`. In `TauCeti/Geometry/Symplectic/Liouville/Ball.lean`
the theorem is declared inside `namespace SymplecticForm`, so its name is
`TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall` (the file's own docstring writes it so),
and it is stated for a symplectic form on a real vector space with a positive radius. A reader who
searches for the shorter name finds nothing. Write the full name in the three places.

## C02 — The consumers of "Downstream consumers" are described as roadmaps that exist

The section (lines 1630–1645) says that five roadmaps "consume" named layers, and Scope and
ownership says that the cited research theorems "each belong to a consuming research roadmap" and
that "the roadmap that states that theorem owns" subanalytic sets (lines 1715, 1725). None of the
five is on main, at an open head I could read, or a package on the board (I searched for sectors,
wrapped categories, microsupport, the contact Hofer norm and perverse microsheaves). A reader takes
the present tense for a pointer to an existing text. Say that these are planned roadmaps that do
not exist yet, and keep the list of what each would use; the sentence on subanalytic sets already
says what such a roadmap would still need that nobody owns.

## C03 — The route of E2.10 does not derive that the unit of sheafification is an equivalence on stalks

The statement of E2.10 says that on a topological space the unit `F → F^sh` induces equivalences
on all stalks; the proof route covers the sheaf condition, the stalk criterion and the existence of
the left adjoint, but not this. It follows in one line from what the unit already cites: the stalk
at x is left adjoint to the skyscraper functor `Cat∞ → Fun(Op(X)ᵒᵖ, Cat∞)`, whose values are
sheaves, so maps out of the stalk of F and of `F^sh` into any ∞-category agree. Adding that
sentence to the route makes the statement derived from E0.3–E0.4 and E0.8 as the unit claims.

## N01 — Order of the labelled lines in the two additions

Both additions put `*Needs:*` before `**Checks.**`; the units of DGAInfinity Layer 2 and of
EnhancedDerivedSheaves Layer E2 put the Checks first. Would be exchanged at the port.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 1, 2 | DGFloer §6.0, §6.2 | yes | yes | `ι_{X_H} ω = dH`, `ω = dλ` (DGFloer README lines 192, 1548) |
| Conventions 1 | ContactGeometry §6.4 | yes | yes | sign adapter `λ_D = −λ` stated there |
| Conventions 2, 5 | FukayaTheory Conventions | yes | yes | `ι_{X_H}ω = −dH`, inputs `(a_k,…,a_1)`, `m₂(g,f) = g∘f` |
| Conventions 3 | CotangentLagrangian §1.2; DGFloer §6.3 | yes | yes | primitive `−p dq` (DGFloer line 202) |
| Conventions 6, §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes | yes | *enhancedDerived*, *enhancedPullback*, *enhancedPushforward* |
| Conventions 6, §9.1 | TopologicalSheafCohomology §0.1 | yes | yes | constant-ring adapter |
| §1.1 | DGFloer §6.2 | yes | yes | |
| §1.2 | ContactGeometry §§4.1, 4.3 | yes | yes | |
| §1.3 | DGFloer §6.0; ContactGeometry §2.2 | yes | yes | |
| §1.4 | ContactGeometry Layer 2, §5.3 | yes | yes | |
| §1.5 | CotangentLagrangian §2.3 | yes | yes | |
| §2.1 | MorseTheory §1.2, §3.2; CerfTheory §3.1 | yes | yes | |
| §2.1 | HeegaardFloer §1.0a | yes | yes | local stable manifolds at hyperbolic zeros; the global immersed `ℝ^k` is this roadmap's route |
| §2.2 | GeometricTopology §1.3; CerfTheory §3.2; ContactGeometry §5.3 | yes | yes | |
| §2.3 | ContactGeometry Layer 2, §5.4 | yes | yes | |
| §3.1 | DGFloer §6.0 | yes | yes | |
| §3.5 | DGFloer §6.2; GeometricTopology §1.3 | yes | yes | |
| §4.1 | ContactGeometry §§5.3, 5.6 | yes | yes | |
| §5.1 | CotangentLagrangian §2.3; CharacteristicClasses §3.2 | yes | yes | |
| §5.2 | FukayaTheory FK1.1, Conventions; CharacteristicClasses §3.2; AlgebraicTopology §8.8c | yes | yes | |
| §5.3 | ContactGeometry §5.1 | yes | yes | |
| §5.4 | CalibratedGeometry §5.2 | yes | yes | unoriented quotient `U(n)/O(n)` (line 736) |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | stable `BO`, `BU` as rank colimits (lines 872–877) |
| §5.4 | GeneralizedCohomology §§2.4, 2.8, 4.0, 4.5, 5.4 | yes | yes | first-column fibration and simple connectivity in §4.0; stable `BSp` enters §4.5 through "the designated inclusions"; `ko`, `ku` from bipermutative categories in §5.4 |
| §5.4 | AlgebraicTopology §8.8c; CharacteristicClasses §3.2 | yes | yes | |
| §6.1 | CotangentLagrangian §2.2; HeegaardFloer §5.1 | yes | yes | |
| §6.2 | HeegaardFloer §§4.1, 5.1–5.2; HamiltonianFloerOperations §2.2; FukayaTheory FK2.1, FK2.1a | yes | yes | |
| §6.3 | HeegaardFloer §5.2; FukayaTheory Layer 9, Conventions | yes | yes | |
| §6.5 | DGAInfinity §§2.3, 5.2, 7.3; FukayaTheory Layer 9 | yes | yes | |
| §6.6 | ContactGeometry §§3.2, 5.3 | yes | yes | |
| §6.7, §6.8 | DGAInfinity §§2.3, 7.3 | yes | yes | |
| §7.1 | DGAInfinity §§2.3–2.4 | yes | yes | |
| §7.1 | DGAInfinity §2.5 | addition of this package | yes | id 2.5 is free after §2.4; the supplier's only "2.5" is a section of a source (line 1319) |
| §8.1 | DGFloer §6.2; ContactGeometry §5.3; CotangentLagrangian §2.2 | yes | yes | |
| §8.2 | DGAInfinity §2.3; FukayaTheory Layer 9 | yes | yes | |
| §9.1 | Hyperfunctions §0.1 | yes | yes | |
| §9.5 | CotangentLagrangian §1.2 | yes | yes | |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2 | yes | yes | |
| §10.1 | EnhancedDerivedSheaves E2.10 | addition of this package | yes, except R01 | id E2.10 is free after E2.9 |
| §10.1, §10.2 | GeneralizedCohomology §§2.8, 2.11 | yes | yes | stable quotient `C/D` with its universal property at lines 1691–1694, 1901 |
| §10.2, §10.3 | ContactGeometry Layers 4–5, §1.2 | yes | yes | |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | |
| Downstream consumers | DGAInfinity §5.5; EnhancedDerivedSheaves E0.8 | yes | yes | |
| addition 2.5 | DGAInfinity Conventions 5, 8, §§0.2, 2.3 | yes | yes | |
| addition E2.10 | EnhancedDerivedSheaves E0.2–E0.5, E0.8, E3.2, E2.7 | yes | yes, except R01 | *accessibleLocalization* is in E3.2 |

Dependency check output: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)` (no UPWARD, no CYCLE).
ContactGeometry and CotangentLagrangian are on main under `TauCetiRoadmap/SymplecticGeometry/`.

## The adversarial pass

`Suggested.lean` declarations.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `liouvilleSkeleton` (def, real body) | `ℂ` radial; `T*S¹` of §2.1; `M = ∅` | `{0}`; zero section; `∅` | determines the skeleton; the wrong model "backward trajectory bounded" would give all of `ℂ` | none |
| `IsWeinstein` (structure) | `ℂⁿ`, `φ = |z|²`; `φ = |z|⁴` with the discontinuous metric of the fourth Check | `δ = 4/17`: `(4/17)(17/4)|z|² = |z|²`; `|z|⁴` fails `isMorse` although `δ = ½` satisfies the inequality | nondegeneracy and smoothness and completeness of `Z` come from `TauCeti.IsLiouvilleCompletion` (opened: it extends `IsLiouvilleDomain`, which has `isNondegenerate`) | none; `finite_critical` follows from the other fields (zeros lie in the compact skeleton and are isolated), harmless |
| `IsWeinstein.skeleton_eq` | `ℂⁿ`; `T*S¹`; `dim = 0` (a point); `M = ∅`; arbitrary (discontinuous) metric | `{0} = W^s(0)`; zero section `= W^s(0,0) ∪ W^s(π,0) = {(0,0)} ∪ (rest)`; `{pt} = {pt}`; `∅ = ∅`; the ω-limit argument uses only `dφ(Z) > 0` off the zeros and finiteness | true | none |
| `IsWeinstein.exists_isotropic_immersion` | `ℂⁿ` at `0`; `T*S¹` at `(0,0)` and `(π,0)`; `n = 0` | `k = 0 ≤ n`, image a point; `k = 0`, `k = 1 = n`, stable set the open arc, isotropic; `k = 0` | true; index = stable dimension checked by the linear model `HA + AᵀH > 0` | none |
| `IsWeinstein.isClosed_subcritical` | `T*S¹` (cocore the fibre `θ = π`, properly embedded); `n = 0`; an index-`n` zero with a flow line to another zero | `{(0,0)}` closed; empty union closed; hypothesis fails because the closed image would contain the second zero, whose backward orbit is constant | true | none |
| `inertiaForm`, `inertiaIndex` | `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x ∓ ∂_ξ))` with `σ(∂_ξ, ∂_x) = 1`; two equal entries; cyclic and transposed orders | `q = ab + bc − ca`, eigenvalues `½, ½, −1`, `τ = +1`; `q = ab − bc − ca`, eigenvalues `1, −½, −½`, `τ = −1`; `q = σ(x₁ − x₃, x₂)`, `τ = 0`; cyclic `q`, transposed `−q` | the Lean bilinear form `σ(x₁,y₂) + σ(x₂,y₃) + σ(x₃,y₁)` has diagonal `q`; the wrong cyclic order gives `−1` for `+1` | none |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀+e₁))`; `(ℝe₀, ℝ(e₀+e₁), ℝe₁)`; `L₂ = L₁` (`n = 1`) | `τ = −1`, Leray value at `c e₁` is `½σ(c e₁, c e₀) = −c²/2`; `τ = +1`, Leray `c²/2`; `τ = 0`, reduced space `0` | true; the pinned `lerayForm` takes `½B(y, z)` with `z ∈ L₀`, `y + z ∈ L₂`, which is the README's `T`; the arguments `h₁`, `h₂.ge`, `h₃` match its signature (Lagrangian, isotropic, Lagrangian) | none |
| `inertiaIndex_modEq` | pairwise transverse lines; `L₁ = L₂ = L₃`; `L₁ = L₃ ≠ L₂`; `n = 0` | `±1 ≡ 1 + 0`; `0 ≡ n + 3n`; `0 ≡ 1 + 0 + 0 + 1`; `0 ≡ 0`; radical map `(a,b,c) ↦ (b+c, a+c, a+b)` recomputed with its inverse | true | none |

README targets and Checks (values recomputed; "ok" rows carry the value).

| statement | instances tried | values | result |
|---|---|---|---|
| Conventions 1–3, 7 | `ℂ`, `T*ℝ` | `ι_Z(dx∧dy) = ½(x dy − y dx)`; `X_y = ∂_x`; `ω(∂_p, ∂_q) = 1`; Reeb field `±∂_x` at `p = ±1` | ok |
| §1.1 product skeleton; symplectization | `X × Y`; `ℝ × Y` | `𝔠_X × 𝔠_Y`; skeleton empty, minimum of `s` on `X₀` has `∂_s` inward | ok |
| §1.3 `[Z, X_I] = (α − 1)X_I` | `I = y` on `ℂ`; `I = |z|²` | `[Z, ∂_x] = −½∂_x`; `Z I = I` | ok |
| §1.5 stratified ⇒ mostly Lagrangian/Legendrian | `n = 1`; two axes in `ℂ`; accumulating Legendrian | lower part empty; origin a point; fails (stratum closure meets an equal-dimensional stratum) | ok, agrees with GPS24a Example 1.9 |
| §2.1 Checks | `T*S¹` field; `|z|⁴` | divergence `ε cos θ + 1 − ε cos θ = 1`; `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`; indices `0`, `1`; `2|z|⁴` vs `δ|z|²/4`; `|Z|² = |dφ|² = 2|z|⁴` | ok |
| §2.2 | `Z = 2x∂_x − y∂_y`; `Z_k` | `λ = 2x dy + y dx`, `dλ = dx∧dy`, `dφ(Z) = 4x² + 2y²`; `−½ + 3/2 = 1` | ok |
| §3.1 Checks | half-plane; `T*[0,1]`; `λ + dg` | `C = ∂_y`, `Z y = ½y`; `ω(∂_q, −∂_p) = 1`, `Z(−p) = −p`; field `Z + ∂_x` near `0` | ok, agrees with GPS20 Definition 2.4 after the sign change |
| §3.3 remark on Lemmas 12.1, 12.4 | proofs opened | only `dI_i(C_i) ≠ 0`, `dI_i(C_j) = 0` and orthogonality are used | ok |
| §3.4 first Check | `I = y + g` | `Z(I∘pr₁) − ½ I∘pr₁ = (Z_X g − ½g)(x₀)` | ok |
| §4.3 formula for the product stop | `𝔤 = ∅`, `Y = ℂ`; `(ℂ, {±∞})` | `𝔣 × {0}`; `∂∞(𝔠_(X,𝔣) × ℝ)` | ok, agrees with GPS24a (1.5), (1.9) |
| §5.1–5.3 | `S²`; Klein bottle; contact elements | `2c₁ = 4`; `w₁(TL) + w₁(ξ|_L) = 2w₁ = 0`; `g(θ + π) = −g(θ)` | ok |
| §5.4 | connectivity of `U(m)/O(m) → U/O`; rank one; torus `(S¹)^(m+1)`; `Sp` | `m`-connected by the five lemma (iso for `i < m`, onto for `i = m`); `π₂BU → π₁(U/O)` is `×2` with cokernel `ℤ/2`; `w_(m+1) = a₁⋯a_(m+1) ≠ 0`; `π₂Sp(r) = 0` | ok |
| §6.3–6.5 directions | `a ∈ HF(L₀, K)`, concatenation | `a ∘ c ∈ HF(L₁, K)`; `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)` | ok |
| §7.1 fifth Check | `T*S¹ × T*S¹` | tangent `∂_(q₁), ∂_(p₂)`; `Z = −∂_(p₁) + s∂_(p₂)`; limit point in `𝔠_X × ∂∞K` | ok |
| §8.2 | `z³ − 3z` | critical values `∓2`; cycles `{0, √3}`, `{−√3, 0}` | ok |
| §9.1–9.2 Checks | `ℝ`, `k_ℝ`, `k_([0,∞))`, `k_((0,∞))` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]`; conormals `ξ ≥ 0` closed, `ξ ≤ 0` open | ok, agrees with Gui23 Example 1.2.3 (iii) |
| §9.5 normalisation | `k_ℝ` with `∓x²/2`; `k_([0,∞))`; `k_N` of codimension `c` | shifts `½(1+1−0) = 1` on `k[−1]` and `½(−1+1) = 0` on `k`; `½(0+1−1) = 0`; `τ = c − n`, `d_p = c`, shift `0`; Gui23 (1.4.4) gives `s = c/2`, so `μ_p = k[s − ½d_p] = k` | ok, consistent with Gui23 Proposition 1.4.1 (`k[−1] ≃ k[½(−1 − 1)]`) and Example 1.4.5 |
| §10.1 `Pr^L` stalk Check | `U ↦ Sh(U)`, `U ↦ Sh(U^δ)` | compatible families under `j_*` are skyscrapers; both stalks `Sh(pt)` | ok |
| §10.2 `Pic` of `D(ℤ)` | k-invariants | `H²(K(ℤ,0)) = 0`, `H³(K(ℤ,1); ℤ/2) = 0`, `H⁴(K(ℤ,2); ℤ/2) = ℤ/2 ∋ ι²` | ok |
| §10.3–10.4 shift | `k_N[dim_ℂ N]`, `k₀`, a line in `ℂ²` | `ω_p⁻¹ = k[dim N + c] = k[n]`, so `[−n]` gives `k`; `k[1][−1]`; `k[1+1][−2]` | ok, consistent with CKNS Definitions 6.8, 6.12 |
| addition 2.5, `k = l = 1` equation | DG functor out of `A ⊗ B` | `(id⊗g)(f⊗id) = (−1)^{|f||g|}(f⊗id)(id⊗g)`, difference `0`, `F^(1,1) = 0` | ok |
| addition E2.10 Checks | one-point space; `{0,1} → Δ[1]` | value on `∅` terminal; cores two points each, `Fun(Δ¹, −)` has 2 against 3 objects | ok |

Elaborated types: I compared the ten elaborated signatures supplied with the README statements.
`IsWeinstein` does not keep `[FiniteDimensional ℝ E]`, which its fields do not use; the three
theorems carry it, with `T2Space`, `I.Boundaryless` and, for the second and third, the continuity of
the metric, as the README states. Nothing lost that a statement needs. I ran no Lean.

Headline theorems: the three facts of the Summary. The first two are stated (five theorems, four
definitions); the third (microstalks) is named in the module docstring as not statable, with the
missing carrier. No declaration follows by one tactic or restates a definition.

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (4 definitions, 5 theorems); no `lemma`, no
  `set_option`, no sorry'd data, imports by module.
- README read whole; bold targets and "Prove" items read: all of Layers 1–10 (40 sections) and the
  two additions.
- Checks read: 137 bullets; every one with a computable value was recomputed (about 60, the tables
  above give the values); the others restate cited facts with their locators. None false, none
  vacuous.
- Supplier citations checked: 24 roadmaps, every section named in a `*Needs:*` line or a contract
  (table above); the two new ids (DGAInfinity 2.5, EnhancedDerivedSheaves E2.10) are free and
  placed after the last unit of their layers.
- Pinned declarations: every Tau Ceti and Mathlib name of the two contract lists was looked up at
  the pins, with its namespace and file; all are there under the name and file given except the one
  of C01. Opened and read: `IsLiouvilleCompletion`, `IsLiouvilleDomain`, `flowOf`,
  `IsLinearAtInfinity`, `IsExactLiouvilleEmbedding`, `hamiltonianVectorField`,
  `CotangentBundle.symplecticForm`, `lerayForm` with `lerayForm_mk_eq_lerayGraphForm`,
  `IsLagrangian`, `sigPos`, `sigNeg`, `sigPos_add_sigNeg_add_radical`, `RiemannianBundle`,
  `IsContinuousRiemannianBundle`. The pinned libraries have no inertia index, no skeleton and no
  Weinstein predicate; no other roadmap states sectors, stops, microsupport, Maslov coverings or
  `U/O`.
- Source locators: 31 read against the README's claim, and about 40 more located in the texts
  (the numbered item exists where cited) without a full comparison, in GPS20, GPS24a, Gui23, NS20,
  CKNS, HS26, Eli18, Sei00 and Lyu15. Read in full: GPS24a
  Definition 1.7, Example 1.9, footnote 1, (1.8)–(1.9), Lemma 7.2, Lemmas 12.1 and 12.4,
  Definition 12.2; GPS20 Remark 2.8, Lemma 3.42, Proposition 3.43; Gui23 (1.4.1)–(1.4.4),
  Proposition 1.4.1, Example 1.4.5, Example 1.2.3; NS20 §6, Remark 6.1, footnote 11, (23)–(24),
  Proposition 10.7 to Theorem 10.10; CKNS Corollary 1.3, Definitions 1.4, 3.5, 3.8, Lemma 3.7,
  Corollary 5.11, Definitions 6.8, 6.12, footnote 6; HS26 §2.3; Eli18 (L1); Sei00 Lemmas 2.2–2.3,
  Example 2.7; Lyu15 §0.25, (0.10), §2.6.

## Not verifiable

- KS90 (uncertified): Definition 5.1.2, Theorem 6.1.2, Proposition 7.5.3, §A.3 and Theorem A.3.2
  were checked only through Gui23's restatements.
- GPS24b, GiP17, Sei01, Syl19, AS10 and GS26 locators: not opened in this pass (the statements they support
  are cited facts, not targets).
- Whether an open pull request outside the 35 heads listed for this pass states hypercompleteness
  of sheaves of spaces on finite-dimensional spaces (R01): ownership against those was not checked.

## Questions for the author

- E2.10's route obtains sheafification from *accessibleLocalization* "once `Fun(Cᵒᵖ, Cat∞)` is
  presentable". Which section gives the presentability of `Cat∞`? E0.8 proves it for presheaves of
  spaces; I did not find it for `Cat∞` and did not search every layer.

## Source issues

- **Error** in HS26 at §2.3 (the paragraph defining Weinstein manifolds): the source says the ideal boundary of a Weinstein manifold is connected; it should be restricted to dimension at least four, the cylinder `T*S¹` having two boundary circles; affects nothing.
- **Misprint** in Eli18 at §1, condition (L1): the source says the Lyapunov inequality is strict; it should be non-strict, since both sides vanish at the zeros of the Liouville field; affects nothing.
- **Error** in Sei00 at Example 2.7: the source says the twofold covering consists of orientations of the tensor product of the Lagrangian subspace with the line; it should be of its determinant tensored with the line, as for even rank the tensor product ignores the line; affects a stated result.
- **Misprint** in NS20 at §6, opening paragraph (p. 26): the source says that for nested opens the restriction goes from the smaller open set to the larger; it should go from the larger to the smaller, as the stated inclusion of kernels gives; affects nothing.
- **Misprint** in NS20 at Remark 6.1 (p. 27): the source says the comparison induced by pullback along the discrete space goes from sheaves on the discrete space to sheaves on the manifold; it should go the other way; affects nothing.
- **Misprint** in CKNS at §5.2, the paragraph before (18) and the proof of Corollary 5.11 (pp. 24–25): the source says the submanifold has complex codimension n − ℓ, with a model of complex dimension ℓ; it should have codimension ℓ, as Corollary 5.11 states and Proposition 6.9 requires; affects the proof.

Source independence: 12 passages compared with 7 sources (GPS24a, GPS20, NS20, Gui23, CKNS, HS26, Lyu15), none shared beyond formulas and standard names; largest share GPS24a, 80 of 321 locators; contents compared with GPS24a (its sections 1–12 against Layers 1–10): independent, no run of layers maps onto a run of its sections.

Research link: The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; it rests on the README's Summary and on those texts.

## For the human reviewers

- **Scope.** The roadmap proves no research theorem by design (README lines 8–10); its consumers named in "Downstream consumers" do not exist yet on main, at an open head or on the board (C02).
- **Licence.** Gui23 and NS20 are cited as arXiv preprints only (References, lines 1944–1947); their publication status was not checked; GPS24b's text was not opened in this pass.
- **Not tested.** KS90 is uncertified: its five locators were compared only with Gui23's restatements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84a1a5bbf448a6f44d64929e0c14581b8cad9190", "job": "RT-WrappedFukayaCategoriesDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
