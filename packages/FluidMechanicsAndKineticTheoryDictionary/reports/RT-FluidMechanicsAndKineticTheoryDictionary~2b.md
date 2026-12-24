<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44264#issuecomment-8019500985 -->
Red team round 2 pass b (claude) of ec31ede

Verdict: needs_changes

**Source independence:** 9 passages compared with 5 sources (MW99, ISV26, CR26, JS24, GS24), none shared beyond formulas and standard names; largest share GS24, 17 of 122 locator mentions; contents compared with GS24 (Sections 1, 2.1–2.4, 3.1–3.8, 4.1–4.9): independent, Layer 1's seven sections draw on GS24's introduction and §2.1, on CCSV26 and on HHM25, and follow no run of GS24's sections.

**Research link:** The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25 and OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 (2011–2026) state their main theorems, section by section as the README's "Downstream consumers" lists; rests on the README and on the theorem statements read in CR26, JS24, ISV26 and GS24.

**Scope:** mainstream mathematics — analysis of fluid and kinetic PDE; headline notions stated in Invent. Math. 237–245, Ann. of Math. 198 and 199, Duke Math. J. 174–175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. H. Poincaré 16; venues taken from the filed DOIs and the manifest, not publishers' pages; JS24 and Villani25 are arXiv texts beside refereed ISV26, CR26.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The fact of §2.6 that a divergence-free perturbation satisfying no-penetration has `⟨U^y⟩ = 0` is false on the periodic strip

   A consumer who uses the fact to read the second damping condition as "the decay of the nonzero modes of the
   vertical component" is told something untrue on the strip, where there is no wall. The fact (README lines
   660–663) gives as its reason that `⟨U^y⟩`, whose derivative in y vanishes, "vanishes on a wall or, on the
   strip, is square-integrable"; nothing in the section makes it square-integrable. Take the shear
   `(u(y), 0)` with `u = tanh` on `(ℝ/2πℤ) × ℝ` and, for a constant `c ≠ 0`, the field
   `v(t, x, y) = (u(y − ct), c)` with `p = 0`: `∂_t v₁ = −c u′(y − ct)` and `div(v₁ v) = c u′(y − ct)`, so it is a
   velocity–pressure solution of FluidInterfacesAndBoundaryLayersDictionary §2.1 with zero force (that
   section asks only `v ∈ L²_loc`), and no-penetration is empty. Its perturbation `U(t) = (u(y − ct) − u(y), c)`
   is divergence-free and has `⟨U^y⟩ = c`. The smallest repair is the missing hypothesis: "… and it vanishes on
   a wall or, on the strip, when `U^y(t) ∈ L²(Ω)`, as the second condition requires for large t". On the
   instance `‖U^y(t)‖_{L²(Ω)} = ∞`, so the repaired fact does not apply to it, and the definition rightly says
   that this solution does not damp.

2. **F02** (P2) The classical solutions of §6.2 satisfy the equation "pointwise", and for a kernel without Grad's cutoff §6.1 gives `Q(f, f)` no value at a point

   A consumer stating the theorem the section is written for (ISV26 Theorem 1.1, for inverse power laws) has no
   definition to cite. §6.2 (README lines 1244–1245) calls classical a nonnegative f, `C¹` in t, smooth and
   rapidly decaying in v, "satisfying it pointwise", for any kernel of §6.1. §6.1 defines `Q(g, f)(v)` as a
   function only under Grad's cutoff and otherwise as a distribution on `W^(2,∞)` (lines 1174–1180). For the
   kernel `B = θ⁻²` in `d = 2` of §6.1's own fourth Check, `f′f′_* − ff_*` is of order θ on the circle for a
   smooth f that is not a Maxwellian, so `∫ B |f′f′_* − ff_*| dσ` diverges like `∫ θ⁻¹ dθ`, as that Check
   computes for `φ(v′) − φ(v)`: the integral that "pointwise" would name does not exist. The fourth Check of
   §6.2 ("by the cutoff identity of §6.1 applied to the truncations of B") relies on a value that is nowhere
   defined. The smallest repair is in the defining sentence: for a cutoff kernel the equation holds at every
   point; under the non-cutoff integrability it holds in the sense that, with the integrability of the weak
   notion, `∫ ∂_t f(t) φ dv = ⟨Q(f(t), f(t)), φ⟩` for every t and every `φ ∈ W^(2,∞)`, that is, the distribution
   of §6.1 is the function `∂_t f(t)`. On the instance the right side is defined (Λ is finite and constant, and
   the bound on `K_φ` applies); for cutoff kernels the two readings agree by §6.1's identity
   `⟨Q(g, f), φ⟩ = ∫ Q(g, f) φ`; a Maxwellian satisfies both (first Check); and the fourth Check becomes an
   integration in t.

**Summary.** Two findings (both P2), four small corrections and two format notes. All five findings of
round 1 are repaired at this head and no repair introduced an error (table below). The whole README
(1781 lines), the whole `Suggested.lean` (9 declarations), the three supplier units and the filed text were
read again line by line and every formula and numerical Check recomputed; the four Lean headlines are true
as typed. The two new findings are of a class round 1 did not test (a stated fact and a definition taken at
the full generality of their own section): a fact of §2.6 that is false on the periodic strip, and the
classical solutions of §6.2, whose "pointwise" equation has no meaning for the non-cutoff kernels the
section is written for.

Source independence: 9 passages compared with 5 sources (MW99, ISV26, CR26, JS24, GS24), none shared beyond formulas and standard names; largest share GS24, 17 of 122 locator mentions; contents compared with GS24 (Sections 1, 2.1–2.4, 3.1–3.8, 4.1–4.9): independent, Layer 1's seven sections draw on GS24's introduction and §2.1, on CCSV26 and on HHM25, and follow no run of GS24's sections.

Research link: The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25 and OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 (2011–2026) state their main theorems, section by section as the README's "Downstream consumers" lists; rests on the README and on the theorem statements read in CR26, JS24, ISV26 and GS24.

Scope: mainstream mathematics — analysis of fluid and kinetic PDE; headline notions stated in Invent. Math. 237–245, Ann. of Math. 198 and 199, Duke Math. J. 174–175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. H. Poincaré 16; venues taken from the filed DOIs and the manifest, not publishers' pages; JS24 and Villani25 are arXiv texts beside refereed ISV26, CR26.

## The findings of round 1 at this head

| round-1 finding | repaired passage at this head | status | witness recomputed |
| --- | --- | --- | --- |
| pass a F01 = pass b F03: the filed sentence "the converse fails" of the Boltzmann-equation entry was not carried | §6.2, third Check: "The converse fails: a weak solution need not be Gaussian-bounded. In `d = 3` the datum `f₀(v) = e^(−|v|)` …" | repaired | `∫(1 + |v|²)e^(−|v|) dv = 4π(2 + 24) = 104π`; `e^(−|v|)e^(β|v|²/2) → ∞`; the supplier's §10.3 "Initial value" gives the datum the Gaussian bound; MW99 Theorem 1.1 is on printed p. 470 for data in `L¹₂(ℝ³)`, hard potentials with cutoff, and Elmroth's bound is recalled on the same page (MW99 lines 84–91, 104–105, 112–114) |
| pass a F02: Γ of the Reynolds unit was a line integral round an unspecified curve | `additions/reynolds-numbers.md`: "let Γ be its total circulation, the flux of the vorticity through a cross-section of the whole vortex … `Γ = ∫_{ℝ²} ω dx`" | repaired | Lamb–Oseen: `∫ (Γ/(4πνt))e^(−|x|²/(4νt)) dx = Γ`; circle of radius `√(νt)`: `(1 − e^(−1/4))Γ = 0.2212Γ`; `(1 − e^(−1/4))/(2π) = 0.0352049` |
| pass a F03: `φ_t = φ₀ + gB_t` asserted for a shear | §3.6, last Check: "For a shear `(U(y), 0)` (§3.4) g is constant along the flow, so `φ_t = φ₀ ∘ X(0, t, ·) + g B_t` … `≥ t‖g‖²`" | repaired | `e^(i(x − t sin y)) = Σ_n J_n(t)e^(i(x − ny))`; modes `(1, −n)` with norm ≤ 1: `n = 0` only; squared norm `J₀(t)²‖φ₀‖²` |
| pass b F01: restriction to an open subset said to preserve steady Euler flows | §2.1, first fact: "if `Ω′ ⊆ Ω` is open, with boundary empty or a `C¹` hypersurface with unit normal ν′, and `u·ν′ = 0` on all of `∂Ω′`, then …" | repaired | `e₁` on the unit disc: `u·ν′ = cos θ`, excluded; `x^⊥`: `x^⊥·x = 0`, included |
| pass b F02: the flat torus restated with no owner | Conventions: "the flat torus `FlatTorus Λ` of HardSphereDynamicsAndKineticLimits §1.3, with its quotient norm, its Borel σ-algebra and its measure …"; *Needs* of §§3.1 and 6.1 | repaired | §1.3 on main defines `FlatTorus L` for `L : Submodule ℤ E` with `[IsZLattice ℝ L]`; covolume of `2ℤ × ℤ` is 2 in its second Check and in the Conventions |

The small corrections of round 1 that were applied (§1.1 radial fields, §2.3 bound, §2.4 equivalent form,
§3.2 flow order and Gelfand triple, §3.3 forced scaling, §4.2 reflections and period cell, §5.1 paths, the
locator of §2.1) were each reread and recomputed; rows of the table of targets below. None introduced an
error.

## C01 — "The shell-by-shell law implies the cumulative one" (§3.6, third Check) needs finite second moments of the low modes

The shell-by-shell law is asked "for large K" only, and for a measure μ on distributions the section assumes
no moments (the process form does: "with finite second moments"). A measure whose coefficient at one low
mode has infinite variance and whose high shells are `≍ K⁻¹` satisfies the shell-by-shell law and fails the
upper bound `C log N`. Add "for a measure with `E|φ̂(ξ)|² < ∞` for every ξ" to the Check, or to the
definition of the law for measures.

## C02 — The Nusselt number of §4.4 is defined "for a solution of §4.2", which includes two cases where the average of §4.3 does not exist

§4.2 allows `Λ = 0` (the unbounded layer) and a finite time interval `[0, T)`; §4.3 defines `⟨·⟩` with a
period cell of the horizontal lattice and a limit `t₀ → ∞`. Say in §4.4 that the solution is global in time
on a layer with a lattice Λ (the filed entry on the long-time average already says "on a horizontally
periodic layer").

## C03 — The filed sentence "the support of v is the union of the closures of the `U_k`" is false, the README rightly corrects it, and the reports record the entry as "same"

In its entry "Locally radial flow" of Layer 2 (board issue 41462) the filed text says the support is the
union of the closures; with one set `U = ℝ²` and `a = (1 − r²)₊` the support is the closed unit disc. §2.4
(line 549) says "is then contained in", which is true. The table of the filed text in the package's report
and in the round-1 repair should carry the row as corrected by this remark, with the filed wording beside
the README's, so that a later port does not put the filed wording back.

## C04 — §6.1 cites ISV26 (1.1) for the bilinear operator `Q(g, f)`; ISV26 (1.1) is the quadratic operator

ISV26 (1.1), p. 1, writes the operator with one function, `(f(w′)f(v′) − f(w)f(v))B` (ISV26 line 44); the
bilinear form with `g′_* f′ − g_* f` is not in that display. Say "(the quadratic case `g = f` is ISV26 (1.1),
p. 1)", so that a reader does not look there for the order of the two arguments, which the weak form of the
section fixes.

## N01 — The unit added to IncompressibleFluids Layer 4 now needs §6.1 of that roadmap's Layer 6, while the Dependencies paragraph of its Layer 4 reads "Layers 1–3; PDE §6.1"; the need is listed and closes no cycle (§6.1 needs §1.3 only). It could be avoided by writing the three-dimensional vorticity as "`curl u`" with Mathlib's `crossProduct`, as §1.3 of this roadmap does.

## N02 — In §4.2 the letter T is both the end of the time interval `[0, T)` and the temperature of the triple `(u, T, p)` in one sentence (line 995).

## Questions for the author

- §3.4, second fact: "On a flat torus the two definitions agree". At the pin
  `TauCeti.SquareChartPartition.memSobolev_iff_forall_isLocallySobolevAt` gives the local description on a
  manifold, and no flat torus with a manifold structure exists in the pinned Tau Ceti (the flat torus is a
  target of HardSphereDynamicsAndKineticLimits §1.3, a normed group with a measure). Which section is to
  provide the smooth structure on `FlatTorus Λ` that the comparison needs? I could not settle whether one
  is planned; this stopped me from checking the fact.

## Gate output

    depcheck: 108 roadmaps, 494 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. FluidInterfacesAndBoundaryLayersDictionary stands immediately before this
roadmap in the merge order and is an open pull request that adds a new roadmap folder. The pull request
changes only the package folder (README, `Suggested.lean`, `additions.json`, the three units, the manifest,
the metadata and the reports).

## Headline theorems and padding

The headlines are the four facts of the Summary: the elliptic form of the axisymmetric Biot–Savart kernel
(§1.4), the Liouville equation of the Kelvin–Stuart function (§2.3), the bound on the pairing kernel (§6.1)
and the divergence of the Landau kernel (§6.4). All four are stated, with the five definitions they need;
the module docstring says that none is unstatable. None is one tactic or one library lemma from the pins,
none restates a definition, none mirrors a numerical Check. No statable headline is absent.

## Declarations of Suggested.lean

Context: `variable {d : ℕ}` only, no hypothesis in scope; the elaborated types recorded for this head were
compared with the README statements, no binder is lost.

| declaration | context | instances and values | result |
| --- | --- | --- | --- |
| `axisymmetricBiotSavartKernel` (def) | `s : ℝ` | `s = 1`: 0.3931751; `s = 100`: 0.0015251; `s = 0.01`: 2.389613 (midpoint rule, 20000 nodes) | real body, §1.4's F |
| `axisymmetricBiotSavartKernel_eq_legendre` | `{s}`, `0 < s` | right side at `s = 1, 100, 0.01`: 0.3931751, 0.0015251, 2.389613; `2/k = √(4 + s)`, `2/k − k = √(4 + s) − 2/√(4 + s)`; with K, E read at the parameter `k² = 0.8`: −0.177026; the pinned `legendreK k = legendreF (π/2) k` takes the modulus | true; equals §1.4 |
| `kelvinStuart` (def) | none | `ε = 1/2`, origin: `log(1.5/√0.75) = log √3 = 0.549306` | real body |
| `neg_laplacian_kelvinStuart` | `0 ≤ ε`, `ε < 1`, every p | `FΔF − |∇F|² = cosh²y − ε²cos²x − sinh²y − ε²sin²x = 1 − ε²`; origin, `ε = 1/2`: both sides `−1/3`; `F ≥ 1 − ε > 0` | true |
| `halfAngleMoment` (def) | `{d}` | `d = 3`, `B = r/4`: `(r/4)·2π·∫₋₁¹ (1 − c)/2 dc = πr/2`; `d = 1`: mass at `σ = −e` only | real body |
| `pairingKernel` (def) | `{d}` | `v = (1, 0)`, `w = (−1, 0)`, `φ = v₁v₂`: bracket `±sin θ(cos θ − 1)`; `σ = k̂`: bracket 0 | real body, the subtracted form of §6.1 |
| `abs_pairingKernel_le` | measurable B, φ differentiable, `LipschitzWith M (fderiv ℝ φ)`, `v ≠ w`, `Λ ≠ ∞` | `|v′ − v|² = r² sin²(θ/2)`; remainder of the bracket `−r sin²(θ/2) ∇φ(v)·k̂`; instance above: `|sin θ|(1 − cos θ) ≤ 4 sin²(θ/2)`; non-integrable integrand: left side 0; `d = 1`, `B = ∞` at `σ = k̂`: weight 0 in Λ and bracket 0; `d = 0`: no `v ≠ w` | true in every d |
| `landauKernel` (def) | `{d}` | `z = 0`: 0; `a(z)z = 0`; trace `(d − 1)α|z|²` | real body |
| `sum_fderiv_landauKernel` | `z ≠ 0`, α differentiable at `‖z‖` | `d = 3`, `α = r^(−1.3)`, `z = (0.4, −0.7, 0.9)`: centred differences `(−0.62555, 1.09471, −1.40748)`, formula the same; with d for `d − 1`: −0.93832; `d = 1`: both sides 0 | true |

## README targets: the adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: rotation, bracket, representations, Maxwellian | `ψ = |x|²/2`; `{x, y}`; `v = (1,0)`, `v_* = (−1,0)`, `ω = (1,−1)/√2`; `d = 1`, `ρ = 2` | `ω = 2 = Δψ`; 1; `v′ = (0, 1)` both ways; `2/√(2π) = 0.79788` | hold | none |
| Conventions: flat torus | `2ℤ × ℤ`; `ℤ^d` | covolume 2; 1, as the supplier's §1.3 | holds | none |
| 1.1 axisymmetric fields | `x`, `x^⊥`, constant b; `(0, 0, r²)` | `(r, 0)`, `(0, r)`; `−b ≠ b`; div 2, 0 and ω 0, 2; curl `−2r e_θ ≠ 0` | holds | none |
| 1.2 swirl | `ΓK₂`; Lamb–Oseen; `x^⊥` | `Γ/(2πr)`; `Γ(1 − e^(−r²/(4νt)))`; centripetal term r against `(u·∇)u = −x` | holds | none |
| 1.3 without swirl | strain; `(0, 0, r²)`; reflection | `r⁻¹∂_r(r²) − 2 = 0`; `ω_θ = −2r = ∂_zu_r − ∂_ru_z`; `e_θ(Sx) = −Se_θ(x)` | holds | none |
| 1.4 Stokes stream function, F | `Ur²/2`; route of the elliptic form; `s = 1, 100, 0.01`; weighted counterexample | `−∂_rU = 0`; `cos²a + s/4 = k⁻²(1 − k² sin²a)`, `2 sin²a − 1 = (2/k² − 1) − (2/k²)(1 − k² sin²a)`; F as in the Lean table against `(π/2)10⁻³ = 0.0015708` and `log 80 − 2 = 2.38203`; `−4·(−π/8) = π/2`; `⅓·5 = 5/3`, `∫ z^1.2/2 = ∞`, `(π/2)∫ z^(−0.8) = ∞` | holds | none |
| 1.5 point vortices | one vortex; pair; `Γ₂ = −Γ₁`; `N = 4`; scaling | `(iΓ/2π)z/|z|²`; `ẇ = (i/2π)(Γ₁ + Γ₂)w/|w|²`; `−(iΓ₁/2π)w/d²`; `(i/2π)π = i/2`; `ẇ = λ⁻¹ż` both sides | holds | none |
| 1.6 filament | circle of radius `r₀` | `½Γ·2πr₀² e₃` | holds | none |
| 1.7 Kelvin–Saffman | both forms; `∫₀^t V`; `Γ = 4π`, `r₀ = νt = 1`; GS24 (1.5) | constant 0.5579658; `At − c(t log t − t) = tV + ct`; 0.8283286; the display read at GS24 line 92 | holds | none |
| 2.1 steady flows, stream form, restriction | `(u·∇)u = ∇(|u|²/2) − Δψ∇ψ`; strip identity; `(−2y, 1)`; `e₁`, `x^⊥` on the disc | `Δψ ψ_x = ∂_x(ψ_x²/2 − ψ_y²/2) + ∂_y(ψ_xψ_y)`; `∮Δψψ_x = 4π`, `(y₂ − y₁)4π` both sides; `cos θ`, 0 | holds | none |
| 2.2 ideal MHD | planar form; weak form; `ψ = ty`; annulus; travelling `f(x − t)` | `u·∇φ = −{ψ, φ}`, `B·∇J = {J, φ}`; `{J, φ} = −div(J∇^⊥φ)`; `∮G₁ = 2π`; `−2πc′`; `∫∫f′η − ∫∫f′η = 0`, wrong sign `2∫∫f′η` | holds | none |
| 2.3 Kelvin–Stuart | `ε = 1/2` at 0; unnormalised function; bound | `−1/3` both sides; `1/3` against 0.444444; `(|sinh y| + ε)/((1 − ε)cosh y) ≤ (1 + ε)/(1 − ε)` | holds | none |
| 2.4 locally radial | `a = r^(−3/2)`; second fact on a circle meeting `∂U_k`; tangent discs; `a = (1 − r²)₊` on `U = ℝ²` | `−r⁻¹e_r ⊗ e_r` has zero divergence, flux `∮e_r = 0`; `a_k(r)` constant on the circle and `→ 0` at the boundary point; one centre impossible; support the unit disc, not ℝ² | holds; filed sentence on the support false | C03 |
| 2.5 Rayleigh operator | linearisation; `k = 1` on `[0, 1]`; whole line | `∂_tω_k + ik(uω_k − u″ψ_k) = 0`; `1/(1 + π²) = 0.0920`; multiplier `−(k² + η²)⁻¹`, sup `1/k²` | holds | none |
| 2.6 inviscid damping | `(tanh(y − ct), c)` on the strip; linearised Couette; Kelvin–Stuart | `⟨U^y⟩ = c ≠ 0`; `ω̂₁(t, η) = ω̂₁(0, η + t)`, `(π/2)^(1/4)`; `ε cos x/cosh y + O(ε²)` | fact false on the strip | S01 |
| 3.1 Sobolev norms | change of variables; `e^(2πix)`, `s = 1`; `d = 2`, `k = 2`, `2πξ = (1, 1)` | `|𝕋|⁻¹Σ|f̂|² = ‖f‖²`; `1 + 4π² = 40.478` against 2; 6 and 9; pinned weight `(1 + ‖n‖²)^(s/2)` | holds | none |
| 3.2 transport, advection–diffusion | constant c; flow order; energy identity | `x − tc`; `timeDependentFlowOf c t 0 x = x + (0 − t)c`; `θ² ∈ H¹`, `∂_tθ ∈ L²(0, T; H⁻¹)`; JS24 (E) read | holds | none |
| 3.3 Leray–Hopf on a torus | mode `a ⊥ ξ`; constants; `λ = 2` | `(u·∇)u = 0`; mean changes by `∫∫f`; each term ×8 | holds | none |
| 3.4 exponential mixing | `S_t⁻¹e`; interpolation; CR26 Theorem 1.2 and Corollary 1.3 | `‖e‖_{H^(−s)} ≤ Ce^(−γt)` for all t impossible; `C^(s/s₁)e^(−γst/s₁)`; `L²` data in (1.3), `H¹` data in (1.4) | holds | question |
| 3.5 anomalous dissipation | `u = 0`; Lipschitz; `θ_in = H` | `κT‖∇θ_in‖²`; `e^(2‖∇u‖T)`; `∫‖∇θ‖² ≤ T‖∇H‖²` from Cauchy–Schwarz | holds | none |
| 3.6 Batchelor law | `|k|⁻²`; dyadic; low mode of infinite variance; cubes; shear | `2π log N`; `≍ log₂ N`; shell law holds, cumulative fails; `log(√dN) ≤ 2 log N`; `J₀(t)²‖φ₀‖² + t‖g‖²` | holds but for the implication | C01 |
| 4.1 Rayleigh, Prandtl | units; nondimensionalisation | `(a/b²)(1/c)(c)(a³)/(a⁴/b²) = 1`; factor `νκ/d³`, `κ/ν = Pr⁻¹` | holds | none |
| 4.2 Rayleigh–Bénard | conduction; rescaling; elimination of p | `∇p = Ra(1 − x_d)e_d`; `H³`, `H²`; `Δ²u_d = Ra(∂_d²T − ΔT) = −RaΔ′T` | holds | N02 |
| 4.3 long-time average | `sin(log(1 + t))`, `t₀ = 10⁵` | −0.6818597; limsup `√2/2` | holds | none |
| 4.4 Nusselt number | conduction; rescaling; `Λ = 0` | 1, `1/H`; `H(u_dT − ∂_dT)`; no period cell | holds on periodic layers | C02 |
| 5.1 L² distance | circle; disc; concatenation | `|a|√(2π)`; 3.9374 and 2.5066; continuous at the junction | holds | none |
| 6.1 collision operator, `K_φ` | hard spheres `d = 3`; `B = θ⁻²`; `d = 1`; swap | `∫Bφ(v′)dσ` in both representations 1.83743 (grid of 400 × 800); Jacobian `2^(d−1)cos^(d−2)α`; `∫θ⁻²|cos θ sin θ| = ∞`; `K_ψ(v, v_*) + K_ψ(v_*, v) = ∫BΔψ` | holds | C04 |
| 6.2 homogeneous equation | Maxwellian; `e^(−|v|)`; non-cutoff classical solution | `a < d + 1`; `104π`; no pointwise value of Q | definition incomplete | S02 |
| 6.3 momentum transfer | `θ^(−2−2s)`; Rutherford; `(1 + c)⁻¹`; `α ≡ 0`; inverse power laws | `θ^(1−2s)`; `θ⁻¹`; `∫(1 − c)` against `∫(1 − c)/(2(1 + c)) = ∞`; `Λ ≡ 0`; `(1 − c²)^(−s)` | holds | none |
| 6.4 Landau kernel | as in the Lean table; Coulomb | as there; `−2z/|z|³` | holds | none |
| 6.5 linearised operator | Maxwellian; adjoint | `L_tM = 0`; sum of the two pairing kernels is `∫BΔψ` | holds | none |
| 6.6 Boltzmann–Langevin | `V(a, b) = U^*(T − b, T − a)` | `V(a, b)V(b, c) = [U(T − c, T − b)U(T − b, T − a)]^* = V(a, c)`; quadratic form ≥ 0 | holds | none |
| 6.7 tilted equation | derivative of H in p | `−∫δp φφ_*e^(Δp) + ∫δp φ′φ′_*e^(−Δp)` | holds | none |
| 6.8 Landau equation | weak form; `φ = |v|²`; Coulomb | `a:∇²φ + 2b·∇φ`; `2 tr a + 2b·z = 0`; `div b = −8πδ₀`, `∂_ij|z| = a_ij` | holds | none |
| IncompressibleFluids §4.5 (unit) | units `(a, b)`; `b = 1`; Lamb–Oseen | each term gains `a/b²`; `a` against `a⁻¹`; 0.0352049 | holds | N01 |
| HardSphereDynamicsAndKineticLimits §9.7 (unit) | sum of two Maxwellians in `d = 2`; second moment | `0.21363 × 0.47746 = 0.10200` against `0.31701² = 0.10050`; 5 against 14 | holds | none |
| HardSphereDynamicsAndKineticLimits §10.6 (unit) | `v = (1, 0)`, `w = 0`, `ω = (1, 1)/√2`; Θ; weak form; loss rate | `((½, −½), (½, ½))`, increments 0 and `−½`; `⟨w′ − v′, −ω⟩ = ⟨w − v, ω⟩`; `¼ + ¼ = ½`; `∫⟨e, ω⟩₊ = ω_{d−1}` | holds | none |

## Supplier citations

Every section is new; each cited section was found at this head (main at 5006ff2, the open head of
FluidInterfacesAndBoundaryLayersDictionary at 892af34, the heads round 1 read). The rows marked "reread"
were opened again in this pass; for the others the heading was found again and the statement is the one
round 1 quoted.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 3.1 | HardSphereDynamicsAndKineticLimits §1.3 | yes, main | yes: `FlatTorus L`, quotient norm, Borel σ-algebra, measure of mass the covolume | reread |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3 | yes, main | yes: the class of flat position spaces, ℝ^d and flat tori | reread |
| Conventions, 6.1, 6.7 | HardSphereDynamicsAndKineticLimits §2.1 | yes, main | yes: `σ_ν(v, w) = (v − ⟨v − w, ν⟩ν, w + ⟨v − w, ν⟩ν)` | reread |
| 6.1, 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes, main | yes: Θ, the swap, the sphere measure, `∫⟨k, ω⟩₊ = ω_{d−1}|k|` | reread |
| 3.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §3.4 | yes, main | yes: `S_t(X, V) = (X + π(tV), V)` | reread |
| 3.2 | HardSphereDynamicsAndKineticLimits §8.1 and Conventions | yes, main | yes: `W(t) = W⁰ ∘ T_{−t}`, witness `W⁰(x − tv, v)` | reread |
| Conventions, 6.8 | HardSphereDynamicsAndKineticLimits §9.1 | yes, main | yes: `M_{β,u}`, collision invariance | reread |
| 6.1, 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §10.2 | yes, main | yes: kernel `⟨w − v, ω⟩₊`, weak form with `¼` | reread |
| 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §10.3 | yes, main | yes: Gaussian-bounded mild solutions, "Initial value", `Q ≡ 0` in dimension 1 | reread |
| 6.1, 6.2, 6.8 | HardSphereDynamicsAndKineticLimits Layer 9 (Maxwellians of every mass; §9.7 in the Dependencies) | layer on main; unit in the package, id 9.7 free (last unit 9.6) | yes | reread |
| 6.1, 6.5, 6.6, 6.7 | HardSphereDynamicsAndKineticLimits Layer 10 (collision increments; §10.6 in the Dependencies) | layer on main; unit in the package, id 10.6 free (last unit 10.5) | yes | reread |
| 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes, main | yes: vorticity in dimensions 2 and 3, two-time flow | reread |
| 1.2, 1.4, 1.5 | IncompressibleFluids §§4.3 and 6.2 | yes, main | yes: the Lamb–Oseen velocity in the form used; `K₂` and the law for `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²` | reread |
| 1.7 | IncompressibleFluids Layer 4 (Reynolds numbers; §4.5 in the Dependencies) | layer on main; unit in the package, id 4.5 free (last unit 4.4) | yes: `Re_Γ = Γ/ν` with Γ the total circulation | reread |
| 3.2 | IncompressibleFluids §1.1 | yes, main | yes: weak divergence | heading |
| 3.3 | IncompressibleFluids §4.1 | yes, main | yes: the weak identity and the two Leray–Hopf conditions | heading |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes, main | yes: classical solutions, the scaling for `f = 0` | reread |
| 1.1, 1.2 | CompressibleEulerEquations §§1.2 and 1.3 | yes, main | yes (Checks) | heading |
| 3.1 | CompressibleEulerEquations §4.1 | yes, main | yes: the spaces `Hᵏ_Λ` (a Check) | heading |
| 1.4 | EllipticIntegrals §1.1 | yes, main | yes: integrands and positivity, modulus convention; `legendreK`, `legendreEc` at the pin | reread (pin) |
| 2.1, 2.2, 2.3, 2.5, 2.6, 4.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes, open head | yes: slabs, the channel, the periodic plane | heading |
| 2.1, 2.5, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §1.2 | yes, open head | yes: no-penetration | heading |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §1.3 | yes, open head | yes: no-slip | heading |
| 2.1, 2.4, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes, open head | yes: velocity–pressure form with `v ∈ L²_loc`, `p ∈ L¹_loc`, walled domains | reread |
| 2.1, 2.5, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.2 | yes, open head | yes: shears | heading |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §2.4 | yes, open head | yes: the Stokes problem with no-slip | heading |
| 2.1, 2.3 | FluidInterfacesAndBoundaryLayersDictionary §6.1 | yes, open head | yes: vorticity functions | heading |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes, main | yes: ideal MHD (a Check) | heading |
| 2.5 | PDE §4.2 | yes, main | yes: the coercive case; the Tau Ceti theorem at the pin | heading |
| 3.2 | DifferentialGeometry §§3.5, 12.3 and 12.4 | yes, main (bold items) | yes: time-dependent flows, divergence, volume | reread |
| 5.1 | DifferentialGeometry §§12.3 and 12.4 | yes, main | yes | reread |
| 3.4 | ClassicalErgodicTheory §3.6 | yes, main | yes (a Check) | heading |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2 | yes, main | yes: rectangular projections on ℝ^d, cubic shells on the torus (a Check) | reread |
| 3.6 | StochasticCalculus §1.1 | yes, main | yes: construction of Brownian motion | heading |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes, main | yes: weak solutions and the pressure of the Stokes system | heading |
| 5.1 | GeometricTopology §3.1 | yes, main | yes: the topology on diffeomorphism groups | heading |
| 5.1 | OptimalTransport §§5.9 and 7.4 | yes, main | yes: polar factorization, Riemannian polar factorization (a Check) | heading |
| 6.6 | ExponentialIntegrators §1.1 | yes, main | yes: evolution families | heading |
| 6.6 | WienerChaosAndMalliavinCalculus §1.1 | yes, main | yes: definition, existence and laws | heading |
| IncompressibleFluids §4.5 (unit) | its Conventions, §§4.3 and 6.1 | yes, main | yes | N01 |
| HardSphereDynamicsAndKineticLimits §9.7 (unit) | its §§2.1 and 9.1 | yes, main | yes | reread |
| HardSphereDynamicsAndKineticLimits §10.6 (unit) | its §§2.1, 2.2 and 10.2 | yes, main | yes; its source locators BGSS2023 (1.2.2) and (1.3.6) lie in ranges the two READMEs give ((1.2.1)–(1.2.3) in the supplier's §10.2, (1.3.5)–(1.3.7) in §6.6 here) | reread |

## Verified sound

- Declarations read: 9 of 9 (4 theorems, 5 definitions) with their docstrings; no `set_option`, no `lemma`,
  no sorry'd data, no machine path, four imports.
- Targets read: 32 sections, the Conventions, consumers, scope, contracts and references; the three units and
  `additions.json` (ids 4.5, 9.7 and 10.6 follow the last units 4.4, 9.6 and 10.5 on main, in the form of
  those units; no record line, no gap).
- Locators verified in the cached texts in this pass: 18 (MW99 2, ISV26 4, CR26 6, JS24 4, GS24 2); one
  supports less than is attributed to it (C04). The other locators are those round 1 verified, at the same
  texts.
- Checks tested: the 144 Check bullets and the 10 of the units reread; every algebraic one re-derived, and
  the numerical ones recomputed to the digits printed (0.3931751, −0.177026, 0.0015251, 2.389613, 0.8283,
  0.5579657, 1.83743, −0.68186, 0.035205, 0.102002, 0.100498, the Landau divergence); one false implication
  in a degenerate case (C01).
- Sibling citations checked: 42 rows above in 16 suppliers; every heading found, 22 rows reread.
- Pinned declarations opened in this pass: 18 of Tau Ceti and 12 of Mathlib, by name and file, all present;
  `TauCeti.timeDependentFlowOf X s t x = (flowOf (suspension) (t − s) (s, x)).2` (initial time first, as the
  README says), `TauCeti.UnitAddTorus.MemSobolev` (weight `(1 + ‖n‖²)^(s/2)`),
  `TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual` (an abstract triple `V → H → V*`, so
  `H¹ ⊂ L² ⊂ H⁻¹` on a torus is an instance), `TauCeti.SquareChartPartition.sobolevSpace` (every real s).
- Ownership: no second owner was found in round 1 by object, and the overlap list of this head is unchanged
  (closest: FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids,
  HardSphereDynamicsAndKineticLimits, all cited); no new search by object was made in this pass beyond the
  flat torus and the Reynolds number.
- The citations of PlanePotentialFlowAndLift and IncompressibleFlows in the filed text are not carried, as
  the package's report records: the first is in no merge order, the second may not be cited.

Filed text: 31 sections compared (29 definitions, "Builds on", "Rules"); departures: none (one false filed sentence is corrected in the README and recorded as "same": C03)

## Not verifiable

- The second fact of §3.4, that on a flat torus the square-chart space and §3.1's space agree (see the
  Questions).
- Published versions: the locators were checked in the arXiv or preprint texts of the manifest, and for MW99
  in the journal's own pages; the numbering of the other journal versions was not compared.
- The venues on publishers' pages were not opened; they are the filed DOIs'.
- Whether `TauCeti.Diff` and `TauCeti.riemannianVolume` are used at the pin on manifolds with boundary as
  §5.1 needs: the declarations exist and take a model with corners; no statement with boundary was opened.

## Source issues

- **Misprint** in CR26 at Corollary 1.4, p. 3: the source says the limits of the truncated second moment lie between multiples of the first power of the L² norm of the forcing times log N; it should be the squared norm, the middle term being quadratic in the forcing; affects a stated result.

## For the human reviewers

- Licence: JS24 (arXiv:2409.03599v2) carries a Duke University Press notice on its first page (JS24 line 43) and is listed in the References without a venue; it carries §3.5.
- Licence: Villani25 (arXiv:2501.00925, lecture notes) is the locator of the headline bound of §6.1 and of the weak forms of §§6.2 and 6.8; ISV26 states the same notions.
- Not tested: venues were not read on publishers' pages; OttoSeis2011 is cited by section and equation of a preprint text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec31eded36b79543dc1dd4711f67e3fbb7058a07", "job": "RT-FluidMechanicsAndKineticTheoryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
