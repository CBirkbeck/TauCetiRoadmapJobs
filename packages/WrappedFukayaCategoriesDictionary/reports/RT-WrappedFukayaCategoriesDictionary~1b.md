<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7749360807 -->
Red team round 1 pass b (claude) of 84a1a5b

Verdict: needs_changes

**Source independence:** 17 passages compared with 10 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, Sei00, Sei01, GiP17, HS26), 2 follow their source clause by clause (R03), none shared verbatim beyond 8 words; largest share GPS24a, 80 of 321 locators; contents compared with GPS24a (§§1–12): independent, the layers do not map onto a run of its sections (its §§2, 5, 7–8 and 12 feed Layers 6, 2 and 6, 7, and 3 respectively, in another order and with GPS20, HS26 and Sei00 beside them).

**Research link:** The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and the equivalence `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende on perverse microsheaves; it rests on the README's Downstream consumers and on those sources as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The target of §3.3 "for one hypersurface, the condition is that of §3.1 up to the sign of `I₁`" is false when the hypersurface is disconnected

   An implementer asked to prove this would be stuck on the roadmap's own example. Take `X = T*[0, 1]`
   with `ω = dp ∧ dq` and the single hypersurface `H₁ = ∂X`, which has two components, and `I₁ = p` on
   all of `X`. Then `Z I₁ = I₁` and `dI₁(C) ≠ 0` on both components, so the sectorial condition of §3.3
   holds. At `q = 0` the README's second Check of §3.1 (lines 463–467) computes `C = −∂_p` and finds
   that `−p`, not `p`, is the defining function. At `q = 1` the same computation with inward normal
   `−∂_q` gives `(dp ∧ dq)(−∂_q, c ∂_p) = c`, so `C = +∂_p` and the defining function is `+p`. Hence
   neither `I₁ = p` nor `−I₁ = −p` satisfies `dI(C) > 0` on all of `∂X`: the condition of §3.1 holds
   for `I₁` only after changing its sign on one component. The existence statement (the boundary is
   sectorial exactly when `X` is a sector, GPS24a Example 12.5, GPS24a line 4617) is unaffected.

   Smallest repair, in the "Prove" line of §3.3 (line 521): "For one hypersurface `H₁ = ∂X`, the
   condition is that of §3.1 up to a locally constant sign: `dI₁(C)` has a constant sign on each
   connected component of `∂X`, and `εI₁` is an `α`-defining function for the function `ε = ±1` that
   records it." On `T*[0, 1]` with `I₁ = p` this gives `ε = −1` near `q = 0` and `ε = +1` near `q = 1`,
   which is the pair of defining functions computed above. The same example would serve as a Check.

2. **F02** (P2) The unit E2.10 added to EnhancedDerivedSheaves rests on three facts that none of the sections it cites states

   The unit `additions/cat-valued-sheafification.md` is written as if its inputs were supplied, and an
   implementer of EnhancedDerivedSheaves would find them nowhere.

   1. *Presentability.* Its proof route obtains sheafification from *accessibleLocalization* (§E3.2)
      "once `Fun(Cᵒᵖ, Cat∞)` is presentable", and uses that `Δⁿ` is a compact object of `Cat∞`, citing
      E0.8. On main, E0.8 defines compact objects and presentability and proves presentability of
      space-valued presheaves (*presheaf_isPresentable*); it says nothing about `Cat∞`. E0.5 supplies
      `Cat∞` with its mapping spaces only. The nearest statement on main is GeneralizedCohomology
      §2.11, which constructs colimits of `Cat∞` and proves that `Δ[0]` and `Δ[1]` generate it under
      small colimits; it does not state compactness or presentability, and E2.10 does not cite it.
   2. *Hypercompleteness on manifolds.* The statement says that sheaves of spaces on a manifold are
      hypercomplete and gives NS20 Remark 6.1 for it. That remark (NS20 lines 1127–1160) says only that
      `Cat` embeds in simplicial spaces, so that a morphism of sheaves is an isomorphism if it is one on
      stalks; hypercompleteness is not mentioned. §E2.7 on main defines the hypercomplete subcategory
      and proves nothing about manifolds, nor that a stalkwise equivalence on a space is ∞-connective.
   3. *The unit on stalks.* The statement asserts that `F → F^sh` induces equivalences on all stalks;
      the proof route gives no argument for it (an accessible localization does not give it by itself).

   The README's contract for E2.10 (lines 1904–1910) and §10.1 repeat the second point.

   Smallest repair, inside the unit, without touching any old line of the supplier. (a) Replace the
   last sentence of the route by a construction that needs only sheaves of spaces: send `F` to the
   simplicial presheaf of spaces `n ↦ core Fun(Δⁿ, F)`, sheafify it levelwise with §E2.7, and use that
   sheafification of spaces is left exact, so that the Segal and completeness conditions (finite
   limits) are preserved; the result is the sheafification, and since the stalk of a presheaf of spaces
   and of its sheafification agree, the unit is a stalkwise equivalence. State the two facts about
   `Cat∞` this uses (the functors `core Fun(Δⁿ, −)` jointly detect equivalences and commute with limits
   and filtered colimits) as part of what E2.10 provides, citing GeneralizedCohomology §2.11 for the
   colimits of `Cat∞`. (b) Either state the hypercompleteness of sheaves of spaces on a paracompact
   space of finite covering dimension, and that a stalkwise equivalence of sheaves of spaces on a
   topological space is ∞-connective, as provided statements of E2.10 with their route, or keep only
   the conditional statement ("when every sheaf of spaces on X is hypercomplete") and let §10.1 of
   this roadmap state the manifold case with its own proof. (c) Move the NS20 citation to the sentence
   it supports, that the sheafification is taken in `Cat∞` because stalks detect equivalences there.

3. **F03** (P2) Two passages follow their source clause by clause

   A roadmap is published under the project's licence, and these two sentences keep the source's
   sequence of clauses with the words exchanged.

   - The definition of an open Liouville sector in §3.1 (lines 439–444) against GPS20 Remark 2.8
     (GPS20 lines 475–482): the pair, the parenthesis that both have no boundary, the germ at infinity
     of an embedding of the symplectization, the compatibility with the Liouville forms, exhaustion,
     and then the explanation of exhaustion, in the source's order; the longest shared run is eight
     words ("the cone over a compact subset of ∂∞X").
   - The handle description of the linking disk in §6.6 (lines 988–992) against GPS24a §5.3 (GPS24a
     lines 2572–2577): attach the cancelling pair, "at either handle", the Lagrangian through the
     zero, transverse to `Λ`, index zero, properly embedded `ℝⁿ` in the symplectization, and "it is
     `D_p`"; the longest shared run is six words.

   Repairs, in the roadmap's own words. For §3.1: "An **open Liouville sector** consists of a
   boundaryless exact symplectic manifold `X`, a boundaryless contact manifold `∂∞X`, and an
   identification, defined near infinity and compatible with the Liouville forms, of the positive end
   of the symplectization of `∂∞X` with an open subset of `X`. It is required that the Liouville
   sectors `X₀ ⊆ X` with `∂∞X₀ ⊆ ∂∞X` absorb every subset of `X` that is conical over a compact part
   of `∂∞X` outside a compact set (GPS20 Remark 2.8)." For §6.6: "Equivalently, `D_p` is a cotangent
   fibre in a handle model: for any `0 ≤ ℓ < n`, a cancelling pair of coupled handles of indices
   `(ℓ, ℓ)` and `(ℓ + 1, ℓ + 1)` (§2.2) can be introduced on `(Y, Λ)` near `p`, and through the zero
   of either one there is a `Z`-invariant Lagrangian plane, transverse to `Λ`, on which the handle's
   function has a minimum; its flow-out is a proper copy of `ℝⁿ` in the symplectization, and this is
   `D_p` (GPS24a §5.3, after Figure 9)."

Three findings (R01–R03, all P2), two small corrections, two format notes. The statements of
`Suggested.lean` were all found true as typed; the findings are in one README target, in the unit
added to EnhancedDerivedSheaves, and in the wording of two passages.

## C01 — The module docstring of `Suggested.lean` gives a reason for "not statable" that is not accurate

The first item under "Not statable at the pins" says that Mathlib has no bundled type of manifolds
over which to quantify. Lean can quantify over a type together with its `ChartedSpace` and
`IsManifold` instances, so a reader who checks the reason will doubt the conclusion. The conclusion
itself is sound for another reason: the predicate of README §1.5 would be an existential over two
auxiliary manifold structures and an embedding into an open complement, a long ad hoc encoding that
the file rightly avoids. Say that instead.

## C02 — "The first statement below holds for every metric" in §2.1 points at the wrong item

In the paragraph before the "Prove" list of §2.1 (line 290), "the first statement" is meant to be
`IsWeinstein.skeleton_eq`, which is the third bullet of the list; the first and second bullets (the
zeros of `Z` are the critical points, `φ` increases along trajectories) also hold for every metric.
Write "the first three statements below hold for every metric; the last two use …".

## N01 — Locator of the extension of `K(ℤ, 1)` by `K(ℤ/2, 2)` in §5.4

In the second "Prove" bullet of §5.4 (lines 790–791) the identification of `τ_(≤1)(U/O)` by `det²` is
before CKNS Definition 3.5, but the fibre sequence of truncations is displayed after it (CKNS line
330) and its connecting map is CKNS Lemma A.1. Cite "CKNS §3, before and after Definition 3.5, and
Lemma A.1".

## N02 — Two forward references are not in the `*Needs:*` lines

§1.3 defines linearity on a Liouville sector "(§3.1)" and §3.3 refers to "§6.8 below"; neither
appears in the section's `*Needs:*` line. Neither creates a cycle of targets (each is used by a
remark only); list them as used by the remark only.

## Questions for the author

- GeneralizedCohomology §5.4 uses a complexification `c` on `KO → KU` (in `c(a) = 2u²` and in
  `kspComplexForget`). README §5.4 builds `c : ko → ku` from the inclusions `O(r) ⊂ U(r)` and says
  in Scope and ownership that it is built here. I could not find where GeneralizedCohomology
  constructs its `c`; if it does, §5.4 should cite it instead of building a second one.
- README §7.1 says the cylindrizing isotopy is supported in an arbitrarily small neighbourhood of
  `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)` and gives GPS24a §7.2 and §8.3; I checked (7.7)–(7.8) and Lemma 7.2
  but did not find this support statement in §7.2. Is it in §8.3?

## Record of the pass

### Declarations of `Suggested.lean`

| declaration | context that matters | README statement | result |
|---|---|---|---|
| `liouvilleSkeleton` | no finiteness, no completeness of `Z` | §1.1, points whose forward trajectory stays in a compact set | real body; agrees |
| `IsWeinstein` | `[RiemannianBundle]` in the signature; the fibre norm is the metric's (`Bundle.RiemannianBundle` gives the `NormedAddCommGroup` instance on the fibres), so `‖Z x‖` and the operator norm of `mvfderiv` are those of the metric; `FiniteDimensional` is not in the type and is not needed | §2.1, seven conjuncts | agrees field by field |
| `IsWeinstein.skeleton_eq` | `T2Space`, `Boundaryless`, no continuity of the metric | §2.1 third bullet | true; see table below |
| `IsWeinstein.exists_isotropic_immersion` | adds `IsContinuousRiemannianBundle`, `finrank E = 2n` | §2.1 fourth bullet | true |
| `IsWeinstein.isClosed_subcritical` | same; hypothesis on unstable sets of index-`n` zeros | §2.1 fifth bullet | true |
| `inertiaForm` | real body | §9.4 | agrees: the three `compl₁₂` terms are `σ(x₁, y₂) + σ(x₂, y₃) + σ(x₃, y₁)` |
| `inertiaIndex` | real body | §9.4 | agrees |
| `inertiaIndex_eq_signature_lerayForm` | `FiniteDimensional`, Lagrangians as `σ.orthogonal L = L`, `IsCompl L₁ L₃` | §9.4 fourth bullet | true |
| `inertiaIndex_modEq` | `FiniteDimensional`, `finrank V = 2n` | §9.4 fifth bullet | true |

The elaborated types were compared with the README statements one by one; the only binder absent
from an elaborated type is `[FiniteDimensional ℝ E]` on `IsWeinstein`, which its fields do not use.
No `set_option`, no `lemma`, no sorry'd data, 215 lines, imports by module.

### Adversarial instances

| statement | instances tried | values on each side | result |
|---|---|---|---|
| `skeleton_eq` | discontinuous metric; `E = 0`; `M = ∅` | the ω-limit set of a bounded trajectory is compact, connected, invariant, with `φ` constant, so `dφ(Z) = 0 ≥ δ‖Z‖²` there for the pointwise norm, whatever the metric; a connected subset of a finite set is a point. `E = 0`: `M` finite, both sides `M`. `M = ∅`: both sides `∅` | true, continuity not needed |
| `exists_isotropic_immersion` | `Z = 2x∂_x − y∂_y`, `φ = x² − y²`; `T*S¹` example | linearization `A`, Hessian `H`: the inequality makes `HA + AᵀH` positive definite, so `A` is hyperbolic with as many stable directions as `H` has negative ones. Example: stable set the `y`-axis, dimension `1` = index `1 ≤ n = 1`; `(0,0)` on `T*S¹`: index `0`, stable set a point | true |
| `isClosed_subcritical` | `T*S¹` with `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p`; `n = 0` | cocore of `(π, 0)` is the fibre `θ = π`, proper; subcritical part `{(0, 0)}`, closed. A limit of points of `W^s(p)` lies in `W^s(q)` with a broken trajectory from `q` to `p`; a flow line from an index-`n` zero `q` to another zero contradicts properness of the embedding of `W^u(q)` | true |
| `inertiaIndex`, sign | `σ = dξ ∧ dx`, `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x ∓ ∂_ξ))` | `q = ab + bc − ca`: matrix determinant `−¼`, eigenvalues `½, ½, −1`, `τ = +1`; `q = ab − bc − ca`: determinant `+¼`, eigenvalues `1, −½, −½`, `τ = −1` | as the README Check says |
| `inertiaIndex_modEq` | radical; `n = 0`; two equal entries | radical `= {x₂ − x₃ ∈ λ₁, x₃ − x₁ ∈ λ₂, x₁ − x₂ ∈ λ₃}`; `(a, b, c) ↦ (b + c, a + c, a + b)` lands in it and `½(x₂ + x₃ − x₁, …)` inverts it; rank `3n − Σ dim`, so `τ ≡ n + Σ dim`. `λ₁ = λ₃`: `q = σ(x₁ − x₃, x₂)`, signature `0`, and `n + n + 2 dim(λ ∩ λ₂) ≡ 0` | true |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))`; `λ₂` meeting `λ₁` or `λ₃` | `x₂ = a + c`: `q = σ(x₃ − c, x₁ − a) + σ(a, c)`; `Ty = −a`, `σ(y, Ty) = σ(a, c)`. Example: `τ = −1`, Leray form `c e₁ ↦ −c²/2`, the value Tau Ceti's `lerayGraphForm_smul_of_apply_eq_one` records. With `λ₁ ∩ λ₃ = 0` the Leray radical lies in `λ₂ ⊆ R^σ`, so the Leray form is the graph form on `λ₂/R`, nondegenerate | true, sign agrees with the pin |
| §1.3 `[Z, X_I] = (α − 1)X_I` | `I = y` on `ℂ` | `X_y = ∂_x`, `[½(x∂_x + y∂_y), ∂_x] = −½∂_x = (½ − 1)∂_x` | true |
| §2.1 Checks | `ℂⁿ`; `T*S¹`; `|z|⁴`; discontinuous metric | `δ·(17/4)|z|² ≤ |z|²` iff `δ ≤ 4/17`; divergence `ε cos θ + 1 − ε cos θ = 1`, `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`; `2|z|⁴` against `δ|z|²/4`; `|Z|² = |dφ|² = 2|z|⁴` | all as stated |
| §2.2 standard handle | `(k, n) = (1, 1)` | `−½ + 3/2 = 1`; `Z = 2x∂_x − y∂_y`: `λ = 2x dy + y dx`, `dλ = dx ∧ dy`, `dφ(Z) = 4x² + 2y²` | as stated |
| §3.1 Checks | half-plane; `T*[0, 1]` at `q = 0` and `q = 1`; GPS convention | `ω(∂_x, ∂_y) = 1`, `X_y = ∂_x` here and `−∂_x` in GPS20 (2.1); `(dp ∧ dq)(∂_q, −∂_p) = 1` | as stated; `q = 1` gives R01 |
| §3.3 one hypersurface | `T*[0, 1]`, `I₁ = p` | `dI₁(C) = −1` at `q = 0`, `+1` at `q = 1` | false as stated (R01) |
| §4.1, §4.2, §4.3 | `𝔣 = ∅`; `(ℂ, pt)`; `(ℂ, {±∞})` | inclusion iff `𝔣′ ⊆ 𝔣`; ray; `𝔠 = ℝ`, product stop `∂∞(𝔠_(X,𝔣) × ℝ)` = GPS24a (1.9) | as stated |
| §5.1–5.3 | `N = 1, 2, 4, ∞` on `S²`; Klein bottle; contact elements of the plane | `2c₁ = 4`; `w₁(TL) + w₁(ξ|_L) = 2w₁ = 0`; `g(θ + π) = −g(θ)` | as stated |
| §5.4 homotopy groups | cofibre of `ko → ku`, of `ku → ko`; rank one | `π₁ = 0`, `0 → ℤ → π₂ → ℤ/2 → 0` with `π₂ = ℤ` (connecting map `×2`), `π₃ = ℤ/2`; realification: `π₀` cofibre `ℤ/2`; `U(m)/O(m) → U/O` is `m`-connected by the five lemma; torus: `w_(m+1) = a₁ ⋯ a_(m+1) ≠ 0` | as stated |
| §6.3 directions | `a ∈ HF(L₀, K)`, `c ∈ HF(L₁, L₀)`; concatenation | `a ∘ c ∈ HF(L₁, K)`; `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)`; GPS20 (3.43), (3.52) | consistent with Conventions item 5 |
| §7.1 fifth Check | `L = {p = −sin q}`, `K` a fibre | `λ|_L = d(cos q)`; tangent `⟨∂_(q₁), ∂_(p₂)⟩` at `q₁ = π/2`; `Z = −∂_(p₁) + s∂_(p₂)` not tangent | as stated |
| §8.2 `z³ − 3z` | paths to `∓2` | `z³ − 3z + 2 = (z − 1)²(z + 2)`: `0, √3` merge; `z³ − 3z − 2 = (z + 1)²(z − 2)`: `−√3, 0` merge | as stated |
| §9.1–9.2 | `k_ℝ`, `k_([0,∞))`, `k_((0,∞))` at `0` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]`; agrees with Gui23 Example 1.2.3 (iii) | as stated |
| §9.5 normalisation | zero section; `k_([0,∞))`; `k_N`; Gui23 Example 1.4.5 | shifts `½(1 + 1 − 0) = 1` and `½(−1 + 1 − 0) = 0`; `½(0 + 1 − 1) = 0`; `τ = c − n`, shift `0`; Gui23's shift of `k_N` is `½c = 0 + ½n + ½τ`, so `τ = c − n` there too | consistent with the source |
| §10.2 `Pic` of `D(ℤ)` | deloopings | `H³(K(ℤ, 1); ℤ/2) = 0`; `H⁴(K(ℤ, 2); ℤ/2) = ℤ/2`, `Sq²ι = ι²`; `Sq²` vanishes on a class of degree `1` | as stated, and as CKNS Appendix A |
| §10.3–10.4 | `k₀` on `ℂ`; line in `ℂ²` | `d_p = 2`, `ω⁻¹ = k[1]`, `[−1]` gives `k`; `k[1][1][−2] = k` | as stated |
| addition 2.5, `k = l = 1` | DG functor out of `A ⊗ B` | `(id ⊗ g)(f ⊗ id) = (−1)^{|f||g|} f ⊗ g`, `(f ⊗ id)(id ⊗ g) = f ⊗ g` | as stated |
| addition E2.10, Checks | one-point space; `{0, 1} → Δ[1]` | cores two points each; `core Fun(Δ¹, −)`: two against three | as stated; route: R02 |

### Supplier citations

Every supplier is on main; the sections were read there (not at the heads of the open revisions).
"subject" means that the section exists with the subject used and that I did not read its
statement line by line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DGFloer §6.2 | yes | yes | owns the completion of an abstract Liouville domain |
| 1.2 | ContactGeometry §4.1 | yes | subject | symplectization |
| 1.2 | ContactGeometry §4.3 | yes | subject | collars of contact-type hypersurfaces |
| 1.3 | DGFloer §6.0 | yes | subject | Hamiltonian vector fields |
| 1.3 | ContactGeometry §2.2 | yes | subject | flows of contact vector fields |
| 1.4 | ContactGeometry Layer 2 | yes | subject | Reeb dynamics, contact vector fields |
| 1.4 | ContactGeometry §5.3 | yes | subject | Legendrian submanifolds |
| 1.5 | CotangentLagrangian §2.3 | yes | subject | tangent-image predicates |
| 2.1 | MorseTheory §1.2 | yes | subject | critical Hessians |
| 2.1 | MorseTheory §3.2 | yes | yes | proper Morse exhaustions, names the pinned declaration |
| 2.1 | CerfTheory §3.1 | yes | yes | gradient-like fields |
| 2.1 | HeegaardFloer §1.0a | yes | yes | local stable manifolds at hyperbolic zeros; the global immersion is this roadmap's route |
| 2.2 | GeometricTopology §1.3 | yes | subject | handle attachment |
| 2.2 | CerfTheory §3.2 | yes | subject | attaching and belt spheres |
| 2.2 | ContactGeometry §5.3 | yes | subject | |
| 2.3 | ContactGeometry Layer 2 | yes | subject | |
| 2.3 | ContactGeometry §5.4 | yes | subject | Legendrian neighbourhood theorem |
| 3.1 | DGFloer §6.0 | yes | subject | |
| 3.5 | DGFloer §6.2 | yes | yes | |
| 3.5 | GeometricTopology §1.3 | yes | subject | gluing along the boundary |
| 4.1 | ContactGeometry §5.3 | yes | subject | |
| 4.1 | ContactGeometry §5.6 | yes | yes | unit conormals, positive codimension, closedness caveat |
| 5.1 | CotangentLagrangian §2.3 | yes | subject | |
| 5.1 | CharacteristicClasses §3.2 | yes | subject | Stiefel–Whitney and Chern classes |
| 5.2 | FukayaTheory FK1.1 | yes | subject | geometric and orientation carriers |
| 5.2 | FukayaTheory Conventions | yes | subject | |
| 5.2 | CharacteristicClasses §3.2 | yes | subject | |
| 5.2 | AlgebraicTopology §8.8c | yes | subject | functorial abelian Eilenberg–MacLane models |
| 5.3 | ContactGeometry §5.1 | yes | subject | conformal symplectic normal bundle |
| 5.4 | CalibratedGeometry §5.2 | yes | yes | states the unoriented quotient `U(n)/O(n)` and its comparison |
| 5.4 | TopologicalKTheory T1.6a | yes | yes | stable Grassmannians and classification |
| 5.4 | GeneralizedCohomology §2.4 | yes | subject | stable category |
| 5.4 | GeneralizedCohomology §2.8 | yes | yes | Γ-spaces, Ω-spectrum theorem, natural comparison |
| 5.4 | GeneralizedCohomology §4.0 | yes | yes | first-column fibration, `Sp(r)` connected and simply connected |
| 5.4 | GeneralizedCohomology §4.5 | yes | yes | `BSp(r)` and stable `BSp` |
| 5.4 | GeneralizedCohomology §5.4 | yes | yes | bipermutative categories, `ko`, `ku`, comparison with `ℤ × BO`, `ℤ × BU` |
| 5.4 | AlgebraicTopology §8.8c | yes | subject | |
| 5.4 | CharacteristicClasses §3.2 | yes | subject | |
| 6.1 | CotangentLagrangian §2.2 | yes | subject | exact Lagrangians |
| 6.1 | HeegaardFloer §5.1 | yes | subject | Liouville setting |
| 6.2 | HeegaardFloer §4.1 | yes | subject | almost complex foundations |
| 6.2 | HeegaardFloer §5.1 | yes | subject | |
| 6.2 | HeegaardFloer §5.2 | yes | subject | strip complex and invariance |
| 6.2 | HamiltonianFloerOperations §2.2 | yes | subject | perturbation data |
| 6.2 | FukayaTheory FK2.1 | yes | subject | universal domains and gluing data |
| 6.2 | FukayaTheory FK2.1a | yes | subject | allowed-data carrier |
| 6.3 | HeegaardFloer §5.2 | yes | subject | |
| 6.3 | FukayaTheory Layer 9 | yes | subject | continuation |
| 6.3 | FukayaTheory Conventions | yes | subject | |
| 6.5 | DGAInfinity §2.3 | yes | yes | `TauCeti.AInfinityCategory`, functors, units |
| 6.5 | DGAInfinity §5.2 | yes | yes | twisted complexes |
| 6.5 | DGAInfinity §7.3 | yes | yes | quotients of cohomologically unital `A∞` categories |
| 6.5 | FukayaTheory Layer 9 | yes | subject | |
| 6.6 | ContactGeometry §3.2 | yes | subject | Darboux |
| 6.6 | ContactGeometry §5.3 | yes | subject | |
| 6.7 | DGAInfinity §2.3 | yes | yes | strict functors |
| 6.7 | DGAInfinity §7.3 | yes | yes | |
| 6.8 | DGAInfinity §2.3 | yes | yes | |
| 6.8 | DGAInfinity §7.3 | yes | yes | |
| 7.1 | DGAInfinity §2.3 | yes | yes | |
| 7.1 | DGAInfinity §2.4 | yes | yes | modules and bimodules |
| 7.1 | DGAInfinity §2.5 | addition of this package | yes | next free id of Layer 2 on main (last unit §2.4; no bare "§2.5" in the supplier); statement checked above |
| 8.1 | DGFloer §6.2 | yes | yes | |
| 8.1 | ContactGeometry §5.3 | yes | subject | |
| 8.1 | CotangentLagrangian §2.2 | yes | subject | |
| 8.2 | DGAInfinity §2.3 | yes | yes | |
| 8.2 | FukayaTheory Layer 9 | yes | subject | |
| 9.1 | EnhancedDerivedSheaves E1.3 | yes | yes | *enhancedDerived*, *enhancedDerived.isStable* |
| 9.1 | EnhancedDerivedSheaves E1.4 | yes | yes | *enhancedPullback*, *enhancedPushforward*, exact inverse image for constant coefficients |
| 9.1 | TopologicalSheafCohomology §0.1 | yes | yes | constant-ring adapter |
| 9.1 | Hyperfunctions §0.1 | yes | yes | supported cohomology on `DerivedCategory.Plus`, complex coefficients |
| 9.5 | CotangentLagrangian §1.2 | yes | subject | canonical forms |
| 10.1 | EnhancedDerivedSheaves E0.5 | yes | yes | `Cat∞` |
| 10.1 | EnhancedDerivedSheaves Layer E2 | yes | yes | |
| 10.1 | EnhancedDerivedSheaves E2.10 | addition of this package | no | next free id (last unit E2.9); R02 |
| 10.1 | GeneralizedCohomology §2.11 | yes | yes | quotient `C/D` of a small stable category, universal property, mapping formula |
| 10.2 | ContactGeometry Layers 4–5 | yes | subject | |
| 10.2 | GeneralizedCohomology §2.8 | yes | yes | |
| 10.2 | GeneralizedCohomology §2.11 | yes | subject | cores, straightening, coCartesian fibrations |
| 10.3 | ContactGeometry §1.2 | yes | subject | coorientations |
| 10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | the heart is abelian |
| addition 2.5 | DGAInfinity Conventions 5 and 8, §§0.2, 2.3 | yes | yes | Koszul signs; the `A∞` convention; tensor coalgebras |
| addition E2.10 | EnhancedDerivedSheaves §§E0.2–E0.5, E0.8, E3.2, E2.7 | yes | no for E0.8 and E2.7 | R02 |

Dependency check (the command of the brief, on the package README): `depcheck: 33 roadmaps, 132
edges, 0 problem(s)`. No UPWARD or CYCLE line. All nineteen suppliers are on main.

### Headline theorems and padding

Headlines of the README (Summary, "Among the facts proved"): the skeleton of a Weinstein manifold
(stated: three theorems), the parity of the inertia index and its Leray form (stated: two
theorems), integrality of the microstalk shift and the zero-section microstalk (not statable: the
module docstring names the missing carrier, the unbounded derived category of sheaves with `RΓ_Z`).
No statable headline is absent and none goes through a stand-in. Nothing in the file is padding:
each theorem needs an argument (ω-limit sets; the stable manifold theorem; broken trajectories; the
substitution to the Leray form; the radical), and the three definitions are what the theorems
mention.

### Ownership

The objects this roadmap states (Liouville sectors, stops, mostly Legendrian sets, the wrapped
category as a localization, microsupport, `μsh`, Maslov data, perverse microsheaves, `B(U/O)`,
`Pic(C)`) were searched for by object in the roadmaps on main and in the open roadmap heads; no
other owner was found. The nearest are FukayaTheory (compact branes), SymplecticFieldTheory (no
sectors or stops), Hyperfunctions Layer 3a (microfunctions, not microsupport of sheaves over a
ring), as the README's Scope says. No declaration of `Suggested.lean` shares a fully qualified name
with a declaration of another roadmap on main, of Mathlib or of Tau Ceti: a search of the pinned
sources and of the `Suggested.lean` files on main for `IsWeinstein`, `liouvilleSkeleton`,
`inertiaForm`, `inertiaIndex`, `exists_isotropic_immersion` and `isClosed_subcritical` found
nothing, and for `skeleton_eq` only lemmas on skeleta of simplicial and CW complexes, in other
namespaces. The `Suggested.lean` files of the open heads were not searched for these names.

Source independence: 17 passages compared with 10 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, Sei00, Sei01, GiP17, HS26), 2 follow their source clause by clause (R03), none shared verbatim beyond 8 words; largest share GPS24a, 80 of 321 locators; contents compared with GPS24a (§§1–12): independent, the layers do not map onto a run of its sections (its §§2, 5, 7–8 and 12 feed Layers 6, 2 and 6, 7, and 3 respectively, in another order and with GPS20, HS26 and Sei00 beside them).

Research link: The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and the equivalence `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende on perverse microsheaves; it rests on the README's Downstream consumers and on those sources as read.

## Verified sound

- Declarations read: 9 of 9, with the elaborated type of each; all found true as typed (tables
  above).
- Targets read: all 39 sections of Layers 1–10, every line of the README, and both addition units.
- Library names: the Tau Ceti and Mathlib names of the supplier contracts were searched at the
  pins and found, each in the file the README gives; the definitions on which a statement or a
  convention depends were read: `IsLiouvilleCompletion` includes nondegeneracy and completeness,
  `flowOf` is the maximal integral curve, `hamiltonianVectorField` has `ι_{X_f} σ = df`,
  `IsLinearAtInfinity` is `F = a r + b`, `IsExactLiouvilleEmbedding` asks for
  `MapsTo φ W (interior W′)`, `IsMorse` includes smoothness, `sigPos` and `sigNeg` are declared
  outside the `QuadraticForm` namespace, and `lerayGraphMap` is minus the projection, as §9.4 says.
- Locators verified in the texts: about 95, among them GPS20 §2.2–2.8, (2.1), (2.10), Definitions
  2.4, 2.10, 2.17, 2.26, 2.33, 3.22, 3.25, 3.34–3.36, Convention 3.1, Lemmas 2.21, 3.26, 3.27,
  3.42, Propositions 2.25, 3.43, Remarks 2.8, 2.12, 2.16, 2.30, Examples 2.2, 2.3, 2.7, 2.15, 2.27;
  GPS24a §1.1–1.3, (1.2), (1.3), (1.5), (1.8), (1.9), footnote 1, Definitions 1.7, 12.2, 12.14,
  Example 1.9, Lemma-Definition 2.28, (5.4), (5.5), §5.3, Lemma 7.2, (7.7)–(7.8), Lemmas 12.1, 12.4,
  12.12, Remarks 12.3, 12.13, 12.15, Example 12.16; GPS24b §5.3, (4.9), Proposition 4.10; Gui23
  §1.1, Definition 1.2.1 with (a)–(c), Notation 1.2.2, Example 1.2.3, (1.4.1)–(1.4.4), Proposition
  1.4.1, Definition 1.4.2, Example 1.4.5, Theorem 1.3.8, Remark 10.1.3; NS20 §6, Remark 6.1, §9.1,
  Lemma 9.1, Definitions 9.2, 9.4, 10.16, 10.18, Remarks 9.3, 9.5, §10 opening, (23), (24),
  Propositions 10.7, 10.11, Corollary 10.9, Theorems 10.10, 10.17; CKNS Definitions 1.4, 2.1, 2.3,
  3.1, 3.5, 3.8, 4.23, 4.24, 6.12, Example 2.2, Lemma 3.7, Remark 3.6, Theorems 4.22, 4.26, 6.13,
  Corollaries 1.2, 1.3, 4.25, 5.11, Proposition 6.9, Lemma A.1, Proposition A.3; HS26 §2.3; Eli18
  (L1); GiP17 Definitions 1.4, 1.8, 1.9, 6.3; Sei00 §2b, Lemmas 2.2, 2.3, Examples 2.7, 2.10; Sei01
  §(2a), §(2b), §(5b), §(6a); Lyu15 §0.2, §0.25, (0.10), §2.6.
- Checks tested by computation: about 60 of the README's Checks (the table above lists them by
  section); none false.
- Sibling citations checked: every row of the table above (83 rows), 19 roadmaps, all on main.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, `#eval`, gap
  token or "must provide" line in the README, the Lean file or the two units; every target has a
  locator or is derived from cited sections; the pull request changes only the package folder
  (README, `Suggested.lean`, `additions.json`, two units, the manifest, reports).

## Not verifiable

- KS90 (Definition 5.1.2, Theorems 6.1.2 and A.3.2, Proposition 7.5.3, §A.3): no text; the manifest
  records it as uncertified. The parity formula it is cited for was proved independently above.
- AS10 (Lemma 3.12, (3.40), Remark 3.13), Syl19 (Definitions 2.3, 2.5), GS26 (§1, §8.3): the texts
  are in the cache but I did not open them; they support cited remarks only.
- GPS24a §8 (the trimodule (8.12), §§8.1–8.4, 8.6, Definition 8.19, Proposition 8.20: headings found,
  statements not read), GPS20 Definitions 2.14, 2.42 and Lemmas 2.31–2.32 beyond their statements,
  GPS24b §4.1, §5.2, Remark 5.2, footnote 8, Lemma 4.9.
- The bodies of the supplier sections marked "subject" in the table.
- No Lean was elaborated in this pass (read-only); the typed statements were read against the
  elaborated signatures supplied with the head.

## Source issues

- **Misprint** in NS20 at §6, the paragraph before Remark 6.1, printed page 26: the source says that for U inside V the kernels satisfy the reverse inclusion and restriction goes from U to V; it should be the kernel of V inside that of U, with restriction from V to U; affects nothing.
- **Misprint** in NS20 at Remark 6.1, printed page 27: the source says the morphism of sheaves of categories induced by pullback along the discrete space goes from sheaves on the discrete space to sheaves on M; it should go from sheaves on M to sheaves on the discrete space; affects nothing.
- **Error** in Sei00 at Example 2.7, printed page 7: the source says the two-fold covering of a real line bundle ξ records orientations of the Lagrangian tensored with ξ; it should be orientations of its determinant line tensored with ξ, since in even dimension the tensor product forgets ξ; affects a stated result.
- **Misprint** in Eli18 at condition (L1), §1: the source says the Lyapunov inequality is strict at every point; it should be non-strict, since both sides vanish at the zeros of the Liouville field; affects nothing.
- **Error** in HS26 at §2.3, the sentence after the gradient-like inequality: the source says the ideal boundary of a Weinstein manifold is connected; it should be restricted to dimension at least four, the cotangent bundle of the circle having two boundary circles; affects nothing.
- **Misprint** in CKNS at the proof of Corollary 5.11: the source says the submanifold of complex codimension ℓ is the first 2ℓ real coordinates; it should be the first 2n − 2ℓ real coordinates, of real codimension 2ℓ; affects nothing.
- **Misprint** in CKNS at Remark 3.6: the source says the fibre sequences that fail to split involve the truncation of U/O itself; it should be the truncation of its loop space, whose homotopy groups are ℤ and ℤ/2; affects nothing.

## For the human reviewers

- Licence: `sources.toml` records KS90 as uncertified, with no text read; the README cites it by locator at five places (§§9.2, 9.4, 9.5, 10.1), beside Gui23 where a text was read.
- Scope: the README (Summary, lines 8–10) states no research theorem as a target; Layers 3–8 and 10 are definitions over cited constructions, and the proved headlines are in Layers 2 and 9.
- Not tested: the wording comparison of R03 covered the passages opened in GPS20 and GPS24a; GPS24a §8 and the texts of AS10, Syl19 and GS26 were not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84a1a5bbf448a6f44d64929e0c14581b8cad9190", "job": "RT-WrappedFukayaCategoriesDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
