<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44264#issuecomment-8017404962 -->
Red team round 1 pass b (claude) of 89744e7

Verdict: needs_changes

**Source independence:** 12 passages compared with 11 sources (GS24 twice, EFRS25, LLZ26, MZ24, CR26, JS24, CM25, Arnold1966, ISV26, Villani25, BGSS23), none shared beyond forced formulas and standard names (longest shared run 5 words, EFRS25 line 153); largest share GS24, 17 of 116 locator mentions; contents compared with GS24 (Sections 1–4 and appendices): independent, Layer 1 draws its seven sections from three papers and follows no section run of GS24.

**Research link:** The sections are the definitions in which GS24 (Gallay–Šverák 2024), HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25/OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 state their main theorems; README "Downstream consumers" and the theorem statements read in each source.

**Scope:** mainstream mathematics — analysis of fluid and kinetic PDE. Headline sources: Invent. Math. 237–245 (GS24, CM25, HHM25, CR26, ISV26, LLZ26), Ann. of Math. 198, 199 (BGSS23, MZ24), Duke Math. J. 174, 175, Acta Math. 234; venues read from the filed DOIs, not publisher pages; JS24, Villani25 arXiv-only beside refereed ISV26.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first fact of §2.1 says that restriction to an open subset preserves steady Euler flows, and the fourth Check of the same section is a counterexample.

   A consumer who cuts a flow down to a subdomain would take the restricted pair for a steady Euler flow in
   the sense of the section, which requires `u·ν = 0` on the whole boundary of the new domain. The fact (README
   lines 386–388) reads "Restriction to an open subset (keeping the boundary condition where the boundaries
   meet), the isometries … and the scaling … preserve steady Euler flows". Take `u = e₁`, `p = 0` on `Ω = ℝ²`:
   the boundary is empty, so this is a steady Euler flow. Its restriction to the unit disc has `u·ν = cos θ` on
   the circle and is, in the words of the fourth Check (lines 407–408), "not a steady Euler flow on the disc".
   The parenthesis only concerns `∂Ω′ ∩ ∂Ω`; nothing is said of the new boundary `∂Ω′ ∩ Ω`, and nothing asks
   `∂Ω′` to be empty or `C¹`. The smallest repair: "Restriction to an open subset `Ω′` whose boundary is empty
   or `C¹` and on which `u·ν = 0` (for instance `∂Ω′ ⊆ ∂Ω`, or `∂Ω′` made of streamlines) preserves steady
   Euler flows; on an arbitrary open subset the equations and the condition on `∂Ω′ ∩ ∂Ω` survive, the
   condition on `∂Ω′ ∩ Ω` need not (fourth Check)." On the instance: `e₁` on the disc fails `u·ν = 0`, so the
   repaired fact does not apply to it; the rotation `x^⊥` restricted from ℝ² to a disc about 0 passes
   (`u·ν = 0` on every circle about 0) and is the steady flow of the first Check.

2. **F02** (P2) The flat torus with its measure, the carrier of all of Layer 3 and of the phase space of §6.1, is restated in the Conventions and cited to no owner, although HardSphereDynamicsAndKineticLimits §1.3 defines it.

   An implementer of §§3.1–3.6 finds only "A flat torus is `𝕋 = ℝ^d/Λ` for a lattice Λ (Mathlib `IsZLattice`),
   with the Lebesgue measure of a fundamental domain, of total mass `|𝕋|`" (Conventions, README lines 70–72),
   and no *Needs* line of Layer 3 names a section that provides the quotient, its measurable structure or its
   measure; Mathlib's `IsZLattice` is a predicate on the lattice, not the quotient. So a second carrier would be
   built. HardSphereDynamicsAndKineticLimits §1.3 "Flat tori", on main, defines exactly this object: `FlatTorus L`
   for `L : Submodule ℤ E` with `[IsZLattice ℝ L]`, the quotient group with the quotient norm, the Borel
   σ-algebra and the `volume` that is the image of Lebesgue measure on a fundamental domain (total mass the
   covolume), with the fact that the integral of a periodic function is its integral over a fundamental domain
   and the measure-preserving identification of the unit case with `UnitAddTorus (Fin d)`; that roadmap is
   already a supplier here, and §6.1 (lines 1127–1128, "position space X equal to ℝ^d or a flat torus") uses
   the same object without a citation while the unit this package adds as its §10.6 is written on that
   roadmap's `X`. The values agree: for `Λ = 2ℤ × ℤ` both give total mass 2 (the supplier's second Check), and
   for `ℤ^d` both give 1, so the citation changes no formula of §3.1 (`|𝕋|⁻¹ Σ |c(ξ)|²` is still `‖f‖²_{L²}`).
   The smallest repair: in the Conventions say that the flat torus is `FlatTorus Λ` of
   HardSphereDynamicsAndKineticLimits §1.3 (and, in §6.1, that X is a flat position space of its §§1.1–1.3);
   add `HardSphereDynamicsAndKineticLimits §1.3` to the *Needs* lines of §§3.1 and 6.1 and to Layer 3's
   Dependencies paragraph, and list §1.3 under that supplier in the contracts.

3. **F03** (P2) The filed sentence "The converse fails: a weak solution need not be Gaussian-bounded" of the Boltzmann-equation entry is not carried.

   The filed text (board issue 41462, Layer 5, "Boltzmann equation", Check 3) ends its comparison of mild and
   weak solutions with that sentence; it is what tells a consumer that the two notions of §6.2 are not
   interchangeable for hard spheres. The third Check of §6.2 (README lines 1230–1233) carries the direction
   "mild ⇒ weak" and stops; the report of the package says the sentence was left out because it needs an
   existence theorem, and that the design lacked it. The filed text allows a check to be dropped when it is
   false or empty, and this one is neither. The half that needs no theorem can be stated as it stands, and the
   other half recalled: "The converse fails in general: the weak notion asks only `f ∈ L^∞([0, T); L¹₂)`, so a
   weak solution whose datum is not bounded by a Gaussian is not a mild solution of
   HardSphereDynamicsAndKineticLimits §10.3, whose definition forces the Gaussian bound on `f⁰`; that such
   weak solutions exist is part of the Cauchy theory, which this roadmap does not state." Instance: for
   `f₀(v) = (1 + |v|²)^(−(d+3)/2)`, which lies in `L¹₂` (`∫ (1 + |v|²) f₀ = ∫ (1 + |v|²)^(−(d+1)/2) dv < ∞`),
   `f₀(v) e^(β|v|²/2) → ∞` for every `β > 0`, so no solution with this datum satisfies §10.3's bound (its
   "Initial value" fact gives `f⁰` the bound almost everywhere).

**Summary.** Three findings (all P2), nine small corrections and four format notes. The whole README (1723
lines), the whole `Suggested.lean` (9 declarations), the three supplier units and the filed text were read
line by line; every formula and numerical Check was recomputed (values in the tables below). The four Lean
headlines are true as typed. The findings are: a "restriction" fact of §2.1 that the section's own fourth
Check refutes; the flat torus of Layer 3 and §6.1, restated in the Conventions although
HardSphereDynamicsAndKineticLimits §1.3 owns it; and one filed sentence of the Boltzmann-equation entry that
is not carried.

Source independence: 12 passages compared with 11 sources (GS24 twice, EFRS25, LLZ26, MZ24, CR26, JS24,
CM25, Arnold1966, ISV26, Villani25, BGSS23), none shared beyond forced formulas and standard names (longest shared run 5 words,
EFRS25 line 153); largest share GS24, 17 of 116 locator mentions; contents compared with GS24 (Sections 1–4
and appendices): independent, Layer 1 draws its seven sections from three papers and follows no section run of GS24.

Research link: The sections are the definitions in which GS24 (Gallay–Šverák 2024), HHM25, CCSV26, EHSX26,
EFRS25, LLZ26, MZ24, CR26, JS24, CM25/OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 state their main
theorems; README "Downstream consumers" and the theorem statements read in each source.

Scope: mainstream mathematics — analysis of fluid and kinetic PDE. Headline sources: Invent. Math. 237–245 (GS24, CM25, HHM25, CR26, ISV26, LLZ26), Ann. of Math. 198, 199 (BGSS23, MZ24), Duke Math. J. 174, 175, Acta Math. 234; venues read from the filed DOIs, not publisher pages; JS24, Villani25 arXiv-only beside refereed ISV26.

## C01 — In §4.2 the reflections of the horizontal variables are symmetries of the layer only when they preserve Λ.

The fact after the definition (lines 982–983) lists "the reflections of the horizontal variables" beside
"the isometries of `ℝ^(d−1)/Λ`". For `d = 3` and `Λ = ℤ(1, 0) + ℤ(0.3, 1)` the reflection `x₁ ↦ −x₁` sends
`(0.3, 1)` to `(−0.3, 1) = −0.6·(1, 0) + (0.3, 1)`, which is not in Λ, so the reflected solution lives on the
layer of the reflected lattice. §3.3 words the same point correctly ("the isometries of ℝ^d preserving Λ").
Say "the reflections of the horizontal variables that preserve Λ", or drop them, since the isometries of the
quotient contain those.

## C02 — The Check of §3.2 on the direction of the flow cites HardSphereDynamicsAndKineticLimits §3.4 for a "transport sign" that §3.4 does not state.

§3.4 there defines the free flow `S_t(X, V) = (X + π(tV), V)` and its group law; the sign with which a
density is transported, `W(t) = W⁰ ∘ T_{−t}` with the witness `W(t)(x, v) = W⁰(x − tv, v)`, is in that
roadmap's Conventions ("Transport sign") and its §8.1. The comparison is right (`φ_t = φ₀(· − tc)` is
`φ₀ ∘ S_{−t}`); cite the Conventions or §8.1 for the sign, and keep §3.4 for the flow. The contract entry
"§3.4 (free transport and its sign)" follows.

## C03 — §4.2 attributes the period cell `[0, H]^(d−1)` to OttoSeis2011, whose period cell is arbitrary.

The sentence "the height-H convention has buoyancy coefficient 1, period cell `[0, H]^(d−1)` and H as
parameter (OttoSeis2011 (1)–(4), §1.1; CM25 (1)–(6))" joins two conventions. OttoSeis2011 takes a horizontal
period cell of arbitrary side, written `[0, Λ]^(d−1)` in the definition of the average, and says its size
does not enter (OttoSeis2011 lines 59–60 and 138); the cell `[0, H]²` is CM25's (CM25 line 47). Attribute
the cell to CM25 alone; §4.3's "the papers' case is `C = [0, H]²`" is then CM25's case.

## C04 — The locator of the definition of a steady Euler flow in §2.1 supports the stream-function form only.

"(EHSX26, Sections 1.1–1.2, (1.1)–(1.4), pp. 2–3)" stands after the velocity–pressure definition with
`u·ν = 0`. EHSX26 (1.1)–(1.4) are the vorticity equation, the Biot–Savart relation with the Dirichlet
Laplacian, `{ψ, Δψ} = 0` with `ψ = 0` on the boundary, and `Δψ = F(ψ)` (EHSX26 lines 45–82); no pair
`(u, p)` appears there. Move the locator to the paragraph on the planar stream-function form, and let the
velocity–pressure definition rest on IncompressibleFluids §6.1 and
FluidInterfacesAndBoundaryLayersDictionary §1.2, which it already cites.

## C05 — §2.4 does not say that its notion is wider than the one the source words, and its "Equivalently" needs a sense.

EFRS25 calls locally radial the stationary solutions "obtained by patching together radial solutions with
disjoint supports" (EFRS25 lines 152–154), and the README reports this. The third Check then shows that the
tangent-discs field is locally radial in the section's sense and is not such a patching. A consumer stating
"not locally radial" should be told which of the two is meant: one sentence, "the notion of this section
contains the source's and is strictly wider (third Check); a field not locally radial here is not locally
radial there", would do. In the definition, "Equivalently, … `ψ_k(x) = A_k(|x − c_k|)` with
`A_k′(r) = r a_k(r)`" holds as written when `r a_k(r)` is locally integrable on the radii that `U_k` meets;
for a merely measurable profile such as `a(r) = |r − 1|⁻¹` on the annulus `1/2 < |x| < 2` there is no
stream function in `W^(1,1)_loc`. Add that hypothesis to the equivalent form.

## C06 — Three *Needs* lines cite whole layers of DifferentialGeometry where the text uses single items.

§3.2 needs "DifferentialGeometry Layers 3 and 12" and §5.1 "DifferentialGeometry Layer 12", while the
statements use item 3.5 (time-dependent flows), item 12.3 (divergence) and item 12.4 (the volume and
`d(ι_X dV) = (div X) dV`), as the body and the contracts say. A consumer reading the *Needs* line alone
cannot tell which of the dozens of items of those layers is a prerequisite. The items could be cited as
they are in the body (`DifferentialGeometry` items 3.5, 12.3 and 12.4), if the section check accepts that
supplier's bold item labels.

## C07 — §3.2 writes the two-time flow with the target time first, the reverse of the Tau Ceti declaration it names.

`X(s, t, x)` is "the position at time s of the particle that is at x at time t", as in IncompressibleFluids
§6.1; `TauCeti.timeDependentFlowOf X s t x` (`Geometry/Manifold/Flow/TimeDependent.lean`) is the value at
time `t` of the solution through `x` at time `s`, initial time first, as DifferentialGeometry item 3.5 says.
So the transported scalar `φ₀ ∘ X(0, t, ·)` is `φ₀ ∘ timeDependentFlowOf u t 0`. One sentence with the
constant-field witness (`timeDependentFlowOf c t 0 x = x − tc`) would keep an implementer from the reversed
composition that the second Check warns against.

## C08 — The energy identity of §3.2 rests on a Tau Ceti theorem that the section names only in prose and places in the wrong supplier section.

The fourth Check says the time derivative "is handled by the Gelfand-triple identity behind
IncompressibleFluids §4.1". In IncompressibleFluids that identity is a *Needs* item of §§4.3 and 4.4 and is
listed under its Tau Ceti contracts as `HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`
(`Analysis/Sobolev/WeakDeriv/GelfandTriple.lean`); §4.1 does not use it. Name the declaration in the Check
and on the *Needs* line of §3.2. (The step is sound: `uθ ∈ L²` gives `∂_tθ = κΔθ − div(uθ) ∈ L²(0, T; H⁻¹)`.)

## C09 — The scaling fact of §3.3 uses a scaling that IncompressibleFluids states for zero force.

"the scaling of the Conventions of IncompressibleFluids maps solutions on `ℝ^d/Λ` to solutions on
`ℝ^d/(λ⁻¹Λ)`": that Convention is stated for `f = 0`, and §3.3 has a force. With the force
`f_λ(x, t) = λ³ f(λx, λ²t)` the statement is true (each term of the momentum equation gains `λ³`); say so, or
cite the section on Reynolds numbers this package adds to IncompressibleFluids, whose first fact is the
forced form (`a = λ⁻¹`, `b = λ⁻²` gives the factor `a/b² = λ³`).

## N01 — Only the GS24 entry of the References says that locators are to the arXiv version, but every page number in the README is an arXiv page (MZ24 "p. 2", BGSS23 "p. 58"); say it once for the list. JS24 is listed without a venue.

## N02 — "gains with this roadmap" (Summary, twice) and "written with this roadmap" (Scope and contracts, three times) describe the change, not the mathematics, and are out of date once merged: "IncompressibleFluids §4.5 defines …" says the same.

## N03 — Eight *Needs* lines name the three added units by layer and title; when the units are on main they take the ids the Dependencies paragraphs already use (`IncompressibleFluids §4.5`, `HardSphereDynamicsAndKineticLimits §§9.7 and 10.6`).

## N04 — `neg_laplacian_kelvinStuart` carries `0 ≤ ε`, which its truth does not use (the computation gives `1 − ε²` for every `|ε| < 1`, e.g. `ε = −1/2` at the origin: `−Δψ = −0.75/0.25 = −3 = −e^(−2 log(0.5/√0.75))`); the hypothesis matches the README's range and may stay.

## Questions for the author

- HardSphereDynamicsAndKineticLimits' `Suggested.lean` declares the objects of some of its sections
  (`HardSphere.collisionOperator`, `HardSphere.IsMildBoltzmannSolution`). Should §10.6's collision increment
  come with a declaration there? I did not settle whether that file's practice is one declaration per
  section; no unit of the package has a Lean file.
- §3.4 says that on a flat torus the square-chart Sobolev space and §3.1's space agree. I did not find at
  the pin a statement that a flat torus carries the manifold structure that
  `TauCeti.SquareChartPartition` asks for; is the comparison meant for `UnitAddTorus` only?

## Gate output

    depcheck: 108 roadmaps, 494 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. The pull request changes only the package folder (README, Suggested.lean,
additions, reports, manifest).

## Declarations of Suggested.lean

No `variable` hypothesis is in scope (`variable {d : ℕ}` only); elaborated types compared with the README.

| declaration | context | instances and values | result |
| --- | --- | --- | --- |
| `axisymmetricBiotSavartKernel` (def) | none | `s = 1`: 0.3931751 by quadrature | real body |
| `axisymmetricBiotSavartKernel_eq_legendre` | `0 < s` | `s = 1`, `k = 2/√5`: left 0.3931751484, right 0.3931751484; with `K`, `E` read at modulus `k² = 0.8`: −0.1770256; `legendreK k = ∫₀^(π/2) (1 − k² sin²θ)^(−1/2)` at the pin (modulus) | true; equals README §1.4 |
| `kelvinStuart` (def) | none | `ε = 1/2`, origin: `log √3 = 0.549306` | real body |
| `neg_laplacian_kelvinStuart` | `0 ≤ ε < 1` | `FΔF − |∇F|² = 1 − ε²`; `ε = 0`: `−sech²y`; `ε = 1/2`, origin: `−1/3` both sides; `cosh y + ε cos x ≥ 1 − ε > 0` | true |
| `halfAngleMoment` (def) | `{d}` | `d = 3`, `B = r/4`: `Λ = (r/4)·2π·∫₋₁¹ (1 − c)/2 dc = πr/2` | real body |
| `pairingKernel` (def) | `{d}` | `d = 2`, `v = (1,0)`, `w = (−1,0)`, `φ = v₁v₂`: bracket `±sin θ (cos θ − 1)` | real body |
| `abs_pairingKernel_le` | measurable `B`, `φ` differentiable, `∇φ` M-Lipschitz, `v ≠ w`, `Λ ≠ ∞` | same instance: bound `4 sin²(θ/2) ≥ |sin θ|(1 − cos θ)`; `d = 1`: `σ = k̂` gives bracket 0, `σ = −k̂` gives `φ(w) − φ(v)`, weight 1, bound holds; `d = 0`: no `v ≠ w`; `B = ∞` on a null set: `toReal` 0 | true in every `d` |
| `landauKernel` (def) | `{d}` | `z = 0`: 0; `a(z)z = 0` | real body |
| `sum_fderiv_landauKernel` | `z ≠ 0`, `α` differentiable at `‖z‖` | `d = 3`, `α = r^(−1.3)`, `z = (0.4, −0.7, 0.9)`: `(−0.62555, 1.09472, −1.40749)`; with `d` for `d − 1`: first component −0.93833; `d = 1`: both sides 0 | true |

Padding: none found (no declaration is one tactic from the library; none restates a definition). Headlines
listed by the README Summary: the four above, all stated.

## README targets: the adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: σ- and ω-representations | `v = (1,0)`, `v_* = (−1,0)`, `ω = (1,−1)/√2` | `σ_ω`: `v′ = (0,1)`; `σ = k̂ − 2⟨k̂,ω⟩ω = (0,1)` | agree | — |
| Conventions: Maxwellian | `d = 1`, `ρ = 2`, `T = 1` | `2/√(2π) = 0.79788` | true | — |
| 1.1 axisymmetric fields | `x`, `x^⊥`, constant `b`, `e₁` in ℝ³ | `(u_r, u_θ) = (r, 0)`, `(0, r)`; `−b ≠ b`; div 2, 0; ω 0, 2 | true | — |
| 1.2 swirl | `ΓK₂`, Lamb–Oseen, `x^⊥` | `u_θ = Γ/(2πr)`; circulation `Γ(1 − e^(−r²/4νt))`; centripetal term `r` against `(u·∇)u = −x` | true | — |
| 1.3 no swirl | `(0,0,r²)`, strain, reflection in `{x₂ = 0}` | curl `(2x₂, −2x₁, 0) = −2r e_θ`; `r⁻¹∂_r(r²) − 2 = 0`; `u(Sx) = −Su(x)` | true | — |
| 1.4 Stokes stream function, `F` | `U e_z`; `s = 1, 100, 0.01`; weighted counterexample | `ψ = Ur²/2`, equation 0; `F` = 0.393175, 1.52510e−3 (vs 1.57080e−3), 2.38961 (vs 2.38203); weighted integral `≤ 5/3`, `∫ z^1.2/2 = ∞` | true | — |
| 1.4 reduction of the 3D law | kernel `(rr′/4π)∫cos θ/|x − x′|` | `= (2π)⁻¹√(rr′)F(s)` after `θ = 2a` | true | — |
| 1.5 point vortices | one vortex; pair; `Γ₂ = −Γ₁`; `N = 4` | `(iΓ/2π) z/|z|²`; `ẇ = (i/2π)(Γ₁ + Γ₂)w/|w|²`; speed `|Γ₁|/(2πd)`; `(i/2π)π = i/2` matches HHM25 (1.2) | true | — |
| 1.6 filaments | circle of radius `r₀` | impulse `½Γ·2πr₀² e₃` | true | — |
| 1.7 Kelvin–Saffman | `Γ = 4π`, `r₀ = νt = 1` | `½(1 − γ + log 2) = 0.5579658`; `V = 0.828329`; `∫₀^t V = tV + Γt/(8πr₀)` | true | — |
| 2.1 restriction fact | `e₁` on ℝ² restricted to the unit disc | `u·ν = cos θ ≠ 0` | false as stated | R01 |
| 2.1 stream-function form | `u = (−2y, 1)` on the strip | `∮Δψ ψ_x = 4π`; `(y₂ − y₁)4π` both sides of the strip identity; `(u·∇)u = (−2, 0)` | true with its hypotheses | — |
| 2.2 planar MHD and weak form | `ψ = y`, `φ = f(x − t)`; `ψ = ty`; annulus `c(t) log r` | `{ψ,φ} = −f′ = ∂_tφ`; first identity `∫∫f′η − ∫∫f′η = 0`; `∮G₁ = 2π`; circulation `−2πc′` | true | — |
| 2.3 Kelvin–Stuart | `ε = 0`, `ε = 1/2` at origin; un-normalised variant | `−sech²y`; `−1/3`; variant: Laplacian `1/3` vs `e^(−2ψ) = 0.4444` | true | — |
| 2.4 locally radial | two discs; tangent discs; square | `P = −(1 − r²)³/6`, `P′ = r(1 − r²)²`; `P ∈ L¹_loc` since `∫r|P| = ∫s³a²/2`; normal jump `∓x₂` | true; sense of "Equivalently" | C05 |
| 2.5 Rayleigh operator | Couette; `k = 1` on `[0,1]` | multiplication by `y`; `‖Δ_k⁻¹‖ = 1/(1 + π²) = 0.0920` | true | — |
| 2.6 inviscid damping | linearised Couette, `e^(−y²)`; Kelvin–Stuart | `ω̂ = √π e^(−η²/4)`; `‖ω₁‖ = (π/2)^(1/4)`; `ψ_ε − ψ₀ = ε cos x/cosh y + O(ε²)` | true | — |
| 3.1 Sobolev norms | `e^(2πix)`, `s = 1`; `d = 2`, `k = 2`, `2πξ = (1,1)` | `1 + 4π² = 40.478` vs library 2; weights 6 and 9; `1 + n² ≤ 1 + 4π²n² ≤ 4π²(1 + n²)` | true | carrier: R02 |
| 3.2 transport, advection–diffusion | shear; constant `c`; `u = 0` | `φ₀(x − tU(y), y)`; `φ₀(· − tc)`; `e^(−4π²κ|ξ|²t)`; `∂_tθ ∈ L²H⁻¹` | true | C02, C07, C08 |
| 3.3 Leray–Hopf on tori | Fourier mode `a ⊥ ξ`; constant test fields | `(u·∇)u = 0`, `Δu = −4π²|ξ|²u`; mean changes by `∫∫f` | true | C09 |
| 3.4 exponential mixing | shear with `sin 2πy`; `s′ = 0` universal; interpolation | stationary; `‖e‖_{H^(−s)} > 0`; rate `γs/s₁` from `‖·‖_{H^(−s)} ≤ ‖·‖^(s/s₁)_{H^(−s₁)}‖·‖^(1−s/s₁)_{L²}` | true | — |
| 3.5 anomalous dissipation | `u = 0`; Lipschitz `u`; `u = ∇^⊥H`, datum `H` | `≤ κT‖∇θ_in‖²`; `e^(2‖∇u‖T)` factor; `‖(θ − H)(T)‖² + 2κ∫‖∇θ‖² = 2κ∫∫∇θ·∇H` | true | — |
| 3.6 Batchelor law | `|k|⁻²`, `N = 100`; dyadic; cubes | `Σ − 2π log N = 2.58509`; one pair per shell; `log(√d N) ≤ 2 log N` for `N ≥ √d` | true | — |
| 4.1 Ra, Pr | rescaling `(a, b, c)` | `(a/b²)(1/c)(c)(a³)/(a⁴/b²) = 1`; doubling depth ×8 | true | — |
| 4.2 Rayleigh–Bénard | conduction state; height-H rescaling; pressure elimination | `∇p = Ra(1 − x_d)e_d`; factors `H³`, `H²`; `Δ²u_d = −RaΔ′T`, sign of CM25 (5) | true | C01, C03 |
| 4.3 long-time average | `sin(log(1 + t))`, `t₀ = 10⁵` | mean −0.68186; limsup `√2/2` | true | — |
| 4.4 Nusselt number | conduction at height H | `Nu = 1/H`, `Nu_phys = 1`; `u′_dT′ − ∂′_dT′ = H(u_dT − ∂_dT)` | true | — |
| 5.1 L² distance | circle; disc | `|a|√(2π)`; `π√(π/2) = 3.9374`, `√(2π) = 2.5066` | true | — |
| 6.1 collision operator, `K_φ` | Check 4 instance; `B = θ⁻²`; hard spheres `d = 3` | bracket order θ³; `∫θ⁻²|cos θ sin θ| = ∞`; both integrals 1.83744; totals `πr` (d = 3), `2r` (d = 2) on both sides | true | carrier: R02 |
| 6.2 homogeneous equation | Maxwellian, `Λ ≤ C(r^(−a) + r^m)` | `∫₀ r^(d−a) dr < ∞` iff `a < d + 1` | true; filed converse missing | R03 |
| 6.3 momentum transfer | `θ^(−2−2s)`; Rutherford; `(1 + c)⁻¹`; `α ≡ 0` | integrands `θ^(1−2s)`, `θ⁻¹`; `∫(1 − c)dc < ∞` vs `∫(1 − c)/(2(1 + c)) dc = ∞` | true | — |
| 6.4 Landau kernel | as in the Lean table; trace | `(d − 1)α|z|²` | true | — |
| 6.5 linearised operator | Maxwellian background; swap | `K_ψ(v, v_*) + K_ψ(v_*, v) = ∫BΔψ dσ` | true | — |
| 6.6 Boltzmann–Langevin | `V(a,b) = U^*(T − b, T − a)` | `V(a,b)V(b,c) = V(a,c)` from `U^*(t,s) = U^*(r,s)U^*(t,r)` | true | — |
| 6.7 tilted equation | derivative of `H(φ, p)` in `p` | `½∫φφ_*e^(Δp)Δ(δp) = ∫δp[φ′φ′_*e^(−Δp) − φφ_*e^(Δp)]` | true; sign of BGSS23 (1.4.6) | — |
| 6.8 Landau equation | `φ = |v|²`; Coulomb | `2 tr a + 2b·z = 0`; `div b = −8πδ₀`; `−∂_ij(−Δ)⁻²` has kernel `a_ij/(8π)` | true | — |
| added unit: Reynolds numbers | `(a, b)` rescaling; Lamb–Oseen | every term gains `a/b²`; `(1 − e^(−1/4))/(2π) = 0.035205` | true | — |
| added unit: Maxwellians of every mass | `M_{1,0} + M_{2,0}`, `d = 2` | `0.213632 × 0.477465 = 0.102002` vs `0.317015² = 0.100498`; second moment 5 | true | — |
| added unit: collision increments | `ψ = v₁²`; weak form | `Δψ = −1/2`, `+1/2` at the image under Θ; `¼ + ¼ = ½` | true | — |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes, main | yes: vorticity, `J`, flow maps with `det = 1`, classical Euler solutions | — |
| 1.2, 1.4, 1.5 | IncompressibleFluids §6.2 | yes, main | yes: `K₂`; the 3D law for `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²`, the hypotheses §1.4 repeats | — |
| 1.2 | IncompressibleFluids §4.3 | yes, main | yes: Lamb–Oseen velocity, in its first Check | — |
| 1.7 | IncompressibleFluids Layer 4 (Reynolds numbers; id 4.5 in the Dependencies) | layer on main; unit in the package, id 4.5 free on main | yes: `Re_Γ = Γ/ν` | N03 |
| 3.2 | IncompressibleFluids §1.1 | yes, main | yes: weak divergence | — |
| 3.2, 3.3 | IncompressibleFluids §4.1 | yes, main | yes: the weak identity and the Leray–Hopf conditions; not the Gelfand identity | C08 |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes, main | yes: the Navier–Stokes equations, classical solutions | — |
| 1.1, 1.2 | CompressibleEulerEquations §§1.2 and 1.3 | yes, main | yes: invariance for `w ∈ E`, a linear isometry `R` and `a`, used at `w = 0`, `a = 0` | — |
| 3.1 | CompressibleEulerEquations §4.1 | yes, main | yes: `‖u‖² = Σ_{|α|≤k}∫_F|∂^αu|²` | — |
| 1.4 | EllipticIntegrals §1.1 (and Conventions) | yes, main | yes: modulus convention, integrability | — |
| 2.1, 2.3, 2.5, 2.6, 4.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes, open head | yes: slabs, the channel, `J = ℝ` "the periodic plane" | — |
| 2.1, 2.5, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §1.2 | yes, open head | yes: no-penetration; the flow past a disc and the uniform flow as Checks | — |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §1.3 | yes, open head | yes: pointwise form `u = b` on the boundary | — |
| 2.1, 2.4, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes, open head | yes: velocity–pressure form, walled domains, stationary solutions | — |
| 2.1, 2.5, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.2 | yes, open head | yes: shears and their profiles | — |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §2.4 | yes, open head | yes: `−Δu + ∇p + λu = F`, `div u = 0`, no-slip, on an open set | — |
| 2.1, 2.3 | FluidInterfacesAndBoundaryLayersDictionary §6.1 | yes, open head | yes: `−Δψ = γ ∘ ψ`, steady convention | — |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes, main | yes: `∂_tB = curl(v × B)`, Lorentz force | — |
| 2.5 | PDE §4.2 | yes, main | yes: `existsUnique_isWeakSolutionDirichlet` for coercive forms | — |
| 3.2 | DifferentialGeometry Layers 3 and 12 | yes, main (items 3.5, 12.3, 12.4) | yes | C06, C07 |
| 5.1 | DifferentialGeometry Layer 12 | yes, main (item 12.4) | yes | C06 |
| 3.2 | HardSphereDynamicsAndKineticLimits §3.4 | yes, main | the flow yes; the sign is in its Conventions and §8.1 | C02 |
| 3.4 | ClassicalErgodicTheory §3.6 | yes, main | yes: `IsExponentiallyMixing μ θ` for Hölder observables | — |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2 | yes, main | yes: cube projections; the torus in §3.2 | — |
| 3.6 | StochasticCalculus §1.1 | yes, main | yes: construction of Brownian motion | — |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes, main | yes: Stokes on bounded Lipschitz domains, `u ∈ H¹₀` | — |
| 5.1 | GeometricTopology §3.1 | yes, main | yes: `TauCeti.Diff I M ∞` as a topological group | — |
| 5.1 | OptimalTransport §§5.9 and 7.4 | yes, main | yes; §7.4 asks a connected compact `C³` boundaryless manifold, as the Check says | — |
| Conventions, 6.1, 6.7 | HardSphereDynamicsAndKineticLimits §2.1 | yes, main | yes: `σ_ω` | — |
| 6.1, 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes, main | yes: Θ, the swap, the sphere measure | — |
| 6.1, 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §10.2 | yes, main | yes: kernel `⟨w − v, ω⟩₊` on the sphere, weak form with `¼` | — |
| 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §10.3 | yes, main | yes: mild solutions with a Gaussian bound; `Q ≡ 0` in dimension 1 in its Checks | — |
| 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §3.4 | yes, main | yes: free transport | — |
| 6.8 | HardSphereDynamicsAndKineticLimits §9.1 | yes, main | yes: `M_{β,u} = (β/2π)^(d/2) e^(−β|v − u|²/2)` | — |
| 6.1, 6.2, 6.8 | HardSphereDynamicsAndKineticLimits Layer 9 (Maxwellians of every mass; id 9.7) | layer on main; unit in the package, id 9.7 free | yes | N03 |
| 6.1, 6.5, 6.6, 6.7 | HardSphereDynamicsAndKineticLimits Layer 10 (collision increments; id 10.6) | layer on main; unit in the package, id 10.6 free | yes | N03 |
| 3.1–3.6, 6.1 | (none: the flat torus) | HardSphereDynamicsAndKineticLimits §1.3 defines it | not cited | R02 |
| 6.6 | ExponentialIntegrators §1.1 | yes, main | yes: `IsEvolutionFamily` for `s ≤ r ≤ t` | — |
| 6.6 | WienerChaosAndMalliavinCalculus §1.1 | yes, main | yes: `IsGaussianProcess`, isonormal processes | — |

## Verified sound

- Declarations read: 9 of 9, each against its README statement and its elaborated type; no lost binder; no
  `set_option`, no `lemma`, no sorry'd data; module docstring names the four headlines.
- Targets read: 32 sections (Layers 1–6) and the Conventions, plus the three added units; 39 rows computed above.
- Locators verified in the cached texts: 87 (GS24 13, CCSV26 5, HHM25 4, EHSX26 4, EFRS25 3, LLZ26 6, MZ24 5,
  CR26 6, JS24 6, OttoSeis2011 4, CM25 5, Arnold1966 3, ISV26 4, Villani25 4, BGSS23 11,
  GuillenSilvestre2025 4); two do not support what stands before them (C03, C04).
- Checks tested: all 144 read; the numerical ones recomputed and reproduced to the digits printed (values
  in the table above), the algebraic ones re-derived by hand, those that state linearity or an invariance
  accepted on inspection; none false, none vacuous.
- Sibling citations checked: 39 rows above, 16 suppliers, each opened on main or at the open head; pinned
  declarations opened: the 18 of Tau Ceti named in the contracts, all present in the files given, and 12 of
  Mathlib; the remaining Mathlib names (`Orientation.rotation`, `crossProduct`, `intervalIntegral` and the like)
  are standard and were not opened.
- Supplier units: ids 4.5, 9.7 and 10.6 are free on main; each unit follows from the sections on its needs
  line; the source locators of the third, BGSS23 (1.2.2) and (1.3.6), read `((w − v)·ω)₊` and
  `((v₁ − v₂)·ω)₊` (BGSS23 lines 306–310 and 434–438), as the unit says; no record line, no gap.
- Ownership: no other roadmap on main or open states the Stokes stream function, the point-vortex system,
  Kelvin–Stuart vortices, the Rayleigh operator, anomalous dissipation, the Batchelor law, the Nusselt
  number, the Landau kernel or the Reynolds number (searched by object).
- The filed citations of PlanePotentialFlowAndLift and IncompressibleFlows are not carried, as the package's
  report records: the first is neither on main nor in the merge order, the second may not be cited.

Filed text: 31 sections compared (29 definitions, "Builds on", "Rules"); departures: R03

## Not verifiable

- Published versions: every locator was checked in the arXiv or preprint text the manifest names; the
  numbering of the journal versions was not compared.
- LLZ26, CM25 and Villani25 are image-only files read by OCR; equation numbers and running heads are
  legible, some displayed formulas are not, and I could not render the pages.
- The claim of §3.4 that the square-chart space on a flat torus is §3.1's space (see the Questions).
- Whether `TauCeti.riemannianVolume` and `TauCeti.Diff` cover manifolds with boundary at the pin, as §5.1
  uses them, was not opened beyond the declarations' existence.
- The venues of the sources on publisher pages (the pages redirected to a sign-in).

## Source issues

- **Misprint** in CR26 at Corollary 1.4, p. 3: the source says the limits of the truncated second moment lie between multiples of the first power of the L² norm of the forcing times log N; it should be the squared norm, the middle term being quadratic in the forcing; affects a stated result.
- **Misprint** in Villani25 at Remarks 4.1, before (4.11), p. 30 (read by OCR): the source says the Jacobian from ω on a hemisphere to σ is the (d−2)-th power of twice the half-angle sine, giving half the relative speed in dimension 3; it should carry 2 to the power d−1, giving a quarter; affects nothing.

## For the human reviewers

- Two sources are arXiv-only as far as I could read: JS24 (arXiv 2409.03599, no journal reference on its arXiv page) carries §3.5, and Villani25 (lecture notes, arXiv 2501.00925) is the locator of the `K_φ` bound of §6.1.
- OttoSeis2011 was read from the authors' institute preprint server (preprint 2011_6), which the manifest classes "institutional"; the README cites J. Math. Phys. 52.
- An open draft pull request (IncompressibleFlows) plans periodic transport and Leray–Hopf solutions; this roadmap states its own in §§3.2–3.3 because that roadmap may not be cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "89744e755f1c02b39c86aabde25b16088dc3d7e5", "job": "RT-FluidMechanicsAndKineticTheoryDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
