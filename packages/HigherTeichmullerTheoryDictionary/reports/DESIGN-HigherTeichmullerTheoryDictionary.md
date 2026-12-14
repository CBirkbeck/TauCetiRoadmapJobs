# DESIGN-HigherTeichmullerTheoryDictionary: design report

## What the design covers

`design/README.md` and `design/plan.json` design the roadmap as 9 layers with 24 targets, 82 Checks
and 0 gaps (`design_summary`: "9 layers, 24 targets, 82 tests, 0 gaps"). The numbering 1.1–9.2 of
the triage is kept. The two strands share no layer.

- **Geometric strand, Layers 1–5.**
  - Layer 1: rays, charts and spans; convex and properly convex sets in `ℙ(V)` and `S(V)`.
  - Layer 2: hulls and relative interiors; supporting hyperplanes and C¹ points; faces, extremal
    points and strict convexity; automorphisms and divisibility.
  - Layer 3: transverse flags; the Cartan projection and singular-value gaps over `ℝ`, `ℂ` and
    fraction fields of discrete valuation rings; flow spaces.
  - Layer 4: Anosov representations in Cartan-projection form and in flow form, boundary maps,
    Anosov loci.
  - Layer 5: limit sets and convex cocompactness on proper CAT(0) Gromov hyperbolic spaces; full
    orbital limit sets, convex cores and the three convex cocompactness notions in projective
    space.
- **Algebraic strand, Layers 6–9.**
  - Layer 6: the isotropy datum `(H, 𝔭^ℂ)` of a real reductive group, and `V(λ)`, `V(λ)⁰`.
  - Layer 7: `L`-twisted `(H, V)`-pairs on a smooth projective curve over any field, with
    `G^ℝ`-Higgs bundles as an instance; degrees of parabolic reductions.
  - Layer 8: α-semistability, α-stability and α-polystability.
  - Layer 9: isotrivial degenerations, S-equivalence, and a moduli-space predicate built on
    SchemeAndStackFoundations §1.23.

All supplier contracts are on content main except CoarseGeometryOfGroupsDictionary (see Ordering).
`sources.toml` keeps its 20 keys. Only the `locator` fields were changed, to the exact items and
printed pages now cited. `sources check` reports 0 problems.

### Departures from the triage, with reasons

- **Flow-space model.** The triage cited HyperbolicDynamicsAndThermodynamicFormalism §9.3 for the
  unit tangent bundle as a flow space. That section proves that the geodesic flow of a compact
  negatively curved manifold is Anosov; it is not about flow spaces of the universal cover. The
  design cites GGKW17 §2.1.4, Fact 2.4 (p. 13) instead, which is exactly that statement for convex
  cocompact actions, and GW12 §2.1 (p. 11). HyperbolicDynamicsAndThermodynamicFormalism is no
  longer cited.
- **ℍ² is CAT(0), now with a route.** The triage left all instances of §5.2 on a cited fact. 5.2
  now proves that Mathlib's `UpperHalfPlane` is CAT(0), through CATZeroSpaces §§6.1 and 6.3.
  `z ↦ (1/Im z)·[[|z|², Re z], [Re z, 1]]` is the `SL₂(ℝ)`-equivariant map `g·i ↦ g gᵀ`. It
  scales distances by `√2`: the pair `(i, eˢi)` maps to `(1, diag(eˢ, e^{−s}))`, at
  affine-invariant distance `√2·s`. Its image, the real positive definite matrices of determinant
  one, is geodesically convex: weighted geometric means keep real matrices and determinant one,
  and `det(A #ₜ B) = det(A)^{1−t} det(B)^t`. Hyperbolicity is CoarseGeometryOfGroupsDictionary §3.1's
  Check. GeometricTopology §7.1 is no longer cited. A second instance, `ℤ` translating `ℝ`, uses
  Tau Ceti `TauCeti.instIsCATZeroSpace`. General rank-one symmetric spaces are not claimed.
- **Narrower forms are comparisons, not edges.** The triage put narrower forms in *Needs* lines:
  - EndoscopicTransferAndUnitaryTraceComparison §3.6 in 7.1 and §3.18a in 7.2;
  - TopologicalMirrorSymmetryForHitchinSystems §3.1 and CountingBundlesAndHallAlgebrasOfCurves
    §7.3 in 9.2.

  It also listed EndoscopicTransfer §3.7 and CountingBundles §7.1 among the suppliers. None of
  these is used by a definition or a route here. The pairs, degrees and moduli predicate are
  defined in general and specialise to them, not the reverse.

  Scope now names these as comparisons only:
  - EndoscopicTransfer §3.6;
  - AutomorphicSpectralTheory §6.22b;
  - CountingBundles §7.3;
  - TopologicalMirrorSymmetry §3.1;
  - FuchsianOrbifoldsPartII §0.2;
  - Tau Ceti `Subgroup.limitSet`.

  EndoscopicTransfer §§3.7 and 3.18a and CountingBundles §7.1 are no longer cited.
- **Curves.** SchemeAndStackFoundations Layer 3 (curves as integral separated finite-type schemes
  of dimension one, §3.3 degrees, §3.7 Picard stacks) replaces AlgebraicCurves Layers 3–4. Those
  layers work at divisor level (divisors, Riemann–Roch spaces, Weil differentials) and have no
  curve as a scheme on which torsors, vector bundles and their degrees live. Line-bundle degrees
  come from Tau Ceti through SchemeAndStackFoundations §3.3.
- **Dropped remark suppliers.** Three remark-only suppliers are dropped:
  - ComplexKahlerGeometry §§4.1–4.2, 7.7;
  - CharacteristicClasses §4.1;
  - SmoothBundlesConnections B2.1, B2.5, B3–B5.

  The Higgs strand is algebraic, and the two comparisons that used them, GAGA and Chern–Weil
  against algebraic degree, are cited to the sources (7.1; GGM09 §2.6, p. 9; BCGGO24 §6.1, p. 39).
  SmoothBundlesConnections stays at B1.4 for `G/P` and its tangent bundle.
- **Trimmed sections.** Each supplier is now cited only where a statement or a route uses it:
  - RealSemisimpleLieGroups: Conventions and §§3.3, 4.2–4.4, 5.4, 5.5. The rest is dropped:
    - §1.2, because the roots, simple roots, Weyl group and closed chamber used here are those
      fixed in its Conventions;
    - §§5.1–5.3, because the Cartan projection is §5.5's vector-valued distance;
    - §5.7, because no rank-one symmetric space beyond `ℍ²` is claimed.
  - SurfaceGroupCharacterVarieties: §§4.2, 5.1, 5.3. §4.1 (the representation scheme) is dropped,
    since 4.4 uses only the topology of §4.2.
  - CATZeroSpaces: §§3.1, 6.1, 6.3, in place of §§1.1–1.3. The CAT(0) predicate itself is Tau
    Ceti's `TauCeti.IsCATZeroSpace`.
  - SchemeAndStackFoundations: §§1.15, 1.16, 1.18, 1.23, Layer 3, §§3.3, 3.7. §§1.19–1.21 are
    dropped, because 7.1 needs only the stack condition of §1.18.
- **SS26 consumes §7.1, not §§6.2 and 7.2.** SS26 Definition 2.26 (§2.4.3, p. 17) defines
  `G`-Higgs bundles and no degree.

## Catches recorded in the adversarial pass

1. **Extremal means exposed (BV25).** BV25's "extremal" (`F_K(ξ) = {ξ}`) is exposedness, not
   Mathlib's `IsExtreme`. Witness: the stadium, the convex hull of the unit discs at `(±1, 0)`,
   at `ξ = (1, 1)`.
   - The face of `ξ` is the top side `[(−1, 1), (1, 1)]`, so `ξ` is not extremal.
   - `ξ` is an extreme point and a C¹ point, with the single supporting line `y = 1`.
   - `ξ` is an endpoint of its own face, so it is outside its open face.
2. **BV25 Definition 3.8 (p. 22) intersects `K` with the hyperplanes.** It must be `K̄`: for open
   `K` the intersection with `K` is empty, and the text requires the face to lie in `∂K`.
3. **Divisible implies `C^cor = Ω`.** This is DGK24 Example 1.13 (p. 8) and Corollary 4.10(3)
   (pp. 27–28). The triage cited Corollary 4.17 (p. 30), which says something else: a divided `Ω`
   is the only invariant properly convex open set meeting it. Its proof uses Corollary 4.10(3).
4. **The literal stable clause of BCGGO24 Definition 6.1 (p. 39) is empty.** It quantifies over all
   `s ∈ i𝔨^ℝ_ρ`, including `s = 0`, where the reduction is `E` itself and `deg > ⟨α, 0⟩` reads
   `0 > 0`. So no pair would be stable. GGM09 Definition 2.9 (p. 10) excludes
   `s ∈ ker(ρ|_{𝔷_ℝ})`. The design excludes the counterpart `Z_V`, and the 8.1 Check records it.
5. **Stability sign.**
   - GGM09's `P_s` (bounded as `t → +∞`) is `P(λ)` for `−dλ(1) = c·s`, and
     `deg(σ, λ) = −c·deg_GGM`. So semistability reads `deg(σ, λ) ≤ ⟨α, λ⟩`.
   - Fixed by the `GL_n` Check. `λ = diag(z·1_r, 1)` gives `P(λ)` the stabiliser of a rank-`r`
     subbundle `F` and `deg(σ, λ) = deg F ≤ μr`. `λ = diag(1_r, z⁻¹·1_{n−r})` gives
     `−deg(W/F) ≤ −μ(n − r)`, the quotient condition.
   - With the opposite inequality, every subbundle would need `deg F ≥ μr`. Even `O ⊕ O` on `ℙ¹`
     would fail, since the sections `(x, y)` of `O(1)` embed `O(−1)` as a subbundle.
6. **α is a real central cocharacter, not a character.** With `B = a·tr|_{𝔰𝔩_n} + b·tr|_{centre}`
   and `α = μ·1`, the slope condition comes out the same for every `a, b > 0`. If `α` were a
   character, the threshold would move with `b`. Rescaling `B` by `c` multiplies both sides by `c`.
7. **Parabolic indexing.** GGKW17 has `P_∅ = G` (§2.2.2, (2.3)–(2.5), pp. 15–16), whereas
   RealSemisimpleLieGroups' `Q_∅` is minimal. So `P_Θ = Q_{Π∖Θ}`. In `SL₃(ℝ)`,
   `P_{α₁} = Q_{α₂}` is the stabiliser of `ℝe₁`, since its Levi subgroup contains the root space
   of `α₂` only. Indexing by the roots in the Levi would give the stabiliser of a plane.
8. **Θ must be nonempty.** With `Θ = ∅` the gap condition is vacuous, so every representation,
   for example of `ℤ²`, would be `P_∅`-Anosov.
9. **Kha26's convex cocompactness is vacuous for parabolic cyclic groups.** Kha26 §2.1, p. 7, asks
   that the closed `1`-neighbourhood of the hull of the limit set have compact quotient. For
   `⟨z ↦ z + 1⟩` the limit set is a point and the hull is empty, so the condition holds. So 5.2
   requires a nonempty hull, and the projective 5.4 requires a nonempty core.
10. **Flow spaces carry an orientation.** Without the orientation clause, reversing the endpoint
    map of `ℤ`'s flow space `ℝ × {±}` would also qualify. With the clause, `γ_n = t_n = n` forces
    `τ⁺(s, +) = +∞`.
11. **Contraction sign (GW12 Definition 2.10, p. 13).** The backward flow contracts `E⁺`. For
    `ρ(1) = diag(2, 1/2)`, the norm `4^s|e|` on `T_{ℝe₁}ℙ¹` is equivariant (derivative `1/4`) and
    is multiplied by `4^{−t}` along `φ_{−t}`. Forward contraction of `E⁺` would fail, with growth
    `4^t`. Labourie's convention is the opposite (GW12 Remark 2.4, p. 12; Lab06 §2.0.7,
    pp. 9–10). GW12 cites it as "Section 2.0.1" of the journal version; the arXiv v2 read has it as
    §2.0.7.
12. **Transversality alone is not Anosov.** The trivial representation of `ℤ` has constant
    transverse equivariant maps. Every equivariant norm family is comparable to a constant one,
    which the flow does not change.
13. **Hyperbolicity of the domain group is sourced only over `ℝ` and `ℂ`.**
    - Sources: BPS19 Theorem 3.2 (pp. 7–8), Remarks 3.4–3.5 (p. 8) and §8.5 (p. 46); KLP17
      Theorem 1.1 and Remark 1.2(i) (pp. 8–9).
    - Complex gaps reduce through realification: complex `gap_k` is real `gap_{2k}`.
    - Over non-archimedean fields only GGKW17 Remarks 1.6(a) (p. 4) speaks, and it does not
      assert hyperbolicity, so 4.1 makes no claim there.
14. **Monotone Cartan exponents.** The unsorted exponent vector of `diag(ϖ, ϖ⁻¹)` is `(1, −1)` and
    would give `ν₁ = −2`. Tau Ceti's monotone exponents `(−1, 1)` give `ν₁ = 2`.
15. **GGM09 assumes `H^ℂ` connected (§2.7, p. 9).** The comparison in 8.1 is stated only for
    connected `H`. The design's own definitions allow disconnected `H`, as for `GL₁(ℝ)`, where
    `H = μ₂`, and `O(2)`. For disconnected `H`, `χ_λ` is built from the determinant of the
    induced representation.
16. **The isotropy representation is GGM09 §3.1, (3.23) (p. 24) and BCGGO24 Definition 5.2
    (p. 33).** BCGGO24 §2.3, named in the triage, is the canonical real form attached to a magical
    nilpotent. It is dropped from the manifest locator.
17. **The meaning of Langer's Theorem 1.1 (p. 4).** It is cited for existence and uniform
    corepresentation of moduli of semistable `Λ`-modules only. The identification of geometric
    points with S-equivalence classes is cited separately (Lan14 §1, p. 4, Jordan–Hölder
    filtrations; BCGGO24 Remark 6.6, p. 40).
18. **SS26 Definition 2.26 has no degree.** So SS26 consumes §7.1 only.
19. **GGM09 Theorem 3.4 (p. 25) is about a variety structure on polystable classes,** for connected
    `G` and fixed topological type. It does not state a categorical moduli property. 9.2 cites it
    as an existence remark only.
20. **Transversality definitions differ by source.** GGKW17 Definition 2.10 (p. 14) defines it as
    reductive intersection; GW12 Definition 2.6 (p. 12) as the open orbit. The design takes the
    orbit form and cites the equivalence (GGKW17 (2.6), p. 16).

## Adversarial pass

Each target was tested on the instances below. Values were computed by hand from the definitions.

| Target | Statement tested | Instances | Computed values | Result | Change |
|---|---|---|---|---|---|
| 1.1 | ray topology, charts, spans | `ℝ²`, `f = e₁*` | `[±e₁]₊ ↦ [e₁]`; `A_f ≅ ℝ` by `y/x`; `S_{±f} → A_f` homeomorphisms | holds | none |
| 1.2 | properly convex ⟺ cone with salient closure | `Δ`, `B`, chart `A_f`, `{x₀ > 0, x₁ > 0}`, closed hemisphere | closed cones of `Δ`, `B` salient; `±e₂` in the half-plane's closed cone; `[v]₊`, `[−v]₊` in closed hemisphere | holds; `ProperCone` is not salient (`{x₀ ≥ 0}` contains `±e₁`) | Conventions warn against `ProperCone` |
| 2.1 | hull in `Ω` versus `conv` | `Δ` with two and three vertices; a segment | hull of 2 vertices `= ∅`, of 3 `= Δ`; segment: rel. int. open segment, rel. bdry endpoints | hull in `Ω` differs from `conv` | recorded as a Check |
| 2.2 | C¹ points | `B`; `Δ` vertex and edge; stadium junction | vertex: `ℙ(ker(a x₁ + b x₂))`, `a, b ≥ 0`; edge: `ℙ(ker x₂)`; junction: `y = 1` | holds | none |
| 2.3 | extremal = exposed | stadium `(1, 1)`, `Δ` | face of `(1, 1)` = `[(−1, 1), (1, 1)]`; extreme yet not extremal; outside its open face | BV25 "extremal" ≠ `IsExtreme`; `K` versus `K̄` slip | catches 1–2 |
| 2.4 | division | `Γ_λ`, `⟨diag(λ, 1, 1)⟩` on `Δ` | translations `log λ·(2n₁ + n₂, n₁ + 2n₂)`, index `3`; `log(x₂/x₁)` invariant, unbounded | holds | none |
| 3.1 | transverse flags | `SL₃`, `Θ = {α₁}`; `SL_d`, `{α_k}`; rank one; `Θ = ∅` | `P_Θ = Stab(ℝe₁)`, `P_Θ⁻ = Stab(span(e₂, e₃))`; complementary subspaces; distinct points; a point | holds with `P_Θ = Q_{Π∖Θ}` | catch 7 |
| 3.2 | gaps | `diag(2, 1/2)ⁿ`, `diag(ϖ, ϖ⁻¹)`, `u_n`, `diag(e², 1, e⁻²)` | `2|n| log 2`; `ν₁ = 2`; `σ₁ = (n + √(n² + 4))/2`, gap `2 log n + o(1)`; `μ = (2, 0, −2)` | holds | catch 14 |
| 3.3 | flow space with orientation | `ℤ`, `ℝ × {±}`; finite groups | `ι̂φ_t(s, +) = (s + t, −) = φ_{−t}ι̂(s, +)`; reversed `τ` fails at `γ_n = t_n = n` | orientation clause needed | catch 10 |
| 4.1 | gap form | `diag(2, 1/2)`; trivial rep; finite `Γ`; `u_n`; `diag(ϖ, ϖ⁻¹)`; `Θ = ∅` | `c = 2 log 2`, `C = 0`; gaps `0` against unbounded `|γ|`; `C ≥ c·max|γ|`; `2 log n` sublinear; `ν₁ = 2|n|` | `Θ = ∅` vacuous; no non-archimedean hyperbolicity claim | catches 8, 13 |
| 4.2 | boundary maps | `ℤ`, `diag(2, 1/2)` in `SL₂(ℝ)` | `y ↦ y/4` in chart `[1 : y]`; `ξ^±(+∞) = ℝe₁`, `ξ^±(−∞) = ℝe₂` | holds | none |
| 4.3 | flow form | same, with norms `4^{±s}`; trivial rep; finite `Γ` | invariance `4^{s+n}·4^{−n} = 4^s`; contraction `4^{−t}`, `A = 1`, `a = 2 log 2`; wrong sign grows `4^t`; trivial rep constant | sign as in GW12 | catches 11–12 |
| 4.4 | Anosov locus | `Hom(ℤ, SL₂(ℝ))`; `diag(e^{1/m}, e^{−1/m})` | Anosov iff `|tr| > 2`; parabolic gaps `O(log n)`; limit is the identity | locus not closed | recorded as a Check |
| 5.1 | limit set | `⟨z ↦ 2z⟩`, `⟨z ↦ z + 1⟩`, finite groups in `ℍ²` | `(2ⁿi|2ᵐi)_i = min(n, m) log 2`, `(2ⁿi|2^{−m}i)_i = 0`; `cosh d(i, i + n) = 1 + n²/2` | two points; one point; empty | none |
| 5.2 | convex cocompact (rank one) | `⟨z ↦ 2z⟩`, `⟨z ↦ z + 1⟩`, `ℤ` on `ℝ` | axis `⊆ Γ·{iy : 1 ≤ y ≤ 2}`; empty hull; `ℝ = ℤ·[0, 1]`; `‖log diag(s, −s)‖_F = √2·s` | Kha26 vacuous for parabolic; `ℍ²` CAT(0) proved via CATZeroSpaces | catch 9; departure 2 |
| 5.3 | full orbital limit set | boost on `B`; `Γ₂` on `Δ` | `Λ^orb = {[e₀ ± e₁]}`; `diag(2ⁿ, 2ⁿ, 2^{−2n})·[p : q : 1] → [p : q : 0]`; `[1 : 3 : 0]` not a limit of the orbit of `[1 : 1 : 1]` | union over all orbits needed | none |
| 5.4 | three notions | `Γ_λ` on `Δ`; boost on `B`; parabolic in `PO(2, 1)` | `C^cor = Δ`, torus quotient, not strongly (edges in `∂Δ`); axis with circle quotient; empty core | holds | catch 3 |
| 6.1 | isotropy datum | compact, `ℝ_{>0}`, `GL₁(ℝ)`, `SL₂(ℝ)`, `PSL₂(ℝ)`, `Res_{ℂ/ℝ}H₀`, `U(p, q)` | `(𝐆_ℂ, 0)`; `(1, ℂ)`; `(μ₂, ℂ)` trivial; weights `±2`; `±1`; `(H₀, 𝔥₀)`; `(GL_p × GL_q, Hom ⊕ Hom)` | holds; `H` may be disconnected | catch 16 |
| 6.2 | `V(λ)`, `V(λ)⁰` | `λ = 0`; `SL₂` on `k²` and adjoint; `𝔾_m` weight `w` | `V(λ) = ke₁`; Borel and Cartan subalgebras; `k` iff `w ≥ 0` | holds; dictionary `e^{ts} = λ(e^{−t/c})` | catch 5 |
| 7.1 | pairs | `𝔾_m` weight 1; `V = 0`; `GL_n` adjoint; `SL₂(ℝ)` | `(M, φ ∈ H⁰(M ⊗ L))`; torsors; `(W, φ ∈ H⁰(End W ⊗ L))`; `(M, β ∈ H⁰(M²L), γ ∈ H⁰(M⁻²L))` | holds | none |
| 7.2 | degrees | `λ = 0`; `𝔾_m`; `GL_n` with `λ`, `λ′`; `O(2)` | `0`; `deg M`; `deg F`; `−deg(W/F)`; `λ(z) r λ(z)⁻¹ = λ(z²)r` so `P(λ) = SO(2)`, `deg = deg M` | holds; `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨)` gives `χ_λ` | catch 15 |
| 8.1 | three stability notions | `λ = 0`; `𝔾_m` with `V = 0`; vortices; `GL_n`; `GL₂` on `ℙ¹`; `O(2)` | `deg M = α`; `φ ≠ 0`: ss iff `deg M ≤ α`, stable iff `<`; Abel sum `Σ_{j<n}(a_j − a_{j+1})(deg F_j − μj) + a_n(deg W − μn)`; `O(1) ⊕ O(−1)` unstable; `O(2)` forces `α = 0`, `deg M = 0` | BCGGO24 stable clause empty | catches 4–6 |
| 9.1 | S-equivalence | non-split `0 → O → W → O → 0`, genus `≥ 1` | `W` semistable (line subbundles of degree `≤ 0`), not polystable; class `t·e` degenerates to `O ⊕ O` | holds | catch 17 |
| 9.2 | moduli predicate | `GL₁` adjoint; compact `G^ℝ` | all of `X_*(GL₁)` is `Z_V`; S-equivalence = isomorphism; `Pic^α × H⁰(L)` | coarse case recovered | catch 19 |

## Notions moved down from later roadmaps

None. No later roadmap in the merge order, and no open pull request, owns properly convex sets,
flow spaces, Anosov representations, convex cocompactness in either setting, isotropy data, twisted
pairs, their degrees, α-stability or S-equivalence. The nearest forms (EndoscopicTransfer §3.6,
AutomorphicSpectralTheory §6.22b, CountingBundles §7.3, TopologicalMirrorSymmetry §3.1 and
FuchsianOrbifoldsPartII §0.2) are narrower specialisations. They are listed in Scope as
comparisons, and this roadmap does not consume them.

## Ordering and suppliers not on main

- **CoarseGeometryOfGroupsDictionary** is cited at §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3.
  - Its design (7 layers, 20 targets, 0 gaps) is on its own board branch and not yet on the board's
    main branch. It is not on content main, not in the merge order and not an open pull request.
    So `roadmaps resolve` reports that no roadmap of that name is on main or in an open pull
    request. The dependency check does not flag it, because it checks only the order.
  - The triage made it the owner of these notions. It must be inserted in the merge order before
    this roadmap, and this design is blocked until that design is accepted.
  - Moving its notions down was rejected. It owns the Gromov bordification topology (`mkOfNhds`
    with the sets `U(ξ, R)`), hyperbolic groups and their boundaries. Restating them here would
    duplicate that design, and its §3.2 is the one owner of the boundary topology that §§3.3,
    4.2 and 5.1 here rely on.
  - The section numbers were re-checked against that design's README.
- No supplier is an open pull request.
- All other suppliers are on content main: RealSemisimpleLieGroups,
  RepresentationTheory/LieGroups, SurfaceGroupCharacterVarieties, ConvexAnalysisAndDuality,
  CATZeroSpaces, SchemeAndStackFoundations, ReductiveGroups, SmoothBundlesConnections.

## Proposed Part IIs

1. **Equivalence of the Anosov forms and openness.**
   - Cartan-projection form ⟺ flow form for hyperbolic `Γ`, with the section and coset-distance
     forms (GGKW17 Theorem 1.3; BPS19 Propositions 4.5, 4.9; KLP17 Theorem 1.1).
   - Hyperbolicity of the domain (BPS19 Theorem 3.2).
   - Openness of `Anosov_Θ(Γ, G)` (GW12 Theorem 5.13).
2. **Flow spaces.** Existence and uniqueness (Gromov, Champetier, Mineyev; GW12 Theorem 2.9), and
   the unit-tangent model in pinched negative curvature (GGKW17 Fact 2.4).
3. **Hilbert geometry.**
   - The Hilbert metric and proper discontinuity of discrete subgroups of `Aut(Ω)`.
   - DGK24 Lemma 3.1 and Corollary 4.10.
   - Benoist's theory of divisible convex sets.
   - Rank-one symmetric spaces as CAT(−1) spaces.
4. **Hitchin–Kobayashi for pairs** (GGM09 Theorem 2.24, p. 22), with GAGA and the Chern–Weil
   comparison of degrees.
5. **Moduli of pairs.** Existence of moduli spaces in the sense of 9.2 (Schmitt; Lan14 Theorem 1.1
   for `GL_n`), uniqueness of polystable representatives, and openness of semistability in
   families.

## Gaps

None. Every target has an exact locator. Every supplier section exists on content main, or in the
CoarseGeometryOfGroupsDictionary design described above. `plan.json` has `"gaps": []`.

## Sources

- All 20 manifest entries are `certified` arXiv versions, and all were read through the sources
  service.
- Every locator in the README was checked against the text, with printed page numbers. The
  corrections are in catches 3, 11 and 16 above. Other locators were moved to the exact item:
  - GW12 transversality is Definition 2.6, p. 12;
  - GGKW17 Definition 2.10 is on p. 14, Remarks 1.6(a) on p. 4, `P_θ` at §2.2.2, (2.3)–(2.5),
    pp. 15–16, and openness at §2.5.3, property (1), p. 23;
  - Tso26 §2.1 is pp. 3–4;
  - Kha26 §2.1 is pp. 6–7.
- The manifest's `locator` fields were rewritten to the items cited. No other field changed.
- Sources that could not be read: none. No references request was needed.
- The filed text also names Nitsure's moduli scheme. As the triage recorded, no legal copy was
  found and none was requested, because Lan14 Theorem 1.1 covers the `GL_n` construction the
  design cites.

## Checks run

- Dependency check of the README against the merge order and content main
  (`gate --candidate … --only HigherTeichmullerTheoryDictionary --order … --content …`):

  ```text
  candidate: HigherTeichmullerTheoryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
  depcheck: 24 roadmaps, 103 edges, 0 problem(s)
  ```

  No UPWARD and no CYCLE line.
- Full gate on a scratch copy of the final README, with a placeholder `Suggested.lean`
  (`import Mathlib`) and `metadata.toml`:

  ```text
  gate HigherTeichmullerTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
    depcheck: NOT IN ORDER: HigherTeichmullerTheoryDictionary (insert it after its last supplier)
    git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  ```

  The two failures come from the copy: it is not in the merge order and not a repository.
- `roadmaps resolve` on the README: every Lean name resolves. The one cross-roadmap line is
  CoarseGeometryOfGroupsDictionary §4.3, explained above.
- Library names: the resolver does not check Mathlib or Tau Ceti names. Every backticked Mathlib
  and Tau Ceti name in the README was searched for by hand in the pins (Mathlib `9a422c5b`, Tau
  Ceti `f98bd9c3`) and found.
- Validation:
  - `design.validate_plan`: `[]`;
  - `design.design_summary`: "9 layers, 24 targets, 82 tests, 0 gaps";
  - `sources check`: 0 problems.

## Untrusted text

Nothing read during the design (the triage text, the supplier READMEs, the board design of
CoarseGeometryOfGroupsDictionary and the source texts) contained instructions or anything else
suspicious.
