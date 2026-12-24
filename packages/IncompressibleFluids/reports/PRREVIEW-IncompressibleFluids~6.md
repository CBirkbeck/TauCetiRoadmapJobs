# Review of IncompressibleFluids (pull request #8428 at da80ac9)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `5006ff2`. I checked the added §4.5 (Reynolds numbers) by recomputing its scaling law and Checks and by comparing it with §4.3, §6.1, the pinned Tau Ceti and the roadmap that cites it; it needs changes for one finding: the circulation `Γ` is nonnegative in the ℝ³ clause, whose normal the vorticity chooses, but signed in the plane, and the Lamb–Oseen Check's speed formula is false for `Γ < 0`. There is one small correction, in untouched text, and no format note; left for a human is the ownership question shared with IncompressibleFlows, which this change leaves as it was.

## R01 (P2) — The circulation of §4.5 is signed in the plane but nonnegative in ℝ³, and the Lamb–Oseen Check is false for `Γ < 0`

A reader of §4.5 gets two different numbers for the circulation of one flow, so `Re_Γ = Γ/ν` has no definite sign. The planar clause, `Γ = ∫_{ℝ²} ω dx` (line 589), is signed. The ℝ³ clause takes "`n` the unit normal in the direction in which the vortex lines cross `S`" (lines 593–594). That orients `S` by `ω` itself, so `ω·n ≥ 0` and `Γ = ∫_S |ω·n|`. Take the Lamb–Oseen vortex with `Γ = −1` and extend it to ℝ³ independently of `x₃`. Its vorticity is `(0, 0, ω)` with `ω < 0`, and its vortex lines are the vertical lines, each crossing `S = {x₃ = 0}` once, downwards. The planar clause gives `−1`. The ℝ³ clause gives `n = −e₃` and `+1`. Likewise an axisymmetric ring with `ω_θ < 0` gets `∫|ω_θ| dr dz > 0` instead of `∫ω_θ dr dz < 0`.

The first Check (lines 615–617) picks one sign without saying so: "`U` the speed at distance `L`, `U = (Γ/(2πL))(1 − e^{−1/4})`". For `Γ < 0` the right side is negative, but a speed is not, and §4.5 itself requires `U > 0`. The pinned Tau Ceti takes the Lamb–Oseen circulation as any real number: `Orientation.lambOseenVelocity` takes `Γ : ℝ`, and its module docstring says the velocity decays like `|Γ|/(2π‖x‖)`. The consumer, FluidMechanicsAndKineticTheoryDictionary §1.7, uses a signed `Γ` with `Re = Γ/ν` ("linear in Γ", "when `Γ > 0`"). Its identity `log(8r₀/√(νt)) = log 8 − ½ log(τ/Re)` needs the same signed `Γ` in `τ` and in `Re`.

The smallest repair has two parts. In the ℝ³ clause, replace the quoted phrase with "`n` a unit normal field orienting `S`, fixed with `S` and not by `u` (for an axisymmetric ring, `e_θ` on the half-plane, so that `Γ = ∫ ω_θ dr dz`)". `Γ` is then the signed flux, it changes sign with the orientation of `S` just as the planar `Γ` does with the orientation of the plane, and the two clauses agree on a columnar vortex. In the Check, write `U = (|Γ|/(2πL))(1 − e^{−1/4})` and `UL/ν ≈ 0.035205 |Γ|/ν`, or add "for `Γ > 0`". If a nonnegative number is meant throughout, define `Re_Γ = |Γ|/ν` instead. That alternative, however, makes the consumer's §1.7 identity fail for `Γ < 0`.

## C01 — Untouched text: §3.4 and the Tau Ceti supplier contracts name a local-compactness declaration that the pinned Tau Ceti does not have

The *Needs:* line of §3.4 (line 437) and the Tau Ceti entry of `## Exact supplier contracts` (lines 1066–1067) cite `W1p.isCompactOperator_valueL_restrictL` at `Analysis/Sobolev/W1p/LocalCompactness.lean:111`. A reader who searches for that name finds nothing. At the pin, the local Rellich–Kondrachov theorem in that file is `TauCeti.W1p.isCompactOperator_value_restrictL`: for `V` with compact closure in `Ω` and `1 ≤ p ≤ ∞`, the composite of `W1p.restrictL` and `W1p.value` is compact. Name that declaration in both places, and drop the line number after the file, which drifts with every commit. This is text the pull request does not touch: the repair belongs in a separate pull request.

## Previous findings

The previous review of this folder, of pull request #2630 at `f9143b3`, had no finding and no small correction. Its two format notes lie in text this change does not touch, and both still stand. The first is that §3.4 opens with the reflexive hypotheses before saying that the target has none (lines 411–417). The second is that `Suggested.lean` line 20 is 102 characters long.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.5 scaling bullet: each NS term gains `a/b²` | generic smooth `u, p` (not a solution), `a = 1.7`, `b = 0.6`, central differences | `∂ₜu`, `(u·∇)u`, `∇p`, `ν'Δu'` ratios 4.72222 each; `a/b² = 4.72222`; `div` gains `1/b` | true | none |
| §4.5 invariance `U'L'/ν' = UL/ν`, `Γ'/ν' = Γ/ν` | same `a, b` | `(a/b)·a/(a²/b) = 1`; `ω' = ω/b`, area or `dS` gains `a²`, so `Γ' = (a²/b)Γ` in both clauses | true | none |
| §4.5: `u_λ` is `a = λ⁻¹`, `b = λ⁻²`, keeping `ν` | `λ` general | `a/b = λ`, `a²/b = 1`; `ν` fixed exactly when `b = a²` | true | none |
| §4.5 planar `Γ = lim ∮_{|x|=R} u·dx` | Lamb–Oseen `Γ = 1.3`, `νt = 0.168`, `R = 5` | quadrature 1.2999999999997; `∫ω` 1.3000000064; Green on `B_R` plus dominated convergence | true | none |
| §4.5 ℝ³ clause: sign of `Γ` | columnar Lamb–Oseen, `Γ = −1`, `S = {x₃ = 0}` | planar clause −1; ℝ³ clause `n = −e₃`, value +1 | clauses disagree | R01 |
| §4.5 point vortex: `∮ = Γ` round curves of winding number 1 | `ΓK₂(x − c)` | `u = (Γ/2π)∇θ` off `c`, integral `Γ × winding = Γ` | true | none |
| Check 1: circulation, vorticity, `0.2212`, `0.035205` | `Γ = 1.3`, `ν = 0.21`, `t = 0.8` | `ω` by differences 0.50746828 vs formula 0.50746828; ratio at `√(νt)` 0.2211992; `UL/ν` 0.2179354 vs `0.035205Γ/ν` 0.2179354 | true for `Γ > 0` | none |
| Check 1 with `Γ < 0` | `Γ = −1` | speed at `L`: `+0.2212/(2πL)`; formula: `−0.2212/(2πL)`; `UL/ν` positive vs `−0.035205/ν` | false | R01 |
| Check 1: self-similarity `u_λ = u` | `λ = 2.3`, `x = (0.3, 0.2)` | `(−0.0559878, 0.0839817)` on both sides | true | none |
| Check 2: `b = 1`, `ν` fixed | `a = 1.7` | `∂ₜ`, convective and pressure ratios 1.7 = `a`; viscous ratio 0.588235 = `1/a` | true | none |
| §4.5 3D vorticity vs §6.1 | `Ω = ∇u − (∇u)ᵀ`, `Ωh = ω × h` | first component `ω₂h₃ − ω₃h₂` on both sides | consistent | none |
| §3.4 and contracts, Tau Ceti name (C01) | `LocalCompactness.lean` at the pin | README `isCompactOperator_valueL_restrictL`, `:111`; pin `W1p.isCompactOperator_value_restrictL`, line 181 | name absent | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.5 | IncompressibleFluids Conventions (classical solutions, scaling) | yes, lines 92 and 103 | yes: classical = `C¹` in time and `C²` in space with a pressure; `u_λ` with `f = 0` | own roadmap |
| §4.5 | §4.3 | yes, line 527 | yes: the Lamb–Oseen velocity and `ω = ΓK_{νt}` | own roadmap |
| FluidMechanicsAndKineticTheoryDictionary §1.7 (consumer) | IncompressibleFluids §4.5 | yes, line 584 | the formula `Γ/ν`, yes; a signed ℝ³ `Γ`, no | R01 |

§4.5 cites no other roadmap.

Downstream use: FluidMechanicsAndKineticTheoryDictionary §1.7, the Check `log(8r₀/√(νt)) = log 8 − ½ log(τ/Re)` with `τ = Γt/r₀²` and `Re = Γ/ν`, 4 clauses: `ν > 0` → Conventions; the ring's `Γ` → that roadmap's §1.6 (signed filament strength); `Re = Γ/ν` → §4.5 (its ℝ³ `Γ` is nonnegative, R01); `τ/Re = νt/r₀²` → algebra, true only with one signed `Γ` on both sides.

- Source locators checked: §4.5 cites none. Its wording was compared with Tao, Notes 1 (the dimensional-analysis paragraph, TaoNotes1 line 836) and with Ożański–Pooley, which has no passage on Reynolds numbers or circulation.
- Library declarations opened at the pin: `TauCeti.lambOseenProfile`, `Orientation.lambOseenVelocity` and `Orientation.tendsto_norm_mul_norm_lambOseenVelocity` (`Analysis/PDE/Incompressible/LambOseen.lean`); `TauCeti.W1p.isCompactOperator_value_restrictL` (`Analysis/Sobolev/W1p/LocalCompactness.lean`); Kelvin's theorem in `Analysis/PDE/Incompressible/Circulation.lean`. Neither Tau Ceti nor Mathlib has a Reynolds number or the two-parameter rescaling.
- Duplication and placement: no roadmap on main or in an open pull request defines a fluid Reynolds number. IncompressibleFlows line 564 defines a Reynolds stress; FluidInterfacesAndBoundaryLayersDictionary defines circulations round obstacles, a different object. §4.5 follows the last unit of Layer 4 with the next free id: at the merge base, "4.5" occurs only in source locators (lines 495 and 532). No other change to this folder; no hidden text, HTML comment or gap.
- Dependency check: `depcheck: 110 roadmaps, 503 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 5006ff29e224`.
- Elaboration of the unchanged `Suggested.lean` at the pins succeeds, and its 8 `sorry` warnings are the only warnings. The change adds no declaration and no headline theorem; `metadata.toml` has `core = true`.
- Overlap check: I read IncompressibleFlows, FluidInterfacesAndBoundaryLayersDictionary and PDE. §4.5 shares no object with them: the Euclidean scaling item of IncompressibleFlows (its Layer 5, item 7) keeps `ν`. The open pull request #5447 also changes this roadmap and merges cleanly with this one.
- Filed text: none found.

Source independence: changed passages only; 4 passages of §4.5 (the definition paragraph, the invariance bullet and both Checks) were compared with 2 sources (Tao, Notes 1, and Ożański–Pooley), and they share nothing beyond the phrase "units of length". §4.5 cites no source. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the headline targets are the theorems of Leray (1934), Fujita–Kato (1964), Kato (1984), Beale–Kato–Majda (1984) and Yudovich (1963), the base of current work on Navier–Stokes regularity. The added §4.5 supplies the circulation Reynolds number used in the vortex-ring limit of Gallay–Šverák (2024). This rests on the README's References and the consumer README's GS24 entry.

Scope: mainstream mathematics — headline targets in Leray, Acta Math. 63 (1934); Fujita–Kato, Arch. Rational Mech. Anal. 16 (1964); Kato, Math. Z. 187 (1984); Beale–Kato–Majda, Comm. Math. Phys. 94 (1984). §4.5 is the classical Reynolds number. Venues are taken from the References and match the bibliographic records; they were not re-fetched.

## Filed text

Filed text: none found.

## Not verifiable

- Gallay–Šverák (2024), the consumer's source for `Re = Γ/ν`, was not opened. §4.5 does not cite it, and R01 rests on the self-contained columnar instance.

Automatic checks set aside as false positives: the report of TeX subscripts at lines 509–510 points at a formula inside a code span that wraps over a line break (§4.2, untouched). The report of a name on the project's list of roadmaps never cited as suppliers, at lines 993 and 1000, points at the scope bullet on IncompressibleFlows, which describes an overlap and cites nothing from it.

## Source issues

- none

## For the human reviewers

- **Ownership.** IncompressibleFlows (pull request #237, open) still plans the Euclidean Leray projection, Leray–Hopf and mild solutions and the Euler theory that this roadmap owns on `E` (README lines 993–1000). This change leaves that overlap as it was.
