# FIX-PKG-FluidMechanicsAndKineticTheoryDictionary~2

Repair of the package after REV-PKG-FluidMechanicsAndKineticTheoryDictionary (of 3133324): two findings (F01,
F02, both P2), three small corrections (C01–C03) and two format notes (N01, N02). Both findings were verified
true and repaired, each with a new negative-control Check. C02, C03, N01 and N02 were applied. C01 was applied
differently: its literal form makes the content repository's section check fail (evidence below). Files changed:
`packages/FluidMechanicsAndKineticTheoryDictionary/README.md` and `sources.toml` (one locator). `Suggested.lean`,
`metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — applied

Change: §2.2 "on a planar domain … are equivalent to … up to adding" → "on a connected planar domain or periodic
slab … imply … after adding". New sentence: the converse holds exactly when `G = ∂_tu + (u·∇)u − (B·∇)B` is a
gradient, which is automatic on simply connected domains, and on the strip or a channel iff `∮ G₁ dx = 0`.
New Check: strip and annulus instances.

Evidence: on `(ℝ/2πℤ) × ℝ`, `ψ = t y`, `φ = 0` solves both planar equations, but `G = (1, 0)` has period 2π
(numerically 6.2831853), so no periodic pressure exists. On the annulus, `ψ = c(t) log r` gives circulation
`−2πc′(t)` (−5.7871969 both ways at `c = sin`, `t = 0.4`).

Pattern: the fourth Check of §2.2 ("static planar equilibria are the φ with `{J, φ} = 0`") has the same converse
problem, and §2.3 relies on it. It now speaks of static solutions of the planar form, and adds that every φ with
`−Δφ = g(φ)` is a static equilibrium of the system on every planar domain, the strip included:
`p = |B|²/2 + G(φ)`, `G′ = g`, from `(B·∇)B = ∇(|B|²/2) + J∇φ`. So §2.3's Check and the Summary's "static MHD
equilibrium" stay true. §2.1's stream-function form already has the excluding hypotheses and is unchanged.

## F02 (P2) — applied

Change: §2.4, "with pairwise disjoint supports" → "whose sets `{w_k ≠ 0}` are pairwise disjoint" in both facts,
and "when the supports are disjoint" → "when at most one of the fields is nonzero at each point". The second fact
names `w_k = v 1_{U_k}` and says supports may touch. New third Check: the tangent discs. One sentence normalises
the pressures.

Evidence: for the tangent unit discs about `(∓1, 0)` the support is connected, so disjoint closed supports would
force `v` to be radial about one centre. A radial field vanishing at `y ≠ c` vanishes on the circle about c
through y, while `v` vanishes only at `c₁`, `c₂` near them (`|v|` = 0.099, 0.192 on the radius-2 circle about
`c₁` near `c₂`).

Adversarial pass on the changed first fact: "the sum of their pressures" needs a normalisation, because each
pressure is fixed only up to a constant. For nested annuli about 0 whose pressures vanish outside, `Σ P_k(0)` can
diverge. The sentence fixes the k-th pressure to vanish on the largest open disc about the origin on which `w_k`
vanishes. All but finitely many `w_k` vanish on any ball about 0, so the sum is locally finite.

## C01 (small correction) — applied differently

The reviewer's repair, citing `IncompressibleFluids §4.5`, `HardSphereDynamicsAndKineticLimits §9.7` and
`§10.6` directly on the eight *Needs* lines, was applied and the section check run. The check reads the README
against main, which does not have the package's units yet, and it refused:

    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:337: IncompressibleFluids §4.5: mentioned in the README, never defined
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1171: HardSphereDynamicsAndKineticLimits §10.6: not in the README
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1171: HardSphereDynamicsAndKineticLimits §9.7: not in the README
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1205: HardSphereDynamicsAndKineticLimits §9.7: not in the README
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1298: HardSphereDynamicsAndKineticLimits §10.6: not in the README
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1335: HardSphereDynamicsAndKineticLimits §10.6: not in the README
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1360: HardSphereDynamicsAndKineticLimits §10.6: not in the README
    UNRESOLVED: TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md:1393: HardSphereDynamicsAndKineticLimits §9.7: not in the README
    sections: 8 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`gate --sections` has no option for reading a package's additions. So the *Needs* lines keep the layer
citation, which resolves on main, and name the section by its title instead of a remark. For example,
"IncompressibleFluids Layer 4 (its section on Reynolds numbers, which this roadmap adds)" →
"IncompressibleFluids Layer 4 (its section on Reynolds numbers)", and likewise on §§6.1 (twice), 6.2, 6.5, 6.6,
6.7 and 6.8. The ids 4.5, 9.7 and 10.6 stay in the Dependencies paragraphs, Scope and the supplier contracts.
The titles are those of the units (`additions.json`). At the port, once the units are on main, these lines can
take the ids.

## Other small corrections and notes (applied)

- C02: §3.6's stationary form is now posed for "a probability measure μ on the mean-zero real distributions on
  𝕋, with the σ-algebra generated by the Fourier coefficients, on which every `Π_{≤N}` is defined". The first
  two Checks speak of random distributions. The Gaussian `|k|⁻²` field lies almost surely outside `L²`, and the
  dyadic field has `E‖φ‖² = ∞`. Layer 3's Examples line follows.
- C03: §1.4 kernel `(4π)⁻¹ y × (x − y)/|x − y|³` → `(4π)⁻¹ ω(y) × (x − y)/|x − y|³`, `ω(y) = ω_θ e_θ(y)`. The
  integrated kernel is now said to give `u = curl(r⁻¹ψ e_θ)`.
- N02: in §1.4, "(GS24, the sentence after (2.5))" → the equation `curl curl(r⁻¹ψ e_θ) = ω_θ e_θ` with locator
  "(GS24 (2.6))" (GS24 line 391–400). MZ24 "(1.2)–(1.6), pp. 1–2" → "p. 2" in §2.6 and in the manifest locator
  (MZ24 lines 50–84: Theorem 1.1 and (1.2)–(1.6) stand under the running head of printed page 2).
- N01: at first use in §2.1 the strip carries "(the periodic plane of FluidInterfacesAndBoundaryLayersDictionary
  §1.1)". The supplier contract's §1.1 entry says the supplier calls it the periodic plane (its §1.1 at the head
  of its open pull request, lines "J = ℝ the periodic plane" and "the periodic plane (ℝ/Lℤ) × ℝ has none").

## The reviewer's questions (no finding)

- The existence of a square chart partition on every compact boundaryless manifold is
  `TauCeti.exists_squareChartPartition` (`TauCeti/Geometry/Manifold/VectorBundle/FiniteBundleAtlas/SquareChartPartition.lean`,
  under `[FiniteDimensional ℝ E] [I.Boundaryless] [CompactSpace M] [T2Space M] [IsManifold I ∞ M]`). §3.4 now
  cites it in its text and on its *Needs* line, and it is listed under "From Tau Ceti".
- The agreement on a flat torus of the square-chart space with §3.1's space is stated in §3.4 as an API fact
  with its route: both are the distributions locally in Mathlib's `H^s`, and the closed-graph argument gives
  equivalent norms. It is left unchanged. It is not a finding, and the route names its inputs.

## Checks run

Elaboration of `packages/FluidMechanicsAndKineticTheoryDictionary/Suggested.lean` with `lake env lean` (file
unchanged in this round), exit 0, four warnings and nothing else:

    Suggested.lean:51:8: warning: declaration uses `sorry`
    Suggested.lean:69:8: warning: declaration uses `sorry`
    Suggested.lean:109:8: warning: declaration uses `sorry`
    Suggested.lean:128:8: warning: declaration uses `sorry`

`#check @name`: no declaration of `Suggested.lean` was added, deleted or changed. The elaborated types in
`signatures.md` (0 with a lost section binder) still describe the file, and no README statement of the four
headlines changed. No new backticked name of this roadmap's own was added to the README. The only new backticked
name is the Tau Ceti declaration `TauCeti.exists_squareChartPartition`, located at the pin as above.

Dependency check (final README):

    depcheck: 104 roadmaps, 462 edges, 0 problem(s)

Section check (final README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failures were listed for this round.

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.7 | IncompressibleFluids Layer 4 (its section on Reynolds numbers) | Layer 4 on main; the section is the unit `reynolds-numbers`, id 4.5 | yes | C01 |
| 6.1, 6.2, 6.8 | HardSphereDynamicsAndKineticLimits Layer 9 (its section on Maxwellians of every mass) | Layer 9 on main; unit `maxwellians-of-every-mass`, id 9.7 | yes | C01 |
| 6.1, 6.5, 6.6, 6.7 | HardSphereDynamicsAndKineticLimits Layer 10 (its section on collision increments and the collision measure) | Layer 10 on main; unit `collision-increments`, id 10.6 | yes | C01 |
| 2.1 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes, at the head of its open pull request | yes: the periodic plane `(ℝ/Lℤ) × ℝ` | N01 |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2 planar form implies (system ⇒ planar) | general `C³` ψ, φ | induction `= curl((∂_tφ − {ψ, φ}) e_z) = 0` ⇒ `∂_tφ − {ψ, φ}` a function of t on a connected domain; curl of momentum `∂_tω − {ψ, ω} − {J, φ}` | true; "connected" needed for "a function of t alone" | added "connected" |
| §2.2 converse with gradient condition | `ψ = t y`, `φ = 0` on strip and on ℝ²; `ψ = c(t) log r` on annulus | strip period of `G₁` 6.2831853 = 2π; on ℝ² `p = −x` works; annulus circulation −5.7871969 = `−2π cos 0.4`, `ω` ≈ 1e−9 | condition exact, both directions | new Check |
| §2.2 period independent of y | closed `G` | `∂_y∮G₁ dx = ∮∂_xG₂ dx = 0` | "one, equivalently every, circle" true | — |
| §2.2 fourth Check, system equilibrium | general φ; Kelvin–Stuart `ε = 1/2` | `(B·∇)B − ∇(|B|²/2) = (Jφ_x, Jφ_y)` by expansion; residual of `∇p − (B·∇)B` with `p = |B|²/2 + e^(−2φ)/2` at 3 random points ≤ 5e−9 | true on every planar domain | rewritten |
| §2.4 first fact, disjoint nonzero sets | two disjoint closed discs; tangent discs; nested annuli about 0 | `v ⊗ v = Σ w_k ⊗ w_k` pointwise; tangent: `P = −(1 − r²)³/6` per disc; nested annuli with outside-normalised pressures: `Σ P_k(0)` can diverge | true with the pressure normalisation | pressure sentence |
| §2.4 second fact | tangent discs; annulus piece | `w_k = v 1_{U_k}` radial (b = a on circles inside `U_k`, 0 else); `|v|` near origin 0.0197, 0.0020 → 0 | true; supports may touch | rewritten |
| §2.4 new Check | tangent discs | support connected; circle of radius 2 about `c₁` through `c₂` carries `|v|` = 0.099, 0.192 near `c₂` | no disjoint-support decomposition | new Check |
| §3.6 stationary form on distributions | `|k|⁻²` Gaussian; dyadic; single random mode | `Σ_{0<|k|≤N}|k|⁻² − 2π log N` = 2.5850860 (N = 100), 2.5844667 (N = 300); `Σ|k|⁻² = ∞` ⇒ a.s. outside `L²` (three-series); dyadic `E‖φ‖² = ∞` | Checks true, now in the carrier | C02 |
| §1.4 reduction sentence | vector potential of `ω_θ e_θ` | `∫₀^(2π) cos φ dφ/√(D + 2rr′(1 − cos φ)) = 2F(s)/√(rr′)`, so `r A_θ = (2π)⁻¹∫√(rr′)F ω_θ` = GS24 (2.4) | true | C03 |

## Maintainer notes

- No name another roadmap cites changed. The units under `additions/` and `additions.json` are unchanged (ids
  4.5, 9.7, 10.6).
- C01: on the package board the section check reads the README against main without the additions. A *Needs*
  line that cites an added unit by its id is therefore refused until the port. The *Needs* lines name the units
  by layer and title, and the ids stand everywhere else. At the port, once the units are applied, the *Needs*
  lines can take `IncompressibleFluids §4.5`, `HardSphereDynamicsAndKineticLimits §9.7` and `§10.6`.
- Ownership against open pull requests was not re-checked this round: no new construction was added, only
  corrected sentences and Checks.
- The review's "For the human reviewers" points (ownership of periodic transport and Leray–Hopf solutions with
  IncompressibleFlows, scope, licence) changed nothing here, as the brief requires.

## Beyond the filed text

- §2.2: the converse of the planar form with its gradient condition, and the strip and annulus Check.
- §2.2 fourth Check: the system equilibrium with `p = |B|²/2 + G(φ)` for every φ with `−Δφ = g(φ)`.
- §2.4: the corrected decomposition facts, the pressure normalisation, and the tangent-discs Check.
- §3.6: the carrier of the stationary form (mean-zero real distributions), and the remark that the Gaussian
  `|k|⁻²` field lies outside `L²`.
- §3.4: the citation `TauCeti.exists_squareChartPartition`.

## Doubts about the filed text

None. EFRS25 itself writes "patching together radial solutions with disjoint supports" (EFRS25 line 153), which
§2.4 paraphrases. Read with closed supports, that phrase is narrower than the filed and README definition by
open sets `U_k`. The new third Check of §2.4 shows the difference. The filed definition is kept.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Layer 2 "Ideal magnetohydrodynamics equations" (statement) | §2.2 | reworded: the filed "become" is carried as "imply" (the package's "equivalent" was the false addition, F01); the converse with its condition added beside it |
| Layer 2 "Ideal magnetohydrodynamics equations", Check 4 | §2.2, fourth Check | reworded: "static planar equilibria" made explicit as static solutions of the planar form (F01), with the system equilibrium for `−Δφ = g(φ)` added |
| Layer 2 "Locally radial flow" | §2.4 | same: the corrected facts are the package's own; definition and filed Checks 1–3 unchanged |
| Layer 3 "Batchelor spectrum" | §3.6 | reworded: "a stationary law may replace the time limits" carried as a measure on mean-zero distributions (C02); filed Checks 1–2 carried as random distributions with the stated spectrum |
| Layer 1 "Stokes stream function" | §1.4 | same: only the reduction sentence beyond the filed text was corrected (C03, N02) |
| Layer 1 "Kelvin–Saffman vortex-ring speed" | §1.7 | same: *Needs* line names the added Reynolds-number section by title; the filed "Reynolds number (IncompressibleFluids, planned after §4.3)" stays carried as IncompressibleFluids §4.5 |
| Layer 2 "Steady Euler flow" | §2.1 | same: one clause naming the supplier's term "periodic plane" (N01) |
| Layer 2 "Inviscid damping" | §2.6 | same: locator page corrected (N02) |
| Layer 3 "Exponential mixing of a passive scalar" | §3.4 | same: a Tau Ceti citation added |
| Layer 5 Boltzmann collision operator, Boltzmann equation, linearized operator, Boltzmann–Langevin, tilted Boltzmann, Landau equation | §§6.1, 6.2, 6.5–6.8 | same: *Needs* lines only (C01) |
