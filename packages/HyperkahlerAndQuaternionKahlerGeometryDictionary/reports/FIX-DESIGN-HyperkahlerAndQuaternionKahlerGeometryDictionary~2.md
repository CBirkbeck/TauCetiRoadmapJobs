# Repair report: FIX-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~2

Review settled: REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary (4 findings F01–F04,
4 small corrections C01–C04, 2 format notes N01–N02). Files edited: `design/README.md`,
`design/plan.json`. `sources.toml` needed no change (every new locator is in a source already
recorded for that section). This is a design: there is no `Suggested.lean`, so no elaboration or
`#check` pass applies.

## F01 (P2) — applied

Summary item 3: "the metric … carries a hyperkähler triple exactly when dθ = ∗dV" → "the triple
dx_i ∧ θ + V dx_j ∧ dx_k is a hyperkähler triple for the metric … exactly when dθ = ∗dV". The
reviewer's instance (F = −∗dV, hyperkähler for the opposite orientation) is now a §3.1 Check, with a
plan.json test.

## F02 (P2) — applied differently

Adopted c⁻¹r ≤ r∘φ ≤ cr (φ*ω^E = ω^E for the triple variant). The reviewer's "enlarge R with K,
compact by properness" fails for the open-domain definition (below). So §4.2 now uses CC21
Definition 2.1's closed domain Φ : {r ≥ R} → X ∖ U, U relatively compact. Two negative Checks were
added and one repaired.

## Evidence for F02

With an open domain {r > R} and a compact K, take X = T³ × ℝ (flat), the ALH end of §4.7, K = ∅, and
Φ(x, t) = (x, ψ(t)), where ψ : (R, ∞) → ℝ is a diffeomorphism equal to the identity on [R + 2, ∞).
Then Φ*g − g_E = (ψ′² − 1)dt² vanishes for t ≥ R + 2, so T³ × ℝ satisfies the definition. Two
consequences follow:

1. Enlarging R does not work: X ∖ Φ({r > R′}) = T³ × (−∞, ψ(R′)] is not compact, so the
   reviewer's compactness claim is false at that generality.
2. The README's own §4.9 Check "ℝ × T³ is not ALH, since it has two ends" was false.

CC21, Definition 2.1 (CC21 line 187) uses a bounded domain K and Φ : E → M ∖ K, where E is the
closed end [R, ∞) × …. The repaired definition follows it. Then Φ is a homeomorphism onto a closed
set, so it is proper, and X ∖ Φ({r > R′}) ⊆ cl(U) ∪ Φ({R ≤ r ≤ R′}) is compact.

The composition route also checks out. For R′ ≥ cR, φ maps {r ≥ R′} into {r ≥ R}. The complement
of the image lies in U ∪ Φ({R ≤ r < cR′}), because y ∉ φ({r ≥ R′}) forces r(y) ≤ c·r(φ⁻¹y) < cR′.
The k-th estimate gains the factor c^(δ+k).

Pattern repair:
- The §4.2 Check (1 + |x|⁻¹)g on ℝ⁴ ∖ B₁ had a non-compact complement for Φ = id. It now uses
  (1 + (1 + |x|²)^(−1/2))g on ℝ⁴: the k = 0 term is 2(1 + |x|²)^(−1/2) ≥ |x|⁻¹ for |x| ≥ 1.
- The §4.9 Check on ℝ × T³ now points to §4.2.
- plan.json 4.2: statement, hypotheses, the comp_isometry api line and two new tests.

## F03 (P2) — applied

- §4.6: model (L²g_(κ₀), L²ω^(κ₀)), scale L > 0 (CVZ24 Definition 1.8).
- §4.8: torus of area A, V = 2πbz/A (HSVZ22 (2.19)).
- §4.9: parameters (ν, κ₀, L) and (b, A).
- New Checks: the scale invariants, A′ = L⁴A, all six families closed under scaling.
- Recomputed: the §4.8 distance growth and the §4.7 Check.

## Evidence for F03

**ALG*.** For L = 1 the (θ₂, θ₃)-torus has area (ν/π)·2π·(2π²/ν) = 4π² for every ν, κ₀ and r.
The volume of {r < ρ}, after the quotient by ι, is 4π³∫V r dr = 2π³ρ²V(ρ)(1 + o(1)), and the
distance to r = ρ is ∫√V dr = ρV(ρ)^(1/2)(1 + o(1)). So vol B(d) ≈ 2π³d² for every model. With scale
L it is 2π³L²d², and this constant survives asymptotic equivalence, so a fixed-scale family misses
every rescaling. CVZ24 line 142 is Definition 1.8 (with L); CVZ24 lines 276–278 give
g_(κ₀,L) = L²g_(κ₀).

**ALH*.** L²g keeps Θ. Then V′ = V/L², x′ = L²x, A′ = L⁴A and V′ = 2πbz′/A′. The invariant
(section area)(fibre length)² = (AV)(4π²/V) = 4π²A. HSVZ22 line 601 is (2.19).

**The other four families.**
- ALE: q ↦ Lq.
- ALF: c′ = c/L², since (k + 1)/(2L²|x|) = (k + 1)/(2|x′|).
- ALG: LΛ.
- ALH: L²h.

**Distance growth.** ∫√(2πbz/A)dz = (2/3)(2πb/A)^(1/2)z^(3/2). The volume 2π²bρ² does not depend
on A.

## F04 (P2) — applied

§7.1: "whenever U(n) acts freely" → "on which U(n) acts freely (below)". A new Freeness item
(t ≠ 0, centred level too) gives the trace route with V′ = im(g − 1) = ker(g − 1)^⊥. Freeness
moved from "Cited, not stated" and "Outside" to "Owned here". Dimension now holds for t ≠ 0. Added
a non-emptiness Check.

## Evidence for F04

B₁ and B₂ commute with g, so they preserve ker(g − 1) and im(g − 1). Since g is unitary, the second
space is ker(g − 1)^⊥ (because ker(g* − 1) = ker(g − 1)), so B₁* and B₂* preserve both spaces too.
gi = i gives im i ⊆ ker(g − 1), and jg⁻¹ = j gives j = 0 on V′. Let P be the projection onto V′.
Then P(ii*)P = 0, P(j*j)P = 0 and tr P[B_a, B_a*]P = 0, hence 0 = t·dim V′.

Non-emptiness. For t > 0 take B₂ = 0, j = 0, the weighted shift B₁ with |b_m|² = (n − m)t, and
i(e′₁) = c e₁ with |c|² = nt. Computed for n = 4, r = 2, t = 0.7: the residual of the real
equation is 7·10⁻¹⁶, μ_ℂ = 0 and tr B₁ = 0. For random data the map
(B₁, B₂, i, j) ↦ (B₁*, −B₂*, j*, i*) satisfies μ_ℂ′ = μ_ℂ* and μ_ℝ′ = −μ_ℝ exactly (difference 0.0).

Ownership: no roadmap on main, open head or board package states ADHM data or the Nakajima metric
(I searched for `ADHM|Nakajima metric|quiver variet` and found only exclusions in McKaySkewGroup and
ZigzagPreprojective), so §7.1 owns it.

## C01 (small correction) — applied

Conventions: "quaternionic lines are the sets qℍ" → a quaternionic subspace is defined as an
I, J, K-invariant (left) submodule, with line ℍq. The (1, i) witness shows that qℍ is not invariant.
The right lines qℍ are named as the mirror convention of Layer 6.

## C02 (small correction) — applied

§6.2 Curvature: Hum26 (2.27) now stands after "−4" only. The range [−4, −1] is attributed to
RealSemisimpleLieGroups §5.8. Hum26 line 646 confirms that (2.27) states only −4.

## C03 (small correction) — applied

The Downstream consumers line for KR24 Theorems 4.5 and 6.5 now adds that a statement about the
Riemannian manifold M⁰_k also needs the smoothness and hyperkähler property of monopole moduli spaces
(KS15 after (2.41); AH88), which lie outside this roadmap.

## C04 (small correction) — applied

§7.2 now reads "a compact matrix structure group in the sense of YangMillsConnectionsAndCaloricGauge
§1.1 (a closed subgroup of U(N) with an Ad(G)-invariant inner product; SU(2) … is one)", as that
section defines it. The supplier contract and plan.json 7.2 and its suppliers entry were updated to
match.

## N01 (format note) — applied

Timeless wording:
- Scope: "the planned §5.8" → "§5.8".
- Contract: dropped "the next section of Layer 5 after §5.7, modelled on it".
- Downstream: dropped "yet" and "future"; "The following results are stated in this vocabulary".
- plan.json suppliers: "(planned §5.8)" → "(§5.8)".

The plan's `gaps` record is unchanged.

## N02 (format note) — applied

§4.5: CVZ24 Table 2.1 is now cited only for the seven values β < 1. Its columns are 1/2, 1/6, 5/6,
1/4, 3/4, 1/3, 2/3 (CVZ24 lines 340–345). "Every lattice for β ∈ {1/2, 1}" is justified by ±1
preserving every lattice. The plan.json beta_mem line was updated.

## Checks run

**Dependency check** (gate, exact output):

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 146 edges, 0 problem(s)

No UPWARD or CYCLE line. The edge count is the same as in the review.

**Plan validator** (`design.validate_plan`): `[]`. Summary: 8 layers, 25 targets, 108 tests (was
101), 1 gap (1 for suppliers).

**Citation resolver**: one lead, "RealSemisimpleLieGroups §5.8: RealSemisimpleLieGroups has no
5.8". This is the planned supplier addition (`gap:quaternionic-hyperbolic-space`), as before. No
Lean name was found missing.

**Suggested.lean / `#check` pass**: not applicable at the design stage (no Lean file).

**Gate failures listed in the brief**: none.

## Adversarial pass (changed or added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary 3 / §3.1 closedness | V = 1/(2abs(x)), reversed circle, θ = −θ₀ | dθ = −π*(∗dV); dω_i = 2 dx_i ∧ π*(∗dV) = 2∂_iV dvol ≠ 0; anti-self-dual triple: −dx_i∧π*F − dV∧dx_j∧dx_k = ∂_iV − ∂_iV = 0; θ(−qi) = θ₀(qi) = V·abs(q)² = 1 | old Summary false, new true | F01 |
| Conventions: quaternionic lines | q = (1, i) | J(1, i) = (j, −k); (1, i)·j = (j, k); ℍq = {(λ, λi)} contains (j, −k) | qℍ not J-invariant | C01 |
| §4.2 open-domain definition | T³ × ℝ, K = ∅, Φ = (x, ψ(t)) | Φ*g − g_E = (ψ′² − 1)dt², 0 for t ≥ R + 2; complement T³ × (−∞, ψ(R′)] non-compact | old definition admits two-ended X | closed domain |
| §4.2 closed-domain definition | ℝ⁴ with ALE Γ = 1; T³ × ℝ | U = open ball, Φ = inclusion: every order; T³ × ℝ: X ∖ U ≅ T³ × [R, ∞) has 1 end, X has 2 | ℝ⁴ admitted, T³ × ℝ excluded | none |
| §4.2 composition | T³ × ℝ, r = e^t, φ = (−t, −x); φ = id; c-bounded φ | r∘φ = 1/r, domain {r ≤ 1/R}; c = 1: U ∪ Φ({R ≤ r < R′}); complement ⊆ U ∪ Φ({R ≤ r < cR′}); factor c^(δ+k) | true with hypothesis | F02 |
| §4.2 conformal Check | abs(x) = 1, 10 | 2(1 + abs(x)²)^(−1/2) = 1.414 ≥ 1 and 0.199 ≥ 0.1 | order 1, not 2 | domain fixed |
| §4.6 ALG* scale | L = 1, L = 2; ν = 1, 3 | torus area 4π² (ν cancels), 16π² at L = 2; vol B(d) ≈ 2π³d² against 8π³d² | family needed L | F03 |
| §4.8 ALH* area | A = 2π, b = 1; L = 2 | flux (2πb/A)·A = 2π; A′ = 16A; V′ = 2πbz′/A′; product 4π²A = 8π³ → 128π³ | true | F03 |
| §4.8 growth | A general | distance (2/3)(2πb/A)^(1/2)z^(3/2); volume 2π·A·(2πb/A)ρ²/2 = 2π²bρ²; exponent 2/(3/2) = 4/3 | true | distance recomputed |
| §4.9 scaling of the other families | ALF k = 1, c = 1, L = 2 | V′ = V/4 = 1/4 + 2/(8abs(x)) = 1/4 + 2/(2abs(x′)), abs(x′) = 4abs(x) | same k, c′ = c/L² | Check added |
| §4.5 lattices | β = 1/2, 1; β = 1/4 | −1, 1 fix every lattice; e^(iπ/2) = i needs ℤ[i] up to similarity | true | N02 |
| §7.1 freeness | t ≠ 0; t = 0 diagonal | 0 = t·dim V′ ⇒ V′ = 0; t = 0: V′ ≠ 0, 0 = 0 | true; t ≠ 0 needed | F04 |
| §7.1 non-emptiness | n = 4, r = 2, t = 0.7; n = 1 | residual 6.7·10⁻¹⁶, μ_ℂ = 0, tr B₁ = 0; n = 1: abs(c)² = t | true | Check added |
| §7.1 level swap | random data n = 4, r = 2 | μ_ℂ′ − μ_ℂ* = 0.0, μ_ℝ′ + μ_ℝ = 0.0 | true | Check added |
| §7.2 structure group | SU(2) ⊂ U(2), −½tr | closed in U(2), −½tr(XY) is Ad-invariant, so it is a structure group of YM §1.1 | true | C04 |
| §6.2 curvature locator | Hum26 (2.27) | states −4 on span(v, Jv) only | range moved to §5.8 | C02 |

## For the maintainer

- §4.2 now uses CC21's closed-domain form of "asymptotic to a model end". A consumer that copies
  CVZ24, Definition 1.8 (open domain with compact X_R) gets the same notion for one-ended X, but
  should cite §4.2 as written.
- The ALG* and ALH* model ends now have the extra parameters L and A. A Torelli or classification
  roadmap citing §4.6 or §4.8 should name them.
- No other roadmap's names changed. No supplier addition was written in this round; the design's
  single gap (RealSemisimpleLieGroups §5.8) is unchanged.
- Ownership against open pull requests was checked through `roadmaps grep` (main and the 311 open
  heads) and the board packages, for the newly owned ADHM freeness.
- No suspicious instruction was found in the review text.
