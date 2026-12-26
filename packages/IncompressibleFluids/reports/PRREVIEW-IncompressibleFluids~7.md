# Review of IncompressibleFluids (pull request #8428 at af8355a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `5006ff2`. I checked the added §4.5 (Reynolds numbers) by recomputing its scaling law, its orientation conventions and both Checks, the rewrapped bullet of §4.2 with its fingerprint record, the reworded scope bullet, and the consumer's use of §4.5; the previous review's finding is repaired and no finding remains, so the folder is accepted. There is one small correction, in untouched text, and no format note; one ownership fact is left for a human.

## C01 — Untouched text: §3.4 and the Tau Ceti supplier contracts name a local-compactness declaration that the pinned Tau Ceti does not have

The *Needs:* line of §3.4 (`TauCetiRoadmap/IncompressibleFluids/README.md`, line 437) and the Tau Ceti entry of `## Exact supplier contracts` (line 1069) cite `W1p.isCompactOperator_valueL_restrictL`. A reader who searches the pinned library for that name finds nothing: the local Rellich–Kondrachov theorem there is `TauCeti.W1p.isCompactOperator_value_restrictL` (it is used under that name in `Geometry/Manifold/Riemannian/Sobolev/Rellich.lean`). Name that declaration in both places. The pull request does not touch this text: the repair belongs in a separate pull request.

## Previous findings

- R01 of the previous review (the circulation signed in the plane but nonnegative in ℝ³; the Lamb–Oseen Check false for `Γ < 0`): repaired. The ℝ³ clause now reads "`n` a unit normal field orienting `S`, fixed with `S` and not read off from `u`", with `n = e_θ` for a ring and `n = e₃` for a columnar flow, and says "Both are signed". The Check now reads "For `Γ ≠ 0` … `U = (|Γ|/(2πL))(1 − e^{−1/4})`" and "`≈ 0.035205 |Γ|/ν` … a fixed multiple of `|Re_Γ|`". On the previous counterexample (columnar Lamb–Oseen, `Γ = −1`) both clauses now give `−1`.
- C01 of the previous review (the declaration name in §3.4): not repaired; it lies in untouched text and is C01 above.
- The two automatic reports the previous review set aside are gone at this head: the §4.2 formula now stands on one line, and the scope bullet names no other roadmap.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.5 scaling bullet: each term gains `a/b²` | `a = 1.7`, `b = 0.6` | `∂ₜ`: `a/b² = 4.72222`; convective `(a/b)²/a = 4.72222`; viscous `(a²/b)(a/b)/a² = 4.72222`; pressure `(a/b)²/a` same | true | none |
| §4.5 invariance of `Re`, `Re_Γ` | same | `U'L'/ν' = (a/b)·a/(a²/b) = 1·UL/ν`; `ω' = ω/b`, area gains `a²`, `Γ' = (a²/b)Γ`, `Γ'/ν' = Γ/ν` | true | none |
| §4.5: `u_λ` is `a = λ⁻¹`, `b = λ⁻²` | general `λ` | `a/b = λ`, `x/a = λx`, `t/b = λ²t`, `a²/b = 1`; `ν' = ν` iff `b = a²` | true | none |
| §4.5 ℝ³ clause against planar clause | columnar Lamb–Oseen, `Γ = −1`, `S = {x₃ = 0}`, `n = e₃` | planar `∫ω = −1`; ℝ³ `∫ω·e₃ = −1`; with `n = −e₃` both orientations reversed give `+1` | agree | none (R01 repaired) |
| §4.5 ring: `n = e_θ` on a half-plane through the axis | half-plane `θ = 0` | unit normal of `{x₂ = 0, x₁ > 0}` is `e₂ = e_θ` there; `dS = dr dz`; `Γ = ∫ω_θ dr dz`, signed | true | none |
| §4.5 point vortex | `ΓK₂(x − c)` | `u = (Γ/2π)∇θ` off `c`; integral round a curve of winding number 1 is `Γ` | true | none |
| Check 1: circulation, constants | `r = √(νt)` | `1 − e^{−1/4} = 0.2211992`; `/(2π) = 0.0352049`; `∫ω = Γ` (Gaussian of mass 1) | true | none |
| Check 1 with `Γ < 0` | `Γ = −1` | speed at `L`: `0.2212/(2πL) > 0`; formula with `|Γ|`: `0.2212/(2πL)` | true | none |
| Check 2: `b = 1`, `ν` fixed | `a = 1.7` | time, convective, pressure factors `a = 1.7`; viscous `a/a² = 0.588` | true | none |
| §4.2 tightness bullet | merge base against head | same words and formula; only the line break inside the code span moved | editorial, as recorded | none |
| Scope bullet (whole-space only) | merge base against head | same list of what is stated on `E` and of what is not treated; the name of the other roadmap and "all of which … plans" removed | no statement changed | none |
| §3.4 Tau Ceti name (C01) | pinned Tau Ceti | README `isCompactOperator_valueL_restrictL`; pin `W1p.isCompactOperator_value_restrictL` | name absent | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.5 | IncompressibleFluids Conventions (classical solutions, scaling) | yes | yes: classical = `C¹` in time, `C²` in space, with a pressure; `u_λ`, `p_λ` at `f = 0` | own roadmap |
| §4.5 | §4.3 | yes | yes: the Lamb–Oseen velocity and `ω = ΓK_{νt}` in its Check | own roadmap |
| FluidMechanicsAndKineticTheoryDictionary §1.7 (consumer) | IncompressibleFluids §4.5 | yes | yes: the signed `Re_Γ = Γ/ν`; with one signed `Γ`, `τ/Re = νt/r₀²` | consumer |

§4.5 cites no other roadmap.

Downstream use: FluidMechanicsAndKineticTheoryDictionary §1.7, the Check `log(8r₀/√(νt)) = log 8 − ½ log(τ/Re)`, 4 clauses: `ν > 0` → Conventions; the ring's signed `Γ` → that roadmap's §1.6; `Re = Γ/ν` → §4.5 (signed in ℝ³ at this head); `τ/Re = νt/r₀²` → algebra.

- Source locators checked: none; §4.5 cites no source, and the seeded sample falls in the change only at §4.5. The statements of §4.3 that §4.5 uses were read against §4.5's formulas and agree.
- Library declarations opened at the pin: `Orientation.lambOseenVelocity` (`Analysis/PDE/Incompressible/LambOseen.lean`, `Γ` real); `TauCeti.W1p.isCompactOperator_value_restrictL`. Neither library has a fluid Reynolds number (the pinned hits for "Reynolds" are the Reynolds operator of invariant theory).
- Duplication: no roadmap on main or in an open pull request defines a fluid Reynolds number; the only other occurrences are the consumer's citations and a zero-Reynolds-number phrase in PlanarDeformingSwimmers. Layers and items of the merge base: none removed, retitled or renumbered; §4.5 takes the next free id of Layer 4.
- Dependency check: `depcheck: 157 roadmaps, 813 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 5006ff29e224`.
- Elaboration of the unchanged `Suggested.lean` at the pins succeeds; its 8 `sorry` warnings are the only output. The change adds no declaration and no headline theorem; `metadata.toml` has `core = true`. Nothing changes outside the three roadmap folders and the fingerprint record.
- Fingerprints: one unit, §4.2, recorded `editorial`; the text at the merge base and at the head differ only by a line break: the kind is right.
- Pull request text: its statements about this folder (§4.5 added, the §4.2 bullet rewrapped as an editorial change, the scope bullet reworded to name no other roadmap) agree with the head.
- Overlap check: read IncompressibleFlows, FluidInterfacesAndBoundaryLayersDictionary, PDE; §4.5 shares no object with them. The whole-space objects this roadmap shares with IncompressibleFlows are in untouched text (see the human reviewers' bullet). Two other open pull requests change this folder and merge cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; the 4 passages of §4.5 (the definition paragraph, the invariance bullets, both Checks) compared with 2 sources (Tao, Notes 1, and Ożański–Pooley), none shared; §4.5 cites no source, so no share of locators changes. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the headline targets are the theorems of Leray (1934), Fujita–Kato (1964), Kato (1984), Beale–Kato–Majda (1984) and Yudovich (1963), the base of current work on Navier–Stokes regularity. The added §4.5 supplies the circulation Reynolds number used in the vortex-ring limit of Gallay–Šverák (2024). This rests on the README's References and the consumer README's GS24 entry.

Scope: mainstream mathematics — headline targets in Leray, Acta Math. 63 (1934); Fujita–Kato, Arch. Rational Mech. Anal. 16 (1964); Kato, Math. Z. 187 (1984); Beale–Kato–Majda, Comm. Math. Phys. 94 (1984). §4.5 is the classical Reynolds number. Venues are taken from the References and match the bibliographic records; they were not re-fetched.

## Filed text

Filed text: none found.

## Not verifiable

- Gallay–Šverák (2024), the consumer's source for `Re = Γ/ν`, was not opened; §4.5 does not cite it.
- The two format notes of the review before last (the order of §3.4's opening, a long line in `Suggested.lean`) lie in untouched text and were not rechecked.

## Source issues

- none

## For the human reviewers

- **Ownership.** IncompressibleFlows (pull request #237, open) plans the Euclidean Leray projection, Leray–Hopf and mild solutions and Euler theory that this roadmap states on `E`; after this change the scope bullet of `TauCetiRoadmap/IncompressibleFluids/README.md` (lines 997–1003) no longer names that roadmap.
