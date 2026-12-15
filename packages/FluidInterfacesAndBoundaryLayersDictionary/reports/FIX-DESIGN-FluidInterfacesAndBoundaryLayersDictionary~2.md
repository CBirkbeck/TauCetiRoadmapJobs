# FIX-DESIGN-FluidInterfacesAndBoundaryLayersDictionary~2

Repair of the review `REV-DESIGN-FluidInterfacesAndBoundaryLayersDictionary` (5 findings, 5 small corrections,
3 format notes, 3 questions for the author). Files changed: `packages/FluidInterfacesAndBoundaryLayersDictionary/design/README.md`,
`design/plan.json`, `sources.toml`. There is no `Suggested.lean` at the design stage, so nothing was elaborated and no
`#check` pass applies.

## F01 (P2) — applied

§2.2 "uniformly monotone": "|U′| ≥ c₀ a.e." → "U locally Lipschitz and, for some c₀ > 0, U′ ≥ c₀ a.e. on I or U′ ≤ −c₀ a.e. on I".
New last Check of §2.2: U = |y| on (−1, 1) fails (U′ = −1, then +1; U(−1/2) = U(1/2)). Plan 2.2 statement and tests mirror
it.

## F02 (P2) — applied

§4.1 bullet → "linear and divergence-free; the plane laws commute with translations and rotations, the torus law with translations
and the rotations preserving Λ, the half-plane law with horizontal translations only". The bullet now includes the witness
(centre speed 1/(16h)). Same pattern repaired: §2.1's isometry bullet (image of U; slab isometries) and §5.1's invariance bullet
(moved bottom; Λ-preserving rotations).

## F03 (P2) — applied

§4.2: the norm of Ω_k(t) is the norm of its counter-clockwise constant-speed parametrization z : ℝ/2πℤ → ℝ². Any two such z
differ by a parameter shift, and the norms are shift-invariant. The class asks this norm bounded on every compact subinterval
(KYZ17 Definition 1.2). The H^m and C^(m,γ) norms are given through `AddCircle.fourierCoeff`, `iteratedDeriv` and `HolderWith`.

## F04 (P2) — applied

§5.3 last Check → "If every S(t), t ∈ I, has diameter at most D and at least one corner, …, c′ = c/max{1, D}, and conversely
with c = c′". Uniformity in t is added too: c is uniform, so D must be. The Check also states the corner-free failure
(a ≥ c′·(+∞)). Plan test `bounded_interface` matches.

## F05 (P2) — applied

§3.2 definition adds "pointwise gradient on U ∖ Σ in L¹_loc(U)" and makes the one-sided limits explicit. The jump formula now
has a route: a C¹ cut-off ρ((x_d − h(x′))/ε) in a graph chart, then ε → 0 by dominated convergence, with GeometricMeasureTheory
§6.2's graph formulas. GeometricMeasureTheory §6.1 is no longer cited. The reviewer's field is the new negative Check.

## C01 (small correction) — applied differently

Locators moved as asked: Theorem 2.10 and Remark 2.12 on the channel sentence, Lemma 3.9 on the torus. Witness (−cos x₂, 0),
not (cos x₂, 0): Lemma 3.9 belongs to the family (3.10)–(3.11), whose law (rendered p. 24) gives sin(y) the velocity
(−cos y, 0); its vorticity here is −sin x₂, matching "their ω is −θ".

## C02 (small correction) — applied

§7.4: "(IM26b, Lemma 1.1, …, for −0.2 < β < 0)" → "for β_* < β < 0 with some β_* < 0; IM26b fixes −0.2 < β < 0 in (1.4), p. 6"
(IM26b line 258 for the lemma, line 244 for (1.4)). The plan 7.4 locator and the IM26b `cited_for` were changed to match.

## C03 (small correction) — applied

Conventions: "X_σ(Ω) denotes the closure … in X" → "for 1 ≤ p < ∞, L^p_σ(Ω) denotes the closure …; the exception is p = ∞:
L^∞_σ(Ω) is the no-penetration subspace, and the closure of the solenoidal test fields in L^∞ is the separate space C_(0,σ)(Ω)".

## C04 (small correction) — applied differently

Weyl (§7.3) and the vorticity-function remark (§6.1) now read "a classical theorem, not used here". §2.3's remark was false as
stated: uniqueness fails on the slit disc (see the evidence below). It is restricted to ℝ², the channel and bounded connected
Lipschitz domains, with a route sketch and a new negative Check. The Summary and Scope sentences were made consistent.

### Evidence for C04 (§2.3)

On the slit disc Ω = D ∖ ([0, 1) × {0}) the complement is connected, so there are no data. Take Φ ∈ W^(1,2)_0(D) with
∫ ∇Φ·∇φ = ∫_(1/4)^(3/4) φ(s, 0) ds. It exists by Lax–Milgram for H⁻¹ data (PDE §4.2), using the trace on the upper half-disc
(PDE §1.6). Test functions of Ω vanish near the slit, so ∇^⊥Φ has curl 0 in Ω. Its extension by zero is ∇^⊥ of Φ extended by
zero, so it is divergence-free on ℝ². It is nonzero, since the right side is not identically zero. So two velocities of w = 0
exist (0 and ∇^⊥Φ). On bounded connected Lipschitz domains uniqueness does hold. The difference is ∇^⊥Ψ, Ψ harmonic, constant
c_K on each boundary component. Ψ − Σ c_K χ_K lies in W^(1,2)_0 by PDE §1.6's trace kernel. So ∫|∇Ψ|² = Σ c_K ∫ ∇Ψ·∇χ_K
= −Σ c_K Γ_K = 0. In the channel, zero mean (zero flux) forces equal wall constants.

## C05 (small correction) — applied

§1.2 fifth Check: "ψ ∈ C¹ of the closure and C² inside a C¹ domain" → "ψ ∈ C² of the closure of a bounded C¹ domain; u is C¹ of
the closure and divergence-free, … so by the first Check …". The plan test `stream_function_constant_on_components` was changed
to match.

## N01 (format note) — applied

§2.1 Needs gains "§2.2 and §3.2, used by a Check only"; §2.3 Needs gains "§2.2, for a Check" and PDE §1.6. A script scan of
every section found the pattern twice more: §5.3 Needs gains §5.1, §7.3 Needs "§7.4, used by a Check only". Plan: 2.3 gains
target:2.2, 5.3 gains target:5.1; forward edges would close cycles and are not added.

## N02 (format note) — applied

Each closing Dependencies list gains a first bullet naming this roadmap's sections: Layer 2 "§1.1, §1.2 and §1.3", Layer 3
"§2.1 and §2.2", Layer 4 "§2.3 and §3.1". This is the form Layers 5–7 already use. The Layer 2 PDE line also names §1.6, and
the Layer 3 GeometricMeasureTheory line names only §6.2.

## N03 (format note) — applied

§7.4 remark: "η = y/x^((1−n)/2) without √((n + 1)/2)" → "IM26b (1.5), whose n is m here, takes η = y/x^((1−m)/2) without
√((m + 1)/2)". §2.4: 𝒞 is now a linear space and A_(X,𝒞) a linear relation (multivalued operator), single-valued exactly when no
(0, p) ∈ 𝒞 has ∇p ∈ X ∖ {0}.

## Questions for the author (not findings; answered by edits)

- §2.3 "bounded": false in general. On the slit disc, two velocities with equal data can differ by ∇^⊥Φ with Φ a Green
  potential of an L² density on the segment, whose gradient is unbounded near a singularity of the density. The bullet now says
  "square integrable on Ω ∩ K, …, bounded outside some ball when Ω is unbounded".
- §5.1 bottom: the pointwise condition was meant. The bullet now reads "v·n = 0 at the regular points of B, the pointwise form of
  the no-penetration condition of §1.2"; plan 5.1 matches.
- DEJ24 (3.11): checked on the rendered p. 24 (PDF page 24 rendered to an image). The display is u = ∇^⊥(−Δ)^(−α)ω with no
  minus sign. At α = 1 this is −∇^⊥Δ⁻¹ω, the opposite of (3.3)'s K_M = ∇^⊥Δ⁻¹ (DEJ24 line 700). So the table's "their ω is −θ"
  is right, and DEJ24's two conventions differ by ω ↦ −ω. This is recorded in the DEJ24 `version_note`.

## Checks run

- Dependency check (exact output):

  ```
  candidate: FluidInterfacesAndBoundaryLayersDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
  depcheck: 32 roadmaps, 121 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The edge count equals the reviewed head's; the suppliers are unchanged (GeometricMeasureTheory is still
  cited, through §6.2).
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The new Mathlib names were checked
  at the pin by grep: `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`),
  `iteratedDeriv` (`Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean`), `HolderWith` (`Mathlib/Topology/MetricSpace/Holder.lean`),
  `AddCircle.fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`).
- `validate_plan` on `design/plan.json`: no problems. There are 23 targets and 100 tests (97 before; three non-example tests
  added). A DFS over `target:` prerequisites finds no cycle and no missing id. The file round-trips as `json.dumps(indent=1)`
  plus a trailing newline.
- README: no new line over 100 columns (the six pre-existing longer lines are table rows and one contracts line), no double blank
  line, and an even backtick count. A scan of the added lines found no process words.
- Supplier citations re-checked on main for changed sections: GeometricMeasureTheory §6.2 states the divergence theorem for
  compactly supported C¹ fields on bounded Lipschitz domains, with the graph formulas for normal and surface measure. PDE §4.2
  states Lax–Milgram for ℓ ∈ H⁻¹ (`IsCoercive.solutionOfFunctional`). PDE §1.6 gives the trace on bounded Lipschitz domains.

## Adversarial pass (changed and new statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2 uniformly monotone | U = y; U = −y; U = abs(y) on (−1, 1); U = y³ on (−1, 1) | U′ = 1 ≥ 1; U′ = −1 ≤ −1; U′ = −1 then +1, U(−1/2) = U(1/2) = 1/2; U′(0) = 0 | first two pass, third fails, y³ strictly but not uniformly monotone | F01 |
| 2.2 torus Check | sin y under DEJ24 (3.11), any a | (−Δ)^(−a) sin y = sin y; ∇^⊥ sin y = (−cos y, 0); curl here −sin x₂ | consistent with "their ω is −θ" | C01 |
| 4.1 invariance | half-plane, α = 0, disc radius 1/2 at heights h = 1, 2; torus rotation by π/2 and π/4 on (2πℤ)² | speeds 1/16, 1/32; π/2 preserves Λ, π/4 does not; RJ = JR for R ∈ SO(2) | half-plane only horizontal; torus Λ-rotations | F02 |
| 4.2 norm well defined | z(s + c); circle z = c + R(cos s, sin s) | sup norms, Hölder constant and abs of ẑ(n) shift-invariant; speed R = 2πR/2π; stationary disc norms constant in t | class contains stationary discs | F03 |
| 5.3 last Check | D = 3, c = 1, δ = 0.5, 2; Z = ∅ | min{1, 0.5} = 0.5 ≥ 0.5/3; min{1, 2} = 1 ≥ 2/3; c′·(+∞) = +∞ | holds with a corner, fails without | F04 |
| 3.2 jump formula | flat sheet; cut-off limit | ∂_kχ_ε = ε⁻¹ρ′·N_k with N = (−∇h, 1); ∫ρ′ = 1; N dx′ = ν d𝓗^(d−1); sum of sides gives −∫[v]_j ν_k φ | ⟨∂_k v_j, φ⟩ = pointwise + ∫[v]_j ν_k φ; flat sheet [v]·Jν = −2 | F05 |
| 3.2 negative Check | v = (sign x₂ + x₂ sin x₂⁻²) e₁ | bound min(abs(x₂), 1/abs(x₂)) ≤ 1 for the second term; ∫₀¹ t⁻² abs(cos t⁻²) dt = ½∫₁^∞ s^(−1/2) abs(cos s) ds = ∞ | excluded by the new condition | F05 |
| 2.3 uniqueness | slit disc; annulus; channel | slit: Φ ≠ 0 with curl 0 in Ω; annulus: data 2π separates x^⊥/abs(x)²; channel: flux = c_a − c_b = (b − a)·mean = 0 | true on Lipschitz and channel, false on slit | C04 |
| 2.3 difference of velocities | slit disc Φ with an L² density | ∇Φ in L², unbounded near the density's singularity | "bounded" false; "square integrable" right | question 1 |
| 2.4 relation | 𝒞 = W^(1,2)_0 × L²_loc on bounded Lipschitz Ω | ∇p ∈ L²_σ and ∇p ⊥ L²_σ give ∇p = 0, so single-valued; injective iff kernel {u : −Δu + ∇p + λu = 0} = 0 | Check of 2.4 unaffected | N03 |
| 1.2 stream Check | ψ = (abs(x)² − 1)/2 on the unit disc | u = x^⊥, u·n = 0, ψ = 0 on the circle | condition holds, ψ constant | C05 |
| 7.4 Lemma 1.1 range | IM26b lines 244, 258 | (1.4): −0.2 < β < 0; Lemma 1.1: β_* < β < 0 | locators separated | C02 |
| 5.1 bottom | flat bottom x_d = 0, still water | v = 0, v·n = 0 | holds | question 2 |

## Ownership and sources

No new construction was added that another roadmap could own. The repairs are hypotheses, Checks and routes inside definitions
this roadmap already owns. The uniqueness remark of §2.3 is recalled, not owned or used. No source was fetched. The texts used
(MZ24, DEJ24, KYZ17, IM26, IM26b, WW24) are in the manifest; DEJ24 p. 24 was read on the rendered page. The `sources.toml`
`cited_for` entries were updated for MZ24, DEJ24, KYZ17 and IM26b, and the DEJ24 `version_note` records the (3.11) sign.
No `needs-references.toml` was written.

## For the maintainer

- The vortex-sheet definition of §3.2 now also asks ∇v ∈ L¹_loc(U); every example in the README (flat sheet, EPP25's periodic
  sheet) satisfies it. Consumers stating EPP25-type results should use this class.
- "Uniformly monotone" (§2.2) is now one-signed; a consumer stating MZ24's theorem uses the uniformly increasing case.
- No name another roadmap cites was changed. The plan test `sin_shear_not_monotone` was renamed `cos_shear_not_monotone`.
- The review's own wording refers to the findings as R01–R05 in its summary table. They are the F01–F05 above.
