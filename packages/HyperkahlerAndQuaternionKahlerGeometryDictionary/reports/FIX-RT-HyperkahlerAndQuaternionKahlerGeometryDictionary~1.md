# FIX-RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1

Repair of red-team round 1 (passes a and b, head 3e4d34e). All four findings were confirmed. The
two that overlap, the false claim that the pins have no smooth principal circle bundle with a
connection form (1a/F01 = 1b/F02), are settled in one section. Each small correction and format
note has its own section below.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a/F01, RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/F02 (P2) — applied

Old: Gibbons–Hawking was listed as not statable ("no smooth principal circle bundle with a
connection 1-form"). New: it is headline 3, `gibbonsHawking_isClosed_iff`, built on pinned
`TauCeti.PrincipalBundle.IsConnectionForm`, Hodge star, pullback and wedge. The docstring now
leaves out only the metric half, with its reason. README §3.1, §7.2, Conventions and contracts
name these declarations.

Evidence that the old claim was false, at the pin:
`TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection.lean` declares `IsConnectionForm` and
`exists_isConnectionForm`, and `Mathlib/Geometry/Manifold/Instances/Sphere.lean` has
`LieGroup (𝓡 1) ω Circle`.

The statement: B is an oriented Riemannian 3-manifold with closed 1-forms `α₀, α₁, α₂`, orthonormal
(`TauCeti.alternatingFormInner`) with `α₀ ∧ α₁ ∧ α₂ = vol_o`; V is any smooth function; θ is a
connection form on a smooth principal `Circle`-bundle, read in ℝ through any linear functional
`ℓ ≠ 0`. Then the three forms `π*α_a ∧ ℓθ + π*(V α_(a+1) ∧ α_(a+2))` are all closed exactly when
`d(ℓθ) = π*(⋆dV)`.

- The criterion needs only a coframe, so it holds for every non-zero multiple of a connection form
  and every smooth V. §3.1 of the README now says so.
- The orientation hypothesis can be met. Tau Ceti's wedge evaluates as a determinant
  (`wedge_apply_one_one`), and `alternatingFormInner` on 1-forms is the Gram (dual) inner product,
  so `dx₁, dx₂, dx₃` on ℝ³ satisfy it. The theorem is not vacuous. The adversarial pass is in the
  table below.

The metric half (the closed triple is hyperkähler for `V g + V⁻¹θ²`) is not stated. That metric
would be a Riemannian metric built on the total space, whose positivity and smoothness are
theorems of their own, so it is a heavy definition. No pinned declaration gives the metric of a
definite triple (searched "definite triple", "hyperkähler triple": no hits).

§3.2 (smooth extension over the centres) is not one of the Summary's headlines. It now stays a
README target, with no unstatability claim.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/F01 (P2) — applied

Old: the Conventions allowed boundary everywhere; §2.2 had no boundary hypothesis. New: §2.2
and Summary headline 2 assume "without boundary and second countable". In the Conventions, the
boundary exemption now covers only the pointwise criteria of §1.1 and §3.1; the named domain
{r ≥ R} of §4.2 keeps its boundary. The closed ball is a negative Check of §2.2.

Evidence: the witness holds. On the closed unit ball of ℍ² with ζ = −½i, Z is the sphere of ℂ²
(dimension 3, not 5) and Z/S¹ = S² (dimension 2, not 4). HamiltonianReduction Conventions 2 and
SmoothBundlesConnections B1.4 assume manifolds without boundary and second countable, and so does
the pinned `ProperSMul.orbitRelQuotientChartedSpace` (`[I'.Boundaryless]`).

Same pattern elsewhere: Layer 4 had the same gap. Under the old convention, a closed half-space of
ℝ⁴ would be a flat, complete gravitational instanton, so the Conventions sentence covers Layer 4 too.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/F03 (P2) — applied

Old reason: "the pins have no smooth subbundle of `End(TM)`". New reason: the pins have no
quaternionic hyperbolic space as a Riemannian manifold, neither the ball-model metric nor
`Sp(m,1)/(Sp(m)×Sp(1))`; Tau Ceti has only the Lie algebra `TauCeti.quaternionicUnitaryLieAlgebra`.
The docstring adds that the §6.1 predicate itself can be written at the pins.

Evidence: `TauCeti.HasLocalContMDiffSubbundleFrames` is in
`TauCeti/Geometry/Manifold/VectorBundle/Subbundle.lean`. A grep of the pinned Tau Ceti and Mathlib
finds no group Sp(p, q) (`quaternionicUnitaryGram` is used only in its own file) and no Riemannian
metric on a quaternionic ball. The space is RealSemisimpleLieGroups §5.8, this package's addition.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a/C01, RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/C01 (small correction) — applied

Old: the docstring said the pins build the quotient "only for a single equivariant moment map".
New: it cites the general `ProperSMul.orbitRelQuotientChartedSpace` and gives as the reason that
the level of a triple carries no group action at the pins. README §2.2, its Needs line and the
contracts cite it, with `ProperSMul.instIsManifoldOrbitRelQuotient`, beside B1.4.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a/C02, RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/C03 (small correction) — applied

§4.6: the length-1 circle is now marked as the README's inference (SZ24 fixes none; Chern number
equals k times the length). §6.2: the right-multiplication description of Q is marked as the
roadmap's own; Q is Hum26 §2.3.2's bundle. §6.1: "parallel" is credited to Sal82/Bes87 and Hit92
§9.2 (holonomy Sp(m)·Sp(1)); Hum26 is cited only for Q and its metric.

Checked: Hum26 §2.3.2 (Hum26 lines 636–650) gives local J₁, J₂, J₃ = J₁J₂, the global span Q and
its metric, with no parallel condition and no ball model. Hit92 §9.2 (Hit92 lines 719–726)
describes quaternion-Kähler manifolds by holonomy Sp(n)·Sp(1). In `sources.toml`, Hit92 is now
cited for 6.1 and the Sal82 version note is updated.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a/C03, RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/C04 (small correction) — applied

§0.2 scaling Check: "g_(cω) = c g_ω" → "for c ≠ 0, g_(cω) = |c| g_ω; for c = −1 the triple −ω has
the metric of ω". This now agrees with the factor |det A|^(1/3) of the Independence bullet.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a/C04 (small correction) — applied

§1.1 adds one sentence: the conditions on K follow from those on I and J and IJ = K
(g(IJu, IJv) = g(u, v), ∇K = (∇I)J + I(∇J)), and they are listed so that the three structures
enter alike. The Lean fields and the hypothesis `h₃` stay: `h₃` names the third Kähler form.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/C02 (small correction) — applied

§3.2 now has a completeness route. V ≥ (N/4)/|x| for |x| ≥ max|p_j|, so a curve that escapes has
length ≥ ∫(a/r)^(1/2) dr = ∞. The extended projection is proper, so closed bounded sets are
compact, and Mathlib `complete_of_proper` gives completeness. That name is added to §3.2's Needs
line and to the Mathlib contracts.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a/N01 (format note) — applied

The docstring line of `isHyperkahler_iff_isClosed_kahlerTwoForm` that ran to 107 characters is
wrapped. No line of `Suggested.lean` now exceeds 100 characters.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1b/N01 (format note) — applied

New Conventions sign witness. With q = z₁ + jz₂, the bundle
q ↦ ½qiq̄ is SmoothBundlesConnections B6.2's Hopf bundle, with the same connection Im(z̄ dz). The
map [z₁:z₂] ↦ ½qiq̄ sends ∂_u, ∂_v to −e₃, −e₂ at (½, 0, 0), which is negative for the boundary
orientation, so B6.2's +1 becomes −1 here.

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `gibbonsHawking_isClosed_iff` | general coframe; V constant; F = −⋆dV; flat model V = 1/(2|y|); B = ∅ | `dω_a = π*α_a ∧ (π*⋆dV − dθ)`, using `dV∧α_(a+1)∧α_(a+2) = f_a vol = α_a∧⋆dV`; coframe since `ℓθ(ξ♯) = ℓ(ξ) ≠ 0` and dπ is onto; V const ⇒ closed iff dθ = 0 (flat ℝ³×S¹, §3.1 Check); F = −⋆dV ⇒ `dω_a = 2π*α_a∧π*⋆dV ≠ 0` (§3.1 Check); flat model has flux −2π, matching the Chern number −1; B = ∅ makes both sides trivially true | true, not vacuous | new |
| `⋆α_a = α_(a+1)∧α_(a+2)` (used in the route) | orthonormal, `α₀∧α₁∧α₂ = vol` | `α₀∧⋆α₀ = vol`, `α₁∧α₁∧α₂ = 0`; cyclic shifts are even | holds | — |
| Conventions sign witness | q = j; z = 0 | `jij̄ = −i` matches `i(|z₁|²−|z₂|²)` with w = 0; `∂y/∂u = −e₃`, `∂y/∂v = −e₂`; `det(e₁,−e₃,−e₂) = −1`; `⟨qi,dq⟩ = Σ Im(z̄_a dz_a)` | −1 confirmed | new |
| §2.2 ball Check | ζ = −½i on the closed ball of ℍ²; the open ball | `|μ| ≤ ½|q|² ≤ ½`, equality iff q_a ∈ ℂ and |q| = 1; dim Z = 3 ≠ 5, Z/S¹ = S² ≠ dimension 4; open ball has Z = ∅ | Check true | new |
| Conventions boundary sentence | closed half-space ℝ³×[0,∞) | connected, complete (convex, distance is Euclidean), non-compact, flat, ∫|Rm|² = 0 | would pass §4.1 without the sentence | new |
| §0.2 scaling | c = −1, 2 | `det(c²Q)^(1/3) = c²det Q^(1/3)`, metric factor |c|: 1 and 2 (`2g_Euclid`, as the next line says); agrees with `|det(cI)|^(1/3) = |c|` | holds | c → |c| |
| §1.1 K clause | flat ℍ | `g(IJu,IJv) = g(Ju,Jv) = g(u,v)`; `∇(IJ) = (∇I)J + I(∇J) = 0` | holds | new clause |
| §3.2 completeness route | c = 0, N centres; c > 0 | `V ≥ N/(2(|x|+R)) ≥ N/(4|x|)` for |x| ≥ R; `∫ r^(−1/2) dr = ∞`; c > 0 gives `V ≥ c` | holds | new route |
| §4.6 length | V = k log r over a circle of length ℓ | flux `k·2πℓ`, Chern number kℓ; = 2ν iff ℓ = 1 for k = 2ν | holds | attribution |
| §6.1 Hit92 citation | m ≥ 2 | Sp(m)·Sp(1) is the normaliser of Sp(1) = span(I,J,K) in O(4m); holonomy in it ⇔ parallel Q (holonomy principle) | holds | citation |

## Checks

- **Elaboration.** `lake env lean packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/Suggested.lean`
  gives only four `declaration uses sorry` warnings (lines 120, 137, 163, 236) and no errors. I first
  built `TauCeti.Geometry.Manifold.FiberBundle.Principal.Connection` with `lake build`, since its
  object file was missing.
- **Signatures.** I put `#check @name` for all eight declarations in one scratch file and elaborated
  it once. Every elaborated type matches its README statement. All hypotheses of
  `gibbonsHawking_isClosed_iff` (o, α, hα, horth, hvol, the bundle instances, θ, hθ, ℓ, hℓ, V) are
  in its own signature. The other seven are unchanged, and no binder is lost.
- **Imports.** `#min_imports` reported "minimal, can be normalized". I dropped `Closed.Basic`,
  `MapCoeff` and `HodgeStar.Basic` (re-exported) and kept the rest. No other package and no
  roadmap module is imported.
- **Library names.** Every newly cited Mathlib or Tau Ceti name was checked at the pin, by elaborated
  output or by source and namespace: `ProperSMul.orbitRelQuotientChartedSpace`,
  `ProperSMul.instIsManifoldOrbitRelQuotient`, `TauCeti.gaugeCurvature`,
  `TauCeti.gaugeCovariantDeriv`, `TauCeti.HasLocalContMDiffSubbundleFrames`,
  `TauCeti.quaternionicUnitaryLieAlgebra`, `complete_of_proper` (root), `TauCeti.mextDerivₗ`,
  `TauCeti.SmoothForm.{mpullback, wedge, mapCoeff, funSMulₗ, ofFunction}`.
- **Dependency check** (the brief's command): `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`. No
  UPWARD or CYCLE line.
- **Resolver.** Its only lead is "RealSemisimpleLieGroups §5.8 not found". That is this package's
  own supplier addition, unchanged.
- **Scratch package gate** (README, Suggested.lean and metadata in a scratch repo): all counters 0,
  `OK`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | HamiltonianReduction Conventions 2 | yes (main) | yes: no boundary, second countable | new citation |
| Conventions, §2.2 | SmoothBundlesConnections B1.4 | yes (main) | yes: boundaryless, Hausdorff, second countable | hypotheses now matched |
| Conventions | SmoothBundlesConnections B6.2 | yes (main) | yes: ∫F = 2π for z ↦ [1:z] orientation | sign witness |
| §6.2 | RealSemisimpleLieGroups §5.8 | package addition | yes | unchanged |

## For the maintainer

- No names that other roadmaps cite were changed. The only new Lean name is
  `gibbonsHawking_isClosed_iff`, and nothing was renamed or deleted.
- Ownership: the closedness criterion belongs to this roadmap's §3.1. A grep of main and the open
  heads for Gibbons–Hawking finds no other owner (both reviews agree).
- I did not apply anything because of the "For the human reviewers" sections. For information, §6.1
  now also cites the open Hit92 §9.2 for the parallel condition.
