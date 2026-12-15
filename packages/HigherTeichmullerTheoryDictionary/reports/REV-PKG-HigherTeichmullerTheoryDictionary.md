<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34715#issuecomment-7719609911 -->
Review (claude) of a1b6be3

Verdict: needs_changes

**Source independence:** 32 passages compared with 10 sources, none shared; largest share GGKW17, 26 of 134 locators; contents compared with GGKW17 (and BV25 §3.1 for Layer 2): independent.

**Research link:** Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), KLP17 and Tso26 (2026) state their theorems; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). This rests on the README's Downstream consumers and on the texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The vector bundle `E ×^H V`, in which the field `φ` of a twisted pair lives, is cited to a supplier section that does not construct it, and no target here does

   An implementer of Layer 7 cannot write the definition of a twisted pair: the definition in 7.1
   (README lines 1136–1137) takes `φ` to be "a global section of `(E ×^H V) ⊗ L_T`, where `E ×^H V` is
   the vector bundle given by the contracted product of SchemeAndStackFoundations §1.16", and the
   Conventions entry on associated bundles (lines 114–118) says the same. Everything downstream uses
   the sheaf structure: the subsheaf `(E_σ ×^{P(λ)} V(λ)) ⊗ L` of the test pairs of 8.1, the graded
   pair of 9.1, the fppf descent of sections in the stack property of 7.1.

   I opened SchemeAndStackFoundations §1.16 on main. It defines `contractedProduct G P X := (P × X)/G`
   for a `G`-space `X`, proves that it is an algebraic space, and defines `pushforwardTorsor`. It does
   not say that for a linear representation `V` the contracted product is (the total space of) a
   finite locally free sheaf of rank `dim V`, nor does it give its sheaf of sections, its tensor
   product with an invertible sheaf, or compatibility with base change as a module. A search of the
   roadmaps on main and at the open heads for the dictionary between torsors and locally free sheaves
   finds only a remark in GlobalShtukasAndFunctionFieldLanglands ("GL_n-torsors recover the rank-n
   vector bundles of AlgebraicVectorBundles"), which is not a target. The only case a supplier states
   is rank one: SchemeAndStackFoundations §1.15's `picEquiv` sends a `𝔾_m`-torsor `P` to
   `P ×^{𝔾_m} 𝔸¹` and back by the frame torsor. The module docstring of `Suggested.lean` agrees with
   this reading: it gives as the reason the stability headline is not statable that the pins lack "the
   locally free sheaf of sections of the contracted product `E ×^H V` with a linear representation".
   So the README is written as if the object were supplied, and the Lean file says it is not.

   The smallest repair is one target. Either state it in 7.1: for an `H`-torsor `E` over a scheme `Y`
   and a finite-dimensional representation `V` of `H` over `k`, the sheaf `E(V)` of `H`-equivariant
   morphisms from `E` to `V` (equivalently, the descent of `V ⊗ O` along a cover trivialising `E`) is
   finite locally free of rank `dim V`; its formation is functorial and exact in `V`, commutes with
   tensor products, base change in `Y` and `pushforwardTorsor`; its total space is the contracted
   product of §1.16; and for `H = 𝔾_m` acting with weight one it is the invertible sheaf of §1.15's
   `picEquiv`. Or add that statement to SchemeAndStackFoundations as a new section at the end of
   Layer 1 and cite it. Then 7.2's `E_σ ×^P k_χ` is `picEquiv` applied to `pushforwardTorsor χ E_σ`,
   and its *Needs:* line should name §1.15. The instance that shows the gap: for `H = GL_n` and the
   standard representation, the README's Check in 7.1 reads `E ×^H V` as the rank `n` bundle `W`, a
   finite locally free sheaf with a degree, while §1.16 returns an algebraic space over `X_T` with no
   module structure.

**Summary.** The package is close: `Suggested.lean` elaborates with `sorry` as its only warning, no
statement in it closes under the one-tactic probe, every cited library name exists at the pins, all
sampled source locators hold, and the geometric strand (Layers 1–5) survived the adversarial pass
with its computed values. One finding blocks: the algebraic strand defines the Higgs field as a
section of the vector bundle `E ×^H V`, and cites for that bundle a supplier section that only
constructs the contracted product as an algebraic space, so the object in which `φ` lives has no
provider. There are four small corrections and four format notes, none blocking.

## C01 — The flow form of 4.3 is defined relative to a chosen flow space, and the README does not say whether "Anosov" means for some flow space or for every one

Section 4.3 opens "Let `Γ` be a hyperbolic group with a flow space `Γ̂` (3.3)" (line 724) and then
defines "`ρ` is `P_Θ`-Anosov". Existence and uniqueness of flow spaces are in 3.3 as cited items
only, and independence of the Anosov property from the flow space is not listed anywhere, so the
predicate on `ρ` alone that 4.4 and the comparisons use is not pinned down by the text. The two
readings agree (the uniqueness statement after GW12, Theorem 2.9, p. 13, is what the literature
relies on), so this asks only for a choice: write "for some flow space" in the definition and add
to the cited items of 4.3 that the property does not depend on the flow space.

## C02 — Several cited facts are stated for the group `G` of Conventions, which is wider than the class for which the cited source proves them

The Conventions allow any Lie group with a Cartan involution datum, Iwasawa data and `G = M·G⁰`,
which includes nonlinear groups. GGKW17 works with a finite union of components of the real points
of an algebraic group whose adjoint action is inner (GGKW17, §2.2, p. 14), and GW12 with a
semisimple Lie group (GW12, §2.1, p. 11). The README is careful about this for the converse
implication in 4.3 and for hyperbolicity in 4.1, but not for: the inequality of GGKW17, Fact 2.18,
in 3.2 and its use for conjugation invariance in 4.1; the implication from the flow form to the
Cartan-projection form in 4.3 (GGKW17, Theorem 1.3); GW12, Lemmas 3.1 and 3.3 and Corollary 3.4,
in 4.3; and openness in 4.4. Add "for `G` in the class of the source" to those items, as the
neighbouring items already do. (The inequality of Fact 2.18 itself holds in the wider class, being
the 1-Lipschitz property of the vector-valued distance, but the source cited does not prove it
there.)

## C03 — KLP17 is cited for homomorphisms, but its Theorem 1.1 and Remark 1.2 are about subgroups of `G`

In 4.1 (lines 667–669) and 4.3 (lines 754–760) KLP17 is cited for representations `ρ : Γ → G`. The
theorem there concerns subgroups `Γ < G` and the notion called URU (uniformly regular and
undistorted). The translation is short but is the README's own: the Cartan-projection inequality
makes `ρ` have finite kernel and makes `ρ(Γ)` URU, and hyperbolicity passes between `Γ` and
`ρ(Γ)`. One clause saying so would let a reader match the statement to the source.

## C04 — The scope section gives the cited results to "a Part II of this roadmap", which does not exist

"They belong to a Part II of this roadmap" (line 1513). No such roadmap is on main, in an open pull
request, in the merge order or among the board's packages. Say that these results are outside this
roadmap, and, if a continuation is planned, what it would still need that nobody owns (the Hilbert
metric, the uniqueness of polystable representatives).

## N01 — Two sentences describe the author's reading rather than the mathematics

"The sources read give no such statement … and none is made here" (4.1, lines 669–671) and "the
sources read give no converse" (4.3, line 760). "No such statement is made here" says the same
without the narrative.

## N02 — The letter `π` and the basis of `ℝ²` are each used in two ways

`π` is the projection `S(V) → ℙ(V)` in Layer 1 and the image of a uniformiser in 3.2 and 4.1, where
the Conventions write `ϖ`. The `ProperCone` witness in Conventions uses the coordinate `x₀` with
the vector `e₁`, while the witness two entries above uses the basis `e₁, e₂` of `ℝ²`.

## N03 — A Check comparing strict convexity with Mathlib's `StrictConvex` would help

Mathlib's `StrictConvex ℝ` asks open segments to lie in the interior taken in the ambient space.
The chart image of `K̄` lies in the affine hyperplane `{f = 1}`, whose interior in `V` is empty, so
`StrictConvex ℝ` of the chart image fails as soon as it has two points. A Check saying this, and
that the notion of 2.3 is `StrictConvex` inside the hyperplane, would stop a reader from
substituting one for the other.

## N04 — Theorem 5.13 of GW12 is in §5.3

4.4 (line 801) cites "GW12, §5, Theorem 5.13, p. 28"; the theorem and the page are right, and the
subsection is 5.3.

## Questions for the author

- In 8.1, `Z_V` is all of `X_*(Z)` acting trivially on `V`, not its `H`-fixed part. For `H = O(2)`,
  `V = 0`, your Check then makes `M ⊕ M⁻¹` with `deg M = 0` α-stable, although it has the proper
  reduction to `SO(2)` of degree zero and is only polystable as an orthogonal bundle in
  Ramanathan's sense. Is that intended for disconnected `H`, where no source cited fixes the
  convention? I could not settle it from the sources read (GGM09, §2.7, assumes `H^ℂ` connected).
- The supplier CoarseGeometryOfGroupsDictionary is itself a board package in a repair round. I
  resolved §§1.2, 1.4, 2.1, 2.2, 3.1–3.3, 4.1, 4.3 and 5.1 against its repaired text; will the
  numbering be stable when it is ported?

## Verified sound

**Elaboration.** `lake env lean` on `packages/HigherTeichmullerTheoryDictionary/Suggested.lean`
from the content repository: exit 0, eight warnings, all "declaration uses `sorry`" (lines 91, 126,
136, 146, 201, 208, 214, 224). No `set_option`, no sorry'd data, no `lemma`, one module docstring,
a docstring on each of the 20 declarations.

**One-tactic probe.** Each of the eight sorried theorems was tried, on a copy, with `rfl`, `simp`,
`simp` unfolding all twelve definitions, `infer_instance`, `exact Iff.rfl` and `aesop`: none
closes. Nothing is padding.

**Signatures.** The elaborated type of each of the 20 declarations was compared with its README
statement: `FiniteDimensional` and `Nontrivial` are present on the cone description, and
`FiniteDimensional`, proper convexity, nonempty interior and the chart hypothesis on the three
statements of 2.3; the four Anosov statements carry `Finite` on both index types exactly where the
README says "finite generating family". Generality agrees in both directions.

**Library names (68 checked at the pins, 0 missing).** The 38 Tau Ceti and 29 Mathlib names
checked by `#check` all resolve, including the two generated instance names
`Matrix.ProjGenLinGroup.instIsTopologicalGroup_tauCeti` and
`Matrix.ProjGenLinGroup.instT3SpaceOfT2Space_tauCeti` (the instances are anonymous in
`TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean`), and
`ProperSpace UpperHalfPlane` is found by instance search. Opened:
`TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`
(`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Cartan/DiscreteValuationRing.lean`), whose
statement `IsCartanExponents` mirrors; `LinearMap.singularValues : ℕ →₀ ℝ`, zero from index
`finrank` on (`Mathlib/Analysis/InnerProductSpace/SingularValues.lean`), which is what the junk
values in 3.2 rest on; `BialgHom.parabolic_powCocharacter` (for `0 < n`) and
`BialgHom.levi_powCocharacter` (for `n ≠ 0`).

**Headline theorems.** From the Summary: (1) the cone description, stated; (2) faces, extremal
points and strict convexity, stated as three theorems; (3) independence of generators and
conjugation invariance of `k`-Anosov over `ℝ`, `ℂ` and a discretely valued field, stated as four
theorems, and its comparison with the Cartan-projection form for `GL_d(ℝ)`, named in the docstring
as not statable (the pinned Tau Ceti has Cartan involutions of Lie algebras but no Cartan
projection of a Lie group; stating it for `GL_d(ℝ)` alone would restate the definition of the gap);
(4) integral against real cocharacters and slope semistability, named as not statable (see R01,
which is the roadmap-level form of the same missing carrier). No statable headline is absent and
none is a stand-in. All 20 backticked names the README presents as its own are declared.

**Downstream use.**

- Downstream use: `ρ : Γ → GL_d(𝕜)` is `k`-Anosov (Tso26, Definition 2.3; README Downstream
  consumers), 4 clauses: finitely generated `Γ` with a family → Mathlib `Group.Generators`; word
  length → Mathlib `Group.Generators.wordLength`; singular values → Mathlib
  `LinearMap.singularValues` of `Matrix.toEuclideanLin`; the inequality → 4.1 `IsKAnosov`. In
  `Suggested.lean`.
- Downstream use: `ρ : Γ → G` is `P_Θ`-Anosov (GW12, Definition 2.10; GLW26 through the README's
  consumers), 7 clauses: hyperbolic `Γ` → CoarseGeometryOfGroupsDictionary §4.1; `∂Γ` → §4.3 there;
  `G`, `Θ`, `P_Θ` → Conventions with RealSemisimpleLieGroups §4.2; `F_Θ`, `F_Θ⁻` as manifolds →
  SmoothBundlesConnections B1.4; transversality → 3.1; flow space → 3.3 (existence cited);
  contraction → 4.3. One clause is left between two readings: C01.
- Downstream use: an `L`-twisted `G^ℝ`-Higgs bundle is α-polystable (BCGGO24, Definitions 5.2 and
  6.1), 8 clauses: curve → SchemeAndStackFoundations Layer 3; torsor → §1.15 there; isotropy datum
  → 6.1; **`E ×^H V` as a vector bundle → no provider (R01)**; `P(λ)`, `L(λ)` → Tau Ceti
  `TauCeti.Cocharacter.parabolic`, `.levi`; `V(λ)`, `V(λ)⁰` → 6.2; `χ_λ` and `deg(σ, λ)` → 7.2 with
  Tau Ceti `InvertibleSheaf.eulerDegree` (the invertible sheaf through §1.15 `picEquiv`); `α` and
  the pairing → Conventions.
- Downstream use: `Γ` acts convex cocompactly on `Ω` (DGK24, Definition 1.11), 5 clauses: properly
  convex domain → 1.2; hull in `Ω` → 2.1; full orbital limit set and core → 5.3; quotient-cocompact
  → CoarseGeometryOfGroupsDictionary §2.1; discreteness and proper discontinuity → 2.4.

**Adversarial table** (sampled targets, headlines, and what R01 touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 cone description | `Ω = ∅`, `dim V = 1`; `dim V = 0`; punctured disc; affine chart, `dim V ≥ 2`; half-plane `ℙ({x₀, x₁ > 0})` | `∅`: convex for any `f ≠ 0`, and `∅ = ℙ(⊥)`, both sides true. `dim 0`: no `f ≠ 0`, left false, right true (hence `Nontrivial`). Punctured disc: closure convex, set not (segment `(−½,0)`–`(½,0)` hits the centre), so not properly convex and not `ℙ(C)`. Chart: closure `ℙ(V)` in no chart. Half-plane: `±e₂` in the closed cone | holds; the Checks agree | none |
| 1.2 chart independence | `x, y ∈ Ω ⊆ A_f ∩ A_g` | the line meets `ℙ(ker g)` in one point (not contained, as `x ∈ A_g`); the `A_f`-segment lies in `A_g`, so it is the arc avoiding that point | holds | none |
| 2.3 faces are least exposed faces | `dim V = 1` (frontier empty); `dim V = 2`, `K` an interval; exposed face with `l` constant on the image; `l` not constant | interval: one supporting form at an endpoint, face `{ξ}`, exposed. `l` constant: face is all of the image, contains `F_K(ξ)`. Else `l − l(ξ̃)f ≤ 0` on the image, zero at `ξ̃`, nonzero, and cannot vanish at an interior point (it would vanish on an open subset of `{f = 1}`, which spans `V`) | holds, also against Mathlib's `IsExposed`, which admits `l = 0` | none |
| 2.3 extremal iff exposed point; stadium | junction `(1, 1)`; vertex of `Δ` | junction: unique supporting line `y = 1`, face `[(−1,1),(1,1)]`, not extremal, yet an extreme point. Vertex: forms `a x₁ + b x₂`, `a, b ≥ 0`, face `{[e₀]}` | holds | none |
| 2.3 strict convexity iff no boundary segment | ball; `Δ`; a segment through one interior point | a segment with an interior point has its relative interior in the interior, so a boundary point on it is an endpoint | holds | none |
| 2.4 discrete subgroups act properly discontinuously | route with `c > 0`, `c = 0, t = 0`, `c = 0, t > 0` | `c > 0`: `γ_n → [g]`, impossible for distinct elements of a discrete (hence closed) subgroup. `t = 0`: `g x̃ = 0` with `x̃` in the open cone gives `g = 0`. `t > 0`: `h ỹ = c x̃/t = 0` gives `h = 0`. Both contradict norm 1 | holds | none |
| 2.4 Checks | `Γ_λ`; `⟨diag(λ,1,1)⟩` | translation by `log λ·(n₁−n₀, n₂−n₀) = log λ·(2n₁+n₂, n₁+2n₂)`; `det [[2,1],[1,2]] = 3`. `log(x₂/x₁)` invariant and unbounded | holds | none |
| 3.1 indexing `P_Θ = Q_{Π∖Θ}` | `SL₃`, `Θ = {α₁}`; `Θ = ∅`; `Θ = Π` | RealSemisimpleLieGroups has `Q_∅` minimal, `Q_Π = G`. `Q_{α₂}`: Levi `GL₁ × GL₂`, stabiliser of `ℝe₁`; `ϑ` of it stabilises `span(e₂,e₃)`. Line in plane: stabiliser of a full flag; else `S(GL₁×GL₂)`. `P_∅ = G`, `P_Π = Q_∅` | holds; agrees with GGKW17, Example 2.14 | none |
| 3.2 gap and junk values | `diag(2,½)ⁿ`; `u_n`; `k = 0`; `k ≥ d`; `diag(ϖ,ϖ⁻¹)`; realification | `2|n| log 2`. `σ₁σ₂ = 1`, `σ₁²+σ₂² = n²+2`, `σ₁−σ₂ = |n|`, gap `2 log|n| + o(1)`. `k = 0`: `log(σ₁/σ₁) = 0`. `k ≥ d`: division by `0`, `log 0 = 0`. Exponents `(−1, 1)`, `ν₁ = 2`. Complex `gap_k` = real `gap_{2k}`, odd real gaps `0` | holds | none |
| 3.2 `μ(g⁻¹) = ι(μ(g))` | `diag(e², 1, e⁻²)` | `μ = (2,0,−2)`, `ι(μ) = −(−2,0,2) = (2,0,−2) = μ(g⁻¹)`, `α₁ = α₂ = 2` | holds; matches RealSemisimpleLieGroups §5.5 | none |
| 3.3 flow space of `ℤ` | `ℝ × {±}`; the wrong orientation; finite group | `ι̂φ_t(s,+) = (s+t,−) = φ_{−t}ι̂(s,+)`; two orbits against two points of `∂ℤ⁽²⁾`; `γ_n = n = t_n` gives `γ_n(s,+) = φ_{t_n}(s,+)` and `n → +∞`, so `τ⁺ = −∞` fails. Empty space: all clauses vacuous | holds | none |
| 4.1 generators | `m = 0` (trivial group); junk `k`; infinite family | `c|γ|_S − C ≥ (c/max(m,1))|γ|_{S′} − C`. Junk `k`: gap `0`, both sides say "word length bounded", equivalent for finite families. With the family of all elements of `ℤ` the bound fails, hence `Finite` | holds | none |
| 4.1 conjugation | `ℝ`, `ℂ`; discretely valued field; any `S` | `σ_i(hgh⁻¹) ∈ [σ_i/κ, κσ_i]`, gap moves by `≤ 2 log κ`. `v_j(AB) ≥ v_j(A) + v_j(B)` for least valuations of `j`-minors, `ν_k = s_{k+1} − 2s_k + s_{k−1}` moves by a bound in `h` | holds | none |
| 4.1 Checks | trivial rep, `Γ` infinite; finite `Γ`; `ℤ → GL₂(R)` | gaps `0` against unbounded length; `C ≥ c·max|γ|`; `ν₁ = 0` | hold | none |
| 4.3 sign of contraction | `ℤ`, `diag(2,½)`, both sheets, both bundles | sheet `+`: derivative `¼` at `ℝe₁`, norm `4^s|e|` equivariant (`4^{s+1}·¼ = 4^s`), backward flow gives `4^{−t}`. Sheet `−`: derivative `4` at `ℝe₂`, norm `4^{−s}|e|`, `φ_{−t}(s,−) = (s+t,−)` gives `4^{−t}`. `E⁻` on sheet `+`: norm `4^{−s}`, forward flow `4^{−t}`. `a = 2 log 2` | holds; agrees with GW12, Definition 2.10; opposite to Lab06, §2.0.7 | none |
| 4.3 transversality is not enough | trivial rep of `ℤ`, constant maps | constant norm family is equivariant and flow-invariant; by comparability of norm families no `A, a` exist | holds | none |
| 5.1 limit set | `z ↦ 2z`; `z ↦ z+1`; bounded perturbation | `(2ⁿi|2ᵐi)_i = min(n,m) log 2`, `(2ⁿi|2⁻ᵐi)_i = 0`: two points. `cosh d(i,i+n) = 1 + n²/2`; `(i+n|i+m)_i ≥ log min(|n|,|m|) − O(1) → ∞`: one point. `(x|y)_p ≥ d(p,x) − d(x,y)` | holds | none |
| 5.2 convex cocompact; `ℍ²` route | `⟨2z⟩`; `⟨z+1⟩`; `g·i ↦ ggᵀ` | axis `⊆ Γ·{iy : 1 ≤ y ≤ 2}`. One limit point: hull empty, not convex cocompact. `(1/Im z)[[|z|²,Re z],[Re z,1]]` at `g·i` is `[[a²+b², ac+bd],[ac+bd, c²+d²]]`; `d(1, diag(eˢ,e⁻ˢ)) = √2·s` | holds | none |
| 5.3 full orbital limit set | boost on `B`; `Γ₂` on `Δ`; orbit of `[1:1:1]` | `4ab > c² ≥ 0`, both isotropic components nonzero: two points. `diag(2ⁿ,2ⁿ,2⁻²ⁿ)[p:q:1] → [p:q:0]`, vertices from `diag(2²ⁿ,2⁻ⁿ,2⁻ⁿ)`: all of `∂Δ`. Coordinate ratios of the orbit are powers of `2`, never near `3` | holds; agrees with DGK24, Example 4.1 | none |
| 6.1 isotropy datum | `SL₂(ℝ)`; `GL₁(ℝ)`; compact; `g diag(t,t⁻¹) g⁻¹` | weights `±2`; `H = μ₂` acting trivially; `H = 𝐆_ℂ`, `𝔭 = 0`; differential `[[1,−2],[0,−1]]`, not symmetric | holds; agrees with BCGGO24, Example 5.3 | none |
| 6.2/7.2 sign of `P(λ)` and of the degree | `SL₂`, `λ = diag(z,z⁻¹)`; `s = diag(1,−1)`; `GL_n`, `diag(z·1_r, 1)` and `diag(1_r, z⁻¹·1)` | entries scale by `z^{a_i−a_j}`: upper triangular. `e^{ts}ge^{−ts}` scales the `(1,2)` entry by `e^{2t}`: `P_s` lower triangular `= P(−λ)`. Degrees `deg F` and `deg F − deg W = −deg(W/F)` | holds; agrees with RealSemisimpleLieGroups §4.4 and GGM09, Lemma 2.5 | none |
| 7.1 twisted pair | `H = 𝔾_m`, weight 1; `H = GL_n`, standard and adjoint | rank one: §1.15 `picEquiv` gives the invertible sheaf. Rank `n`: §1.16 gives an algebraic space, no module | **fails as cited** | R01 |
| 8.1 inequality direction against GGM09 | dictionary `−dλ(1) = c·s` | GGM09: `deg(E)(σ,χ_s) − ⟨α,s⟩ ≥ 0`; with `deg(σ,λ) = −c·deg(E)(σ,χ_s)` and `⟨α,s⟩ = −⟨α,λ⟩/c` this is `deg(σ,λ) ≤ ⟨α,λ⟩` | holds | none |
| 8.1 `GL_n` Abel summation | `a₁ ≥ ⋯ ≥ a_n`; central `z^{±1}`; rescaled form | `Σ a_i d_i − μΣ a_i r_i = Σ_{j<n}(a_j−a_{j+1})(deg F_j − μj) + a_n(deg W − μn)`. Central: `deg W = μn`. Rescaled: `a[Σa_i d_i − ā deg W] + bā(deg W − μn)`, same condition | holds | none |
| 8.1 vortices | `φ ≠ 0`; `φ = 0`; `deg M = α` | `n > 0` tests `n deg M ≤ nα`; `n < 0` is no test pair. At equality `V(λ)⁰ = 0 ∌ φ`: not polystable. `φ = 0`: both signs, `deg M = α`, polystable, not stable | holds | none |
| 8.1 real against integral cocharacters | `O(2)`, `V = 0` | `P(0) = O(2)`, `P(λ) = SO(2)` for `λ ≠ 0`, `U = {0}` and `ℝ∖{0}`, `deg = λ·deg M` linear; a linear function `≤ 0` on an open set of `S` and zero at one point vanishes on `S` | holds | none (see the question on `Z_V`) |
| 9.1 Rees family | non-split extension of `O` by `O`, genus `≥ 1` | subbundles have degree `≤ 0`; class `t·e` gives `W` for `t ≠ 0`, `O ⊕ O` at `0` | holds | none |
| 9.2 predicate | `n = 1` | adjoint weight `0`, `Z_V = X_*(GL₁)`, every `(M, φ)` with `deg M = α` stable, stack `= Pic^α`-stack `× H⁰(L)` | holds | none |

**Sources: the seeded sample** (15 targets; every locator of these sections opened at its place).

- 1.1, 1.2, 2.4 against BV25: §3.1 opening and Definitions 3.1–3.6 on printed p. 21, Definitions
  3.8–3.10 and 3.12 on p. 22 (BV25 lines 826–896). All hold; the README's remark that BV25 writes
  `K` for the closure in Definition 3.8 is accurate.
- 1.2, 2.4, 5.3 and the DGK24 items of 5.2 and 5.4: §1.1 pp. 3–4, Definition 1.1, Remark 1.2,
  Example 1.3 (p. 4), Definitions 1.9–1.11 (p. 7), Examples 1.12–1.13 (p. 8), §2.1 (p. 16), Lemma
  3.1 (p. 19), Example 4.1 (pp. 24–25), Corollary 4.10(3) (pp. 27–28) (DGK24 lines 129–160,
  279–320, 655–667, 778–786, 1319–1329, 1467–1480). All hold.
- 3.1, 3.2, 3.3, 4.1, 4.3 against GGKW17: Theorem 1.3 and Remarks 1.6(a) (p. 4), §2.1.3 and Fact
  2.4 (pp. 12–13), Definition 2.10 and the rank-one remark (p. 14), Example 2.13 (p. 15),
  (2.3)–(2.5) and `P_∅ = G` (pp. 15–16), (2.6) (p. 16), §2.3.1, (2.9), Example 2.17, Fact 2.18
  (pp. 16–17), Remark 2.29 (p. 21), Definitions 2.30, 2.31, Remarks 2.32 (p. 22), Definition 2.33,
  the paragraph before Fact 2.34, §2.5.3(1) (p. 23) (GGKW17 lines 151–186, 549–605, 650–673,
  700–811, 999–1099). All hold.
- 3.1, 3.3, 4.3 against GW12: §2.1 with footnote 1 and Definition 2.2 (p. 11), Remark 2.4 and
  Definition 2.6 (p. 12), Theorem 2.9, the uniqueness sentence, Definition 2.10, Remark 2.11
  (p. 13), Lemmas 3.1, 3.3, Corollary 3.4 (p. 14), Theorem 5.13 (p. 28) (GW12 lines 471–625, 1296).
  All hold (N04 for the section number).
- 3.2, 4.1, 4.3 against BPS19 and Tso26: BPS19 §3.1, (3.2), Theorem 3.2 (pp. 7–8), Remarks 3.4,
  3.5 (p. 8), Propositions 4.5 (p. 20) and 4.9 (pp. 21–22), §8.5 and Theorem 8.4 (p. 46), with the
  standing hypothesis "real-algebraic, semisimple, without compact factors" of §8 (BPS19 lines
  301–351, 1037, 1091, 2113–2114, 2249–2266); Tso26 §2.1 (p. 3) and Definition 2.3 (p. 4) (Tso26
  lines 148–171). All hold.
- 4.1, 4.3 against KLP17: Theorem 1.1 and Remark 1.2 on printed pp. 8–9 (KLP17 lines 297–316).
  The locator holds; see C03 for the setting.
- 4.3 against Lab06: §2.0.7, printed pp. 9–10, where the first bundle is contracted (Lab06 lines
  358–379). Holds.
- 5.1, 5.2 against Kha26: §2.1, p. 7 (Kha26 lines 325–333). Holds; the README's nonemptiness clause
  is its own and is said to be.
- 6.1, 7.1, 9.1, 9.2 against GGM09 and BCGGO24: GGM09 Lemma 2.5 (p. 7), §2.5 (p. 8), Definitions
  2.7, 2.8 (p. 9), 2.9 (p. 10), (3.23) and Definition 3.1 (p. 24), Remark 3.2, §3.2, Theorem 3.4,
  Remark 3.5 (p. 25) (GGM09 lines 274–286, 330–339, 363–428, 1079–1130); BCGGO24 Definitions 5.1,
  5.2, Example 5.3 (p. 33), (6.1) (p. 38), Definition 6.1 (p. 39), the moduli set and Remark 6.6
  (p. 40) (BCGGO24 lines 1667–1699, 1946–1978, 2001–2016). All hold.
- 7.1 against SS26: Definition 2.26, p. 17 (SS26 line 795). Holds.
- 9.1, 9.2 against Lan14: Jordan–Hölder filtrations and Theorem 1.1 on printed p. 4 (Lan14 lines
  116–152). Holds.

The author flagged no locator as unverified.

**Supplier citations** (each opened where it is cited; main is the content repository's main
branch; CoarseGeometryOfGroupsDictionary is read at
`packages/CoarseGeometryOfGroupsDictionary/README.md` in its repaired round on the board).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.3, 4.2 | CoarseGeometryOfGroupsDictionary §§4.1, 4.3, 3.2 | yes | yes | hyperbolic groups with a finite generating set; `∂_S G`; bordification with its topology |
| 2.4, 3.3, 5.1, 5.2, 5.4 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2 | yes | yes | cocompact, quotient-cocompact, cobounded; metrically proper |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 3.1 | yes | yes | quasi-isometric embeddings; Gromov hyperbolic spaces |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | `|g|_Q ≤ M·|g|_P` for finite `P` |
| 5.1, 5.2 | CoarseGeometryOfGroupsDictionary §§3.1, 3.2, 3.3 | yes | yes | extended product with the `δ`-inequality; isometries act on `X̄`; slimness Check for `ℍ²`; slim implies hyperbolic for geodesic spaces with `δ ≥ 0` |
| Scope (comparison) | CoarseGeometryOfGroupsDictionary §5.1 | yes | yes | limit set as accumulation points of orbits in `Y`; the rotation example separates it from 5.1 |
| Conventions, 3.1 | RealSemisimpleLieGroups Conventions, §§3.3, 4.2, 4.3, 4.4 | yes | yes | `Q_∅` minimal, `Q_Π = G`; `G = M·G⁰`; open dense cell; `L = Q ∩ Θ(Q)`; `G/Q` compact |
| Conventions, 6.2 | RealSemisimpleLieGroups §4.4 | yes | yes | `P_s = dynamicalParabolic (−s)` |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, its symmetry under `−w₀`, its norm |
| 6.1, Scope | RealSemisimpleLieGroups §§5.4, 5.3 | yes | yes | conjugacy of maximal compact subgroups and the `ℂˣ` control; irreducibility of the isotropy representation |
| Conventions, 3.1, 3.2 | LieGroups Layer 9 (§§9.2, 9.4, 9.5) | yes | yes | `CartanInvolution`, `IwasawaData`, `kakDecomposition`, KAK as SVD for `GL_n(ℝ)` |
| 6.1 | LieGroups §§7.6–7.7 | yes | yes | polar form of the complexification; its algebraic realization |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes, by application | the free proper quotient theorem, applied to right translation by the closed subgroup `P_Θ` |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | real reductive data and their morphisms; `K = G^ℝ ∩ O(N)`, `𝔭 = 𝔤^ℝ ∩ Sym_N`, `G^ℝ = K exp(𝔭)` |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier` in a finite-dimensional inner product space |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | `IsGeodesicallyConvexSet`; convex subsets; the positive definite cone with `‖log(A^{−1/2}BA^{−1/2})‖_F` |
| 7.1 | SchemeAndStackFoundations §§1.15, 1.18, Layer 3 | yes | yes | `IsTorsor` for flat groups locally of finite presentation; `BG` a stack; curves |
| Conventions, 7.1, 7.2 | SchemeAndStackFoundations §1.16 | yes | **no** | contracted product as an algebraic space and `pushforwardTorsor` only: R01 |
| Conventions, 7.2 | SchemeAndStackFoundations §3.3 | yes | yes | `vectorBundleDegree` |
| 9.1 | SchemeAndStackFoundations §1.18 | yes | yes | `StackInGroupoids` for the fppf topology and `StackInGroupoids.Hom`, with `yonedaEquiv`: a family of pairs over `T` is a morphism `h_T → Pairs_L(H, V)`. The gloss "a morphism from `[𝔸¹/𝔾_m]`" names a quotient stack, which that roadmap defines in §1.21 (`actionQuotient`), a section the needs line of 9.1 does not list; the definition itself is the `𝔾_m`-equivariant family and does not depend on it |
| 9.2 | SchemeAndStackFoundations §§1.23, 3.7 | yes | yes | `IsCategoricalModuliSpace`, `IsCoarseModuliSpace`, `IsUniform`; `picardStack` |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | reductive groups; parabolic subgroup schemes of connected reductive groups |
| Scope (comparisons) | FuchsianOrbifoldsPartII §§0.1, 0.2; EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory §6.22b; CountingBundlesAndHallAlgebrasOfCurves §7.3; TopologicalMirrorSymmetryForHitchinSystems §3.1 | yes | yes (§§0.1, 0.2, 3.6 read; the others by heading) | comparisons, not suppliers |

**Supplier order.** The dependency check reports `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`:
no UPWARD or CYCLE line. Every supplier is on main except CoarseGeometryOfGroupsDictionary, which
stands directly before this roadmap in the merge order. No supplier gap is declared and the package
adds nothing to a supplier.

**Duplication audit.** Searched by object in the pinned libraries and in the roadmaps on main and
at the open heads: properly convex, Anosov representation, convex cocompact, flow space, Cartan
projection, singular-value gap, Higgs pair, S-equivalence. No roadmap states properly convex sets,
Anosov representations, convex cocompactness or twisted `(H, V)`-pairs; the hits for "Cartan
projection" and "singular-value gap" are other objects. Tau Ceti's Anosov notions are those of
hyperbolic sets of dynamical systems, and Mathlib's `StrictConvex` is the ambient-space notion
(N03). The narrower objects on main (Fuchsian limit sets and Nielsen cores, the Hitchin stack over
a finite field, slope semistability of canonical Higgs sheaves, degrees of parabolic reductions of
Hitchin triples) are each named in the scope section with the clause in which this roadmap's
general notion differs, and CoarseGeometryOfGroupsDictionary's own consumer list assigns limit
sets of isometric actions on hyperbolic spaces to this roadmap. Ownership was checked against the
open roadmap pull requests through the search of their heads; none of the 29 listed for this
review touches these objects.

Overlap check: read RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces, SurfaceGroupCharacterVarieties; nothing shared (the dictionary `P_s = dynamicalParabolic (−s)` is owned by RealSemisimpleLieGroups §4.4 and cited; real reductive data by SurfaceGroupCharacterVarieties §5.1 and cited).

**Copyright and arrangement.** Wording compared at every locator of the sample and at the
definitions of 4.3 (GW12, Definition 2.10), 8.1 (GGM09, Definition 2.9; BCGGO24, Definition 6.1),
3.3 (GGKW17, §2.1.3) and the route of 5.3 (DGK24, proof of Lemma 3.1): the README's sentences are
its own; what coincides is formulas and three-step arguments that can be written one way. Layers
2.1–2.4 run in the order of BV25's Definitions 3.2–3.12, two pages of a ninety-page article; the
order 2.1 → 2.2 → 2.3 is forced by their *Needs:* lines, and the scope of each section (hulls in
`Ω`, the dual-cone description, exposed faces, the metric-free proof of proper discontinuity) is
not BV25's. The source cited most, GGKW17, orders its reminders flow space, parabolic subgroups,
Cartan projection, flow definition, boundary maps; the README orders them flags, Cartan
projection, flow spaces, Cartan-projection form, boundary maps, flow form, so no run of layers maps
onto its sections. No table, figure or list of a source is reused. I know of no public
formalisation that the Lean declarations resemble.

Source independence: 32 passages compared with 10 sources, none shared; largest share GGKW17, 26 of 134 locators; contents compared with GGKW17 (and BV25 §3.1 for Layer 2): independent.

Research link: Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), KLP17 and Tso26 (2026) state their theorems; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). This rests on the README's Downstream consumers and on the texts read.

## Not verifiable

- The locators in the Downstream consumers section for GLW26, LWW26, KLM24, LR24 and S16 were not
  in the sample and were not opened; GWZ20 §7.1 (p. 42) and Yu23 §3 (p. 13) were checked against
  the tables of contents only.
- KLP17's standing hypotheses on `G` beyond the pages cited were not read; C03 rests on Theorem 1.1
  and Remark 1.2 as printed.
- The sections of EndoscopicTransferAndUnitaryTraceComparison (§§3.7, 3.18a),
  AutomorphicSpectralTheory (§6.22b), CountingBundlesAndHallAlgebrasOfCurves (§7.3) and
  TopologicalMirrorSymmetryForHitchinSystems (§3.1) named in the comparisons were resolved by
  heading, not read through.
- The automatic search of the libraries by docstring returned nothing for any declaration (the
  service timed out); the duplication audit rests on my own searches by object.

Automatic checks set aside as false positives: the report that CoarseGeometryOfGroupsDictionary §4.3 is found nowhere (the roadmap is a board package, directly before this one in the merge order, and its §4.3 is "The boundary of a hyperbolic group"); the report that two instance names of `Matrix.ProjGenLinGroup` occur nowhere (they are generated names of anonymous instances and resolve with `#check` at the pin).

## Source issues

- **Misprint** in BCGGO24 at Definition 6.1, printed p. 39 (arXiv v2): the source says a pair is α-stable when the strict inequality holds for every `s` in the reduced compact subalgebra, which includes `s = 0`, where it reads `0 > 0`; it should be every nonzero such `s` (as in GGM09, Definition 2.9, which excludes the kernel); affects a stated result.

## For the human reviewers

- Scope: three of the main sources are cited as arXiv preprints only (GGM09, DGK24, KLP17; README References, lines 1660–1677); GGM09, the source of Layers 6–8, has no journal reference in the README.
- Scope: for disconnected `H` the stability notions of 8.1 are the roadmap's own extension (GGM09, §2.7, assumes a connected group); the `O(2)` Check at README lines 1325–1329 shows what the extension gives.
- Not tested: locators of five consumer papers (GLW26, LWW26, KLM24, LR24, S16) were not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a1b6be345662fa970e7b5de32718caa27cc343b6", "job": "REV-PKG-HigherTeichmullerTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
