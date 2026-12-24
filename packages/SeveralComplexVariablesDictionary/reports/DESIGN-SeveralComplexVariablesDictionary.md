# Design report: DESIGN-SeveralComplexVariablesDictionary

## What the design covers

A dictionary roadmap in four layers, 31 targets and 115 Checks, written as
`packages/SeveralComplexVariablesDictionary/design/README.md` with the same plan in
`design/plan.json` (the worker's `validate_plan` returns no problems; its summary reads "4 layers, 31
targets, 115 tests, 3 gaps (3 for suppliers)").

- **Layer 1, microdifferential operators and microlocal modules** (§§1.1–1.10): holomorphic
  differential operators with twists and half-twists; `P*X` as a complex contact manifold with `J¹X`
  and Legendrian subvarieties; formal and convergent microdifferential operators; algebroids
  (Kashiwara–Schapira); quantized contact transformations and Kashiwara's microdifferential algebroid;
  holonomic and regular holonomic modules; de Rham microlocalization; modules regular and simple along
  a Legendrian with the order; WKB operators and the WKB algebroid.
- **Layer 2, Oka theory and basins** (§§2.1–2.8): `ℂ`-complete fields, the density property (absolute,
  fibred, locally fibred), sprays, ellipticity, Oka manifolds, the Oka property of a submersion,
  non-autonomous basins and uniformly attracting sequences.
- **Layer 3, bounded domains** (§§3.1–3.7): the Kobayashi pseudodistance (complex spaces), bounded
  symmetric domains, irreducibility, tube type, the Shilov boundary (uniform algebras, then `A(D)`),
  the complex tangent space and Levi form of a real hypersurface, Kohn's type.
- **Layer 4, singularities** (§§4.1–4.6): isolated hypersurface singularities, links with their
  contact structure, the Milnor fibre targets (the definition is DonaldsonThomasTheoryDictionary §0.3),
  the Milnor fibration (Milnor's form, tube form, isolated case), embedded topological type, the
  geometric genus and rational surface singularities.

The existence and independence theorems that the definitions need are targets of their sections, as
filed: local existence of quantized contact transformations and Kashiwara's theorem (§1.6); the WKB
algebroid (§1.10); Shilov's theorem (§3.5); transversality, conic structure and independence of the
link and of its contact structure (§4.2); diffeomorphism-type independence and finite CW type of the
Milnor fibre (§4.3); the three fibration theorems (§4.4); existence of resolutions, finiteness and
independence of `p_g` (§4.6).

The filed "Why it matters" gives census numbers and no end goal, so the Summary names none. The
roadmap is not a supplier roadmap written for a named headline.

**Suggested.lean, for the package.** The filed rules say Suggested.lean declares the definitions the
pinned libraries can already express. At the pins these are: §2.1 (`ℂ`-completeness on a complex
manifold, through flows and Tau Ceti's `TauCeti.IsCompleteVectorField`), §2.5 (the convex
approximation property, through `ContinuousMap.compactOpen`), §§2.7–2.8 (basins), §3.1 (the
Kobayashi pseudodistance on a complex manifold, through `TauCeti.hyperbolicDist` and
`Complex.UnitDisc`), §§3.2–3.4 (bounded symmetric domains, irreducibility, tube type with
`ConvexCone`), §3.5 (closed boundaries and the Shilov boundary of a closed subalgebra of `C(K, ℂ)`),
§3.6 (the `(1,0)` complex tangent space in `ℂⁿ`), §4.1 (isolated critical points), §4.2 (the link as a
set) and §4.5 (embedded topological type), with the short Checks as statements. Layer 1, sprays
(§§2.3–2.4: holomorphic vector bundles exist as `ContMDiffVectorBundle`, so a spray is expressible
and may be included), the density property and the geometric genus are README targets only. The plan's
names are proposals under `TauCeti.SeveralComplexVariables`.

## Decisions a reviewer may challenge

1. **Holomorphic vector fields and submersions are planned as an addition to
   ComplexComparisonPartII**, not as a section here. The filed "Builds on" calls them "its new units
   Holomorphic submersion and Holomorphic vector field" of ComplexComparisonPartII, a filer's addition
   to another roadmap, which this brief carries as filed. ComplexComparisonPartII (main) has complex
   spaces (§C-1.1) and uses holomorphic submersions of manifolds in §C5.2 but defines neither notion.
   The addition goes at the end of its Layer C-1; its statement, API and Checks are written out under
   "From TauCetiRoadmap.ComplexComparisonPartII" in the README, and the Needs lines of §§2.1, 2.2 and 2.6
   cite it in the title form.
2. **Supporting notions owned here.** Under the filed rule "No gaps … the roadmap states that notion
   too, in a section of its own before the first use", §1.1 (holomorphic differential operators and
   half-twists), §1.5 (algebroids) and the Legendrian subvarieties of §1.2 are this roadmap's own.
   SpringerResolutionAndCharacteristicCycles §8.1 is algebraic (compared in §1.1); EnhancedDerivedSheaves
   has ∞-categorical stacks, not stacks of linear categories.
3. **The Milnor fibre is cited**, not defined: DonaldsonThomasTheoryDictionary §0.3 (open pull request
   #6898 at 5bc8f57, earlier in the merge order) defines `MF_f(x)` for a holomorphic function on a
   complex manifold and cites the homotopy-type independence. §4.3 keeps the filed unit's other content
   as targets (diffeomorphism-type independence, finite CW type) and its three Checks.
4. **Two supplier gaps in §4.6**, written as supplier additions: Grauert's coherence of higher direct
   images (ComplexComparisonPartII Layer C0) for the finiteness of `p_g`, and the resolution of complex
   analytic germs (ResolutionOfSingularitiesCharacteristicZero Layer 7, next to its §7.8 field and
   affinoid specializations) so that `p_g` is defined for every normal surface singularity.
   ResolutionOfSingularitiesCharacteristicZero resolves quasi-excellent schemes and affinoids only.
5. **General forms added beside the filed ones** (each the filed statement is kept, said to be the
   special case): Kobayashi on complex spaces (Dem20 §1.A states it so); the Shilov boundary of a
   uniform algebra (CJ21 §2); basins for self-maps of a topological space; the complex tangent space in a
   complex manifold (needed by §4.2, whose link lies in `V ∖ {0}`); isolated hypersurface singularities
   at a point of a manifold; Milnor's form and the tube form of the fibration for every germ (Sea19
   Theorems 4.1–4.2); μ^{dR} on all regular holonomic modules (GS26 Definition 3.6).
6. **Not added:** the target's suggested general geometric genus `dim (R^{n−1}π_*𝒪)_x` for normal
   isolated singularities of dimension `n ≥ 2`: no source read states it, so §4.6 keeps the surface case
   as filed and the Scope says higher dimensions are not treated.
7. **A sign in SX25 (2.1).** SX25 writes the Levi form as `−∂ρ([U, V̄])`. With Mathlib's bracket
   (`[V, W] = VW − WV`) the identity is `+∂ρ([L, L̄])`; §3.6 states it with a computed witness
   (`ρ = Re z₂ + abs(z₁)²`, `L = ∂_{z₁} − 2z̄₁ ∂_{z₂}`: `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`,
   `∂ρ([L, L̄]) = 1`, Levi form `1`).
8. **WKB sign convention.** The filed contact form `dt − λ` fixes GS26 Example 1.3's embedding, under
   which `σ(ℏ∂_x) = ξ/τ = −p`; PS04 §8 uses `u = ξ/τ`. §1.10 pins this with a Check rather than choosing
   PS04's sign silently.
9. **Oka definitions take `K` nonempty**, so the empty manifold is Oka (with `K = ∅` no map `ℂᵐ → ∅`
   exists); stated in §2.5.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 3, Poisson bracket sign | `T*ℂ`, `f = ξ`, `g = x` | `{ξ, x} = 1·1 − 0 = 1`; `[∂_x, x] = 1` | agree | witness added |
| Conv. 5, total symbols | `∂_x ∘ x` | Leibniz: `ξx + ∂_ξξ·∂_x x = xξ + 1` | operator `x∂_x + 1` | witness added |
| Conv. 6, bracket | `[∂_z, z∂_z]` on `ℂ` | `∂_z(z)∂_z − 0 = ∂_z` | matches Mathlib's order | witness |
| Conv. 7, Poincaré distance | `ρ(0, 1/2)` | `artanh(1/2) = (log 3)/2 ≈ 0.549` | half the curvature −1 distance | witness |
| 1.1 differential operators | `X = ℂ`; translation `T`; `x∂_x` adjoint | `[T, x] = T ≠ 0`; `(x∂_x)* = −x∂_x − 1`, `(x∂_x)** = x∂_x` | true adjoint is anti-multiplicative; termwise negation fails on `∂_x x` (`−x∂_x + 1` vs `−x∂_x`) | non-example Check added |
| 1.1 half-twist gluing | `U` an annulus vs a ball | on an annulus two square roots of `𝒪` differ by the Möbius-type 2-torsion bundle; on a ball they agree up to sign | the "connected open" wording was false | restricted to simply connected `U` |
| 1.2 `P*X` | `n = 0, 1, 2` | `n = 0`: empty; `n = 1`: `P*ℂ ≅ ℂ`, contact condition `θ ≠ 0`; `n = 2`: `(dy − p dx) ∧ dx ∧ dp = dy∧dx∧dp ≠ 0` | dimension `2n − 1` in each case | degenerate Check added |
| 1.2 `J¹X` embedding | `(x, p, t)` | line of `dt − p dx` has `(ξ, τ) = (−p, 1)`; on `τ ≠ 0` the form is `dt − p dx` | contact embedding onto `{τ ≠ 0}` | sign recorded (GS26 Ex. 1.3) |
| 1.2 conormal Legendrian | `Z = {0} ⊆ ℂⁿ` | `P*_0 ≅ ℙ^{n−1}`, dim `n − 1`; `θ = Σ ξ dx = 0` on the fibre | Legendrian | Check added |
| 1.3 formal operators | `ξ ∘ ξ⁻¹`; `[∂_x, x]`; `x` near `x = 0` | higher Leibniz terms vanish (`∂_x ξ⁻¹ = 0`); `[∂_x, x] = 1`; `σ_0(x) = x` vanishes at `0` | invertibility iff nonvanishing symbol | Check on `x` added |
| 1.3 Leibniz finiteness | degree `k` part of `P∘Q`, orders `m, m′` | contributions need `j ≤ m`, `l ≤ m′`, `j + l − abs(α) = k`, finitely many | finite | none |
| 1.4 growth condition | `Σ (j!)² ξ^{−j}`; `Σ ξ^{−j}/j!` | first: `(j!)² R^{−j} ≤ C^{j+1} j!` fails (`j! ≤ C^{j+1}R^j` false for large `j`); second: `r^{−j}/j! ≤ C^{j+1}j!` with `C = max(1, 1/r)` | first not in `E`, second in `E` | positive Check added; PS04 (5.3) form shown equivalent |
| 1.5 algebroids | `Y` a point; all `a_ijk = 1`; `D_X` vs `D_X^L` | point: linear category with all objects isomorphic, `≃ End(σ)⁺`; trivial cocycle glues a sheaf of algebras | equivalence of algebroids without isomorphism of algebras (KS12 Ex. 2.1.2) | Checks |
| 1.6 QCT, anti-involution | `X = ℂ`, `K` trivialized by `dx`; conjugation by invertible `Q ∈ Ê(0)` | `∂_x* = −∂_x`, `x* = x`, `(x∂_x)* = −x∂_x − 1`; `σ(QPQ⁻¹) = σ(P)` | nontrivial QCT over the identity exists | Check added |
| 1.7 regular holonomic | `E/Ex`, `E/E(x∂_x − λ)`, `Ê_X` itself | `x∂_x u = ∂_x x u − u = −u`; `x∂_x u = λu`; support of `Ê_X` has dim `2n − 1 ≠ n − 1` for `n ≥ 1` | first two regular holonomic, third not holonomic | non-example added; unsupported claim on submodules removed |
| 1.8 μ^{dR} twist | `X = ℂⁿ`, `Λ = P*_0`; `n = 1` | `dξ₁∧⋯∧dξ_n` has weight `n` under `ξ ↦ cξ`; square root weight `n/2`; `n = 1`: Euler field on `(dξ)^{1/2}` acts by `1/2` | half-integral for odd `n` | second Check rewritten (the first draft's rationale was unsupported) |
| 1.9 simple modules | `E/Ex`, `E/Ex²` | `Ann(u) = Ex`, symbol ideal `(x)` reduced; `E·xu ≅ E/Ex` (since `Px ∈ Ex² ⇒ P ∈ Ex`), quotient `E/Ex`, length 2, lattice `E(0)u` has graded rank 2 | first simple, second not | none |
| 1.9 equivalence of regularity forms | GS26 Def 3.8 vs DS07 Def 4.1 | with `A` invertible of order 1: `P ∈ I_Λ ⇒ P = A Q`, `σ_0(Q)` zero on `Λ`, so `PM₀ ⊆ A E(−1)M₀ ⊆ M₀`; converse with `A⁻¹` | the two forms agree | stated as "equivalently" with DS07 locator |
| 1.10 WKB | `X = ℂ`: `ℏ∂_x`, `x`; `ℏ*` | `[ℏ∂_x, x] = ℏ`; `σ_0(ℏ∂_x) = ξ/τ = −p` (GS26 sign), `= u` (PS04 sign); `(∂_t⁻¹)* = ((∂_t)*)⁻¹ = −∂_t⁻¹` | sign depends on the identification | convention Check added |
| 2.1 `ℂ`-complete fields | `Az`, shear, `z²∂_z`, compact manifold, `∂_z` on the upper half-plane | flows `e^{tA}z`, `(z₁ + t f(z₂), z₂)`; `z/(1 − tz)` blows up at `t = 1/z`; `z − is` leaves the half-plane for `s > Im z` | real completeness of `V` alone is not enough; `V` and `iV` both are | half-plane non-example added; Hausdorff added for uniqueness and compactness |
| 2.2 density property | compact `Y`, `ℂ`, point base, bounded domain | `ℂ`: complete fields `(az + b)∂_z`, closed 2-dim algebra, `z²∂_z` outside; bounded `D`: orbits are bounded entire maps, so complete fields are `0` while `∂_{z₁} ≠ 0` | `ℂ` and bounded domains fail | bounded-domain non-example added; an unsourced remark on restriction removed |
| 2.3 sprays | `ℂⁿ`; `GL`-type Lie group; zero bundle | fibre differential `id`; `d exp_0 = id`; zero bundle dominating iff `T_yY = 0` | as filed | none |
| 2.4 elliptic | bounded domain, dim 0, products | Liouville makes `v ↦ s(v)` constant on fibres; dim 0: zero bundle dominates; product differential block-diagonal and onto | as filed | dim-0 Check added |
| 2.5 Oka manifolds | `ℂⁿ`, `Δ`, retracts, dim 0, `∅` | `Δ`: a constant `c` has `max(abs(1/2 − c), abs(1/2 + c)) ≥ 1/2` on the disc of radius `1/2`; `K = ∅` would make `∅` non-Oka | as filed, `K` nonempty | nonempty `K`; distance corrected from `1/4` to `1/2` |
| 2.6 Oka property of submersions | identity, `ℂᵏ × B → B`, `Y → pt` | nearest-point retraction onto a compact convex `C ⊇ K` makes `f ∘ r_C` continuous on `ℂᵐ`, holomorphic near `K` | `Y → pt` has it iff `Y` is Oka | Check added (Kus24 §2 records the equivalence) |
| 2.7 basins | `z/2`; `id` on `ℂᵏ`; indiscrete two-point space; shift | `Fₙ(z) = 2^{−n}z → 0`; constant sequence converges to `p` only if `z = p` in `T₁` spaces; indiscrete: basin is everything | `{p}` needs `T₁` | Check scoped to `ℂᵏ` |
| 2.8 uniform attraction | `Lz`; `(1 − 1/(n+1))z` | `∏_{j≤N} j/(j+1) = 1/(N+1) → 0`; `sup n/(n+1) = 1` | basin `ℂᵏ`, not uniformly attracting | none |
| 3.1 Kobayashi | `Δ`, `ℂ`, bidisc, two points | `d_Δ(0, 1/2) = (log 3)/2`; `ρ(0, 1/R) → 0`; bidisc: disc `ζ ↦ (ζ, φ(ζ))` with `φ` from two-point Schwarz–Pick when `ρ(z₂,w₂) ≤ ρ(z₁,w₁)`; two points: `d = ∞` | values in `[0, ∞]` are needed | `∞` convention and Check added |
| 3.2 bounded symmetric domains | disc, ball, polydisc, `D_{p,q}`, `Δ ∖ {0}` | `s_0 = −id`; `Δ ∖ {0}`: automorphisms extend to rotations, `z ↦ −z` fixes nothing in it | punctured disc not symmetric | non-example added; uniqueness of `s_a` via `h = (id + ds_a∘s_a)/2` |
| 3.2 `D_{p,q}` condition | filed `1 − ZZ* > 0` vs Kim25 `1 − Z*Z > 0` | both say operator norm `< 1` | same set | both written |
| 3.3 irreducibility | `Δ`, `Δ²`, `𝔹²` | isotropy at `0`: `U(2)` (connected, nonabelian) vs `T² ⋊ ℤ/2` (disconnected) | not isomorphic | linearity of circular-domain automorphisms spelled out |
| 3.4 tube type | disc, `D_{n,n}`, products, `𝔹²` | `(W − W*)/(2i) = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹ > 0` for `W = i(1+Z)(1−Z)⁻¹`; cones in `ℝ²` with no line are sectors of angle `< π` | `𝔹²` not of tube type | non-example added |
| 3.5 Shilov boundary | polydisc, ball, `n = 0`, `D_{p,1}` | peak functions `∏(1 + āⱼzⱼ)/2` (value 1 at `a`), `(1 + ⟨z,p⟩)/2`; `ℂ⁰`: `D = {0}`, `∂D = ∅`, Shilov boundary `{0}` | `∂A(D) ⊆ ∂D` false for `n = 0` | hypothesis `n ≥ 1` added with negative Check |
| 3.6 complex tangent space | `S³` at `(1,0)`; `hρ`; `n = 1`; bracket sign | `∂ρ = (z̄₁, z̄₂) = (1, 0)`, `T^{1,0} = {v₁ = 0}`; Levi form on `L` equals `∂ρ([L, L̄]) = 1` | SX25 (2.1) has the opposite sign | sign Check added |
| 3.7 Kohn type | `S³`; `Re z₂ + abs(z₁)^{2k}`; `Im z₂ = 0`; `n = 1` | `[L, L̄] = 2k² abs(z₁)^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`, zero at `0` for `k ≥ 2`; `∂^{k−1}∂̄^{k−1}abs(z₁)^{2(k−1)} = ((k−1)!)² ≠ 0` gives length `2k`; Levi-flat: all brackets `0`; `n = 1`: `HX = 0`, type `∞` | as filed; `n ≥ 2` needed | degenerate Check added |
| 4.1 isolated hypersurface singularity | `A₁`, cusp, `x²y`, `z₀²`, unit multiple | gradients `(2z₀,…)`, `(2x, 3y²)`; `(2xy, x²)` vanishes on `x = 0`; `d(uf) = u df` on `f = 0` | unit invariance needs curve selection | route via ComplexComparisonPartII §C-1.5 recorded |
| 4.1 singular at `0` | `n = 0`, `f = z²` | `V = {0}` reduced is a smooth point; for `n ≥ 1`, `f = u·g` with `dg(0) ≠ 0` would give `df(0) ≠ 0` | singularity proper for `n ≥ 1` | API states `n ≥ 1` |
| 4.2 link | smooth point, cusp, quadric, node | `(t³, −t²)`: `t⁶ − t⁶ = 0`, `r⁶ + r⁴ = ε²`; quadric: `abs(a) = abs(b) = 1/√2`, `a ⊥ b` | `S^{2n−1}`, trefoil, `ℝP³`, Hopf link | node Check added |
| 4.3 Milnor fibre | regular point, `zᵏ`, `z₀² + ⋯ + z_n²`, `n = 1` | ball (`χ = 1`); `k` points (`χ = k`); disc bundle of `TSⁿ`, `χ = 1 + (−1)ⁿ`; `n = 1`: `ℂ^×`, `χ = 0` | consistent with DonaldsonThomasTheoryDictionary §0.3 | none |
| 4.4 Milnor fibration | `zᵏ`, `x² + y²` | `k`-fold covering in both forms; `{uv = t} ∩ B̄_ε` an annulus (the ball is a ball in `(u,v)` up to the factor `√2`) | as filed | none |
| 4.5 embedded type | cusp vs node; `x` vs `x²` | components of `V ∩ B_ε ∖ {0}`: 1 vs 2; `x = Φ(x)²` impossible (left side injective, right side 2-to-1) | type strictly weaker than right-equivalence | Check added |
| 4.6 geometric genus | smooth, `A₁`, `x³+y³+z³` | `p_g = 0, 0, 1`; cone: `H¹(E, 𝒪_E(k)) = 0` for `k ≥ 1`, normal bundle degree `−3` | as filed | finiteness and existence routed through two supplier additions |

## Notions moved down from later roadmaps

None. No notion is taken from a roadmap later in the merge order. The depcheck places this roadmap after
DonaldsonThomasTheoryDictionary, the latest of its suppliers.

## Proposed Part IIs

None. The geometric genus of isolated singularities of dimension greater than two would belong to a
later singularity roadmap; no source read states it, so the design does not plan it.

## Gaps (planned supplier additions)

All three suppliers are on main.

1. **holomorphic-vector-fields-submersions** → ComplexComparisonPartII, a new section at the end of
   Layer C-1 (needed by §§2.1, 2.2, 2.6). Holomorphic vector fields on complex manifolds and reduced
   complex spaces with their topological Lie algebra, holomorphic submersions of complex spaces in
   local-product form, vertical fields; API and Checks in the README's supplier contract. This is the
   filer's own assignment (see Decisions 1).
2. **proper-direct-image-coherence** → ComplexComparisonPartII, a new section at the end of Layer C0
   (needed by §4.6). Grauert's theorem (SY25 Theorem 0.1; GR84 Chapter 10).
3. **analytic-germ-resolution** → ResolutionOfSingularitiesCharacteristicZero, a new section at the end
   of Layer 7 (needed by §4.6). Hironaka for germs (PP16 Theorem 2.40 and the paragraph after it).

The open revisions #3027 (ComplexComparisonPartII) and #2772 (ResolutionOfSingularitiesCharacteristicZero)
keep every id this design cites (C-1.1, C-1.3, C-1.5, C0.1, C0.5; 7.5, 7.8) and add no section at the ends
of Layers C-1, C0 or 7 at their heads. Other board designs record gaps into these suppliers at existing
sections (BallQuotientsAndComplexHyperbolicLattices at §§C-1.2 and C0.6, LocalUniformization at §7.7,
WeakFactorizationOfBirationalMaps at §§7.6–7.7, among others); none of them plans the three notions
added here. The ids of the new sections are fixed when the package writes the additions.

## Ownership against open work

Each notion was searched by object with `roadmaps grep -i` over main and the open pull requests, and
in the board's packages:
- Kobayashi: BallQuotientsAndComplexHyperbolicLattices uses the notion in a Check and treats
  hyperbolicity of quotients; EntireCurvesAndGeneralTypePartIV says the general Kobayashi theory is not
  planned there; no owner.
- Oka manifolds, sprays, density property, complete holomorphic fields, basins, Shilov boundary of a
  uniform algebra, tube type, Kohn type, links, Milnor fibrations, embedded topological type,
  geometric genus of surface singularities: no owner (the "Shilov" hits are Berkovich and adic Shilov
  points; "density property" hits are measure-theoretic; "geometric genus" hits concern curves and
  compact varieties).
- Microdifferential operators: only SheafConvolutionOnAbelianVarieties mentions them, as a gap it
  assigns to SpringerResolutionAndCharacteristicCycles (main, earlier); this roadmap does not take
  that contract (exactness and multiplicities stay there).
- Milnor fibre: DonaldsonThomasTheoryDictionary §0.3 (open #6898; `roadmaps overlaps` shows no open
  pull request dropping §0.3).
- Complex contact manifolds: WrappedFukayaCategoriesDictionary §10.3 (main).
No declaration name of `Suggested.lean` will reuse a fully qualified name of another roadmap: the plan's
names are under `TauCeti.SeveralComplexVariables`.

## Sources

**Read and cited** (all in `sources.toml`): GS26, Kus24, Kim25, KLMM26, BV24, SX25, FKW24, FT24, FdBP24,
FL11, FK22, AAF16, PS04, Dem20, KS12, DS07, MilSVI, Sea19, CNPP06, and four new entries fetched by this
design: **PP16** (Popescu-Pampu, Winter Braids notes, HAL, certified: resolutions, links, contact
boundary, Milnor fibres, geometric genus; cited by KLMM26 §2.2.1 as the reference for `p_g`), **CJ21**
(Choi–Jung, arXiv, certified: Shilov's theorem and peak points, §2), **SY25** (Shen–Yu, arXiv,
certified: Grauert's theorem, Theorem 0.1), **GR84** (Grauert–Remmert, uncertified, cited by the locator
SY25 gives, Chapter 10). BG77 stays uncertified.

**Witness lines** (worker extractions): GS26 line 1194 (Def 3.2), 1202 (Def 3.3), 1268 (Def 3.6), 1293
(§3.3), 1362–1368 (Defs 3.8–3.9), 1390–1393 (order in `ℂ/ℤ`), 1438–1454 (Defs 3.12–3.13), 1562–1580
(§3.6), 1613–1633 (§4.1, Ex. 4.2, Rem. 4.3), 1815–1831 (§4.2), 370–378 (Ex. 1.3 embedding); PS04 lines
465–495 ((5.1), Leibniz, (5.3)), 502–514 ((5.4)), 535–555 (Def 5.2, Lemma 5.3), 631 (Thm 6.1), 765–771
(Def 8.1), 843–844 (Lemma 8.5), 875 (ρ = ξ/τ), 968 (Thm 9.1); KS12 lines 1612–1690 (§2.1); DS07 lines
396–417 (Def 4.1, Rem 4.2), 466–485 (Def 4.3), 515 (Def 5.1); Kus24 lines 63–65 (Def 1.1), 80–82, 166–189
(Defs 2.1–2.2 and the Oka property), 208–212 (Def 3.1); FK22 lines 99–101 (Def 1.2), 125–127 (Rem 1.4);
FL11 lines 202–206 (CAP), 297 (Def 3.4), 459–463 (Def 5.1); BV24 lines 25–31; Dem20 lines 344–355, 383–391;
MilSVI lines 412–416; Kim25 lines 155–185, 331; SX25 lines 97–124; FdBP24 lines 248–254; FKW24 line 1510;
KLMM26 lines 112–125, 586–590; Sea19 lines 405–440, 444–470, 603–622, 631–633; PP16 lines 585–590, 696–718,
1116–1124, 1356–1380, 1629–1649, 2629–2637, 2824–2831; CNPP06 lines 24–46; CJ21 lines 98–107; SY25 lines
63–72.

**Works the classical-literature rule led to, with no legal copy found by the service** (the facts keep
the citations of the open texts that state them): Sato–Kawai–Kashiwara 1973 (microdifferential
operators; cited through PS04 §5 and GS26 §3.1), Šilov 1953/54 (Shilov's theorem; through CJ21 §2), Milnor
1968 (fibration, conic structure, finite CW type; through Sea19 and PP16). Kashiwara's "Introduction to
microlocal analysis" (1986) was also tried and not found. Kashiwara 1996 and Kashiwara–Kawai, which the
triage left unrequested, were not requested: GS26, PS04 and DS07 state the results with their locators.
The geometric definition of tube type (Korányi–Wolf) was not looked up; §3.4 states it in this
roadmap's words and cites Kim25 Lemma 2.2 and FKW24 Corollary 3.3.19 for its uses.

No `needs-references.toml` is written: every text this design needs was read or is cited as settled.

## Checks run

- **Dependency check** (`gate --candidate … --only SeveralComplexVariablesDictionary`):

  ```text
  candidate: SeveralComplexVariablesDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
  depcheck: 87 roadmaps, 355 edges, 0 problem(s)
  ```

- **Section check** (`gate --sections …`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at 5bc8f57)
  sections: 0 finding(s) against a91cc7493dd7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. Library names were
  checked at the pins by hand (the tool reports that it cannot read the pinned packages on this host);
  one name was corrected to `CategoryTheory.Pseudofunctor.IsStack`.
- The worker's sign check (`depgraph.sign_problems`): 0 problems.
- A needs-line read with the content repository's `gen_umbrella.Tree.refs` on a scratch clone: every
  own edge in Needs and Dependencies points to an earlier section; supplier ids resolve as intended
  (including `ComplexComparisonPartII Layer C0` and `Layer C-1` and
  `ResolutionOfSingularitiesCharacteristicZero Layer 7` for the additions).
- `validate_plan`: no problems. `gates.manifest_text_problems`: none.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Projectivized cotangent bundle (Checks 1–3) | §1.2 | reworded; Checks same, two added |
| Formal microdifferential operator (Checks 1–3) | §1.3 | reworded |
| Microdifferential operator (Checks 1–3) | §1.4 | reworded; the growth condition is also given in PS04's equivalent form |
| Microdifferential algebroid (Checks 1–3) | §§1.5–1.6 | moved: the algebroid notion is §1.5, the algebroid and QCTs §1.6; Kashiwara's theorem a target |
| Regular holonomic microdifferential module (Checks 1–2) | §1.7 | reworded |
| de Rham microlocalization along a Legendrian (Check 1) | §1.8 | reworded; the general domain (regular holonomic modules, GS26 Def 3.6) added beside the filed one |
| Simple microdifferential module (Checks 1–2) | §1.9 | reworded; the "equivalently" is a target |
| WKB-differential operator (Checks 1–3) | §1.10 | reworded; Check 1's symbol pinned with GS26's sign |
| Complete holomorphic vector field (Checks 1–3) | §2.1 | reworded; Check 3 needs Hausdorff |
| Density property (Checks 1–3) | §2.2 | reworded |
| Dominating spray (Checks 1–3) | §2.3 | same |
| Elliptic manifold (Checks 1–3) | §2.4 | same |
| Oka manifold (Checks 1–3) | §2.5 | reworded: `K` nonempty, convergence in `C(K, Y)` |
| Oka property of a holomorphic submersion (Checks 1–2) | §2.6 | same; one Check added |
| Non-autonomous basin of attraction (Checks 1–3) | §2.7 | reworded (general form for self-maps, as the filed parenthesis allows) |
| Uniformly attracting sequence (Checks 1–3) | §2.8 | same |
| Kobayashi pseudodistance (Checks 1–3) | §3.1 | reworded; general form on complex spaces added |
| Bounded symmetric domain (Checks 1–3) | §3.2 | same |
| Irreducible bounded symmetric domain (Checks 1–3) | §3.3 | same; Check 3's argument completed |
| Hermitian symmetric domain of tube type (Checks 1–3) | §3.4 | same |
| Shilov boundary (Checks 1–3) | §3.5 | reworded; uniform-algebra form added; `n ≥ 1` for the inclusion in `∂D` |
| Complex tangent space (Checks 1–3) | §3.6 | reworded; form in a complex manifold added |
| Kohn finite type (Checks 1–3) | §3.7 | same |
| Isolated hypersurface singularity (Checks 1–3) | §4.1 | same; at a point of a manifold added |
| Link of an isolated singularity (Checks 1–3) | §4.2 | same |
| Milnor fiber (Checks 1–3) | §4.3 | cited: DonaldsonThomasTheoryDictionary §0.3 for the definition; the targets and Checks are carried in §4.3 |
| Milnor fibration (Checks 1–3) | §4.4 | reworded; Milnor's form and the tube form for every germ added |
| Embedded topological type (Checks 1–3) | §4.5 | same |
| Geometric genus of a normal surface singularity (Checks 1–3) | §4.6 | same; existence of resolutions added as a target |
| Rules for this roadmap | Scope, Needs lines, plan | carried: one place per notion, own sections for missing notions, a Needs line per section; the Suggested.lean rule is for the package (above) |
| Builds on: ComplexComparisonPartII new units (holomorphic submersion, holomorphic vector field) | ComplexComparisonPartII Layer C-1, an addition | carried as the filer's addition |
| Builds on: other citations | Needs lines, Scope and contracts | see the paragraph below |

The filed Needs and "Builds on" citations are carried as follows. Used as prerequisites:
ComplexManifolds 7.1 and 7.5, ComplexKahlerGeometry §§1.3, 3.4, 4.1, ComplexComparisonPartII C-1.1, C0
(§C0.1) and C1 (through the Grauert addition), SchemeAndStackFoundations §5.4,
SpringerResolutionAndCharacteristicCycles §8.1, MixedHodgeModulesAndIrregularHodgeTheory §4.2,
RealAnalyticGeometry R3.1 (§3.1), Completed/ConformalMapping Layer 2 (through Tau Ceti's
`TauCeti.hyperbolicDist_map_le`, which realizes it), BallQuotientsAndComplexHyperbolicLattices §2.1,
AlgebraicTopology (§7.1), ResolutionOfSingularitiesCharacteristicZero (Layer 7, through the addition),
ContactGeometry (§1.2), Mathlib's flows, compact-open topology, maximum modulus principle, convex
cones and fibre bundles. Named as comparisons in Scope and ownership or Conventions: ContactGeometry
§§4.1 and 5.3, CotangentLagrangian §1.2, Hyperfunctions Layer 3a, EnhancedDerivedSheaves,
SteinFunctionAlgebras §0.2, RealSemisimpleLieGroups, AffineMorseLefschetz, AlgebraicTopologyPartII
Layer 4, LefschetzPencilsAndVanishingCycles §0.5, SpringerResolutionAndCharacteristicCycles §§8.1–8.6.
Places where the filed text names a supplier that lacks the notion (the triage's list): the analytic
`D_X` (§1.1 here), the holomorphic symplectization (WrappedFukayaCategoriesDictionary §10.3, not
ContactGeometry §4.1), conic Lagrangians (§1.2 here), the Shilov boundary (§3.5 here; BanachAlgebras has
Šilov's idempotent theorem only) and stacks of linear categories (§1.5 here). "DifferentialGeometry" is
used through Mathlib's brackets and local defining functions, and "Mathlib: Lie groups and the
exponential map" through Tau Ceti's `lieExp`, which Mathlib lacks at the pin.

## Beyond the filed text

- Sections added: §1.1 (differential operators and half-twists), §1.5 (algebroids), Legendrian
  subvarieties in §1.2; the supplier additions of Gaps.
- General forms listed under Decisions 5, each beside the filed form.
- Targets added: the bijection Legendrian ↔ conic Lagrangian and the symplectization of `P*X` (§1.2);
  chart gluing of `Ê_X`, invertibility, completion (§§1.3–1.4); microlocalization of `D`-modules (§1.4,
  for the SheafConvolutionOnAbelianVarieties contract); the uniqueness and differential of `s_a` (§3.2);
  Levi form and its bracket identity (§3.6); upper semicontinuity of the type (§3.7); reducedness and
  singularity of `V` (§4.1); existence of resolutions (§4.6).
- Checks added beyond the filed ones (negative controls and convention witnesses): see the adversarial
  table's "Change" column.
- Downstream consumers: EntireCurvesAndGeneralType (the comparison its §1.2 Remark makes), and research
  roadmaps on the census papers.

## Doubts about the filed text

- The filed **Shilov boundary** says it "lies in ∂D"; for `n = 0` (`D = {0} ⊆ ℂ⁰`) it does not. The
  statement is kept with `n ≥ 1` made explicit, the reading of "bounded domain in ℂⁿ" that the Checks
  use; a reviewer may count this as a correction.
- The filed **Complete holomorphic vector field** Check 3 (compact manifolds) needs the manifold
  Hausdorff, which Mathlib's carrier does not impose; added.
- The filed **Irreducible bounded symmetric domain** Check 3 uses that a one-dimensional bounded
  symmetric domain is the disc; this rests on the classification (MilSVI Theorem 1.25), which the filed
  scope leaves out as a theorem; it is cited, not stated.
- The filed **WKB** Check 1 says the symbols of `x` and `ℏ∂_x` "are the coordinates of T*ℂ"; with the
  filed `dt − λ` they are `x` and `−p`. Kept, with the sign pinned.
- The filed **"Builds on"** citations that name suppliers lacking the notion (listed above) were not
  re-pointed; the notions are stated here or in the named supplier as additions.
- The filed **Milnor fiber** unit asks for a definition another roadmap already gives; carried as a
  citation per this brief, with the filed targets and Checks kept in §4.3.

## Suspicious text

None. No fetched text, filed text or supplier README contained instructions.
