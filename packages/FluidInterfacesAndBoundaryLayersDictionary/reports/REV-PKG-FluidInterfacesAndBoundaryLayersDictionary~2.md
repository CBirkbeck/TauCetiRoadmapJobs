<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35373#issuecomment-7747520961 -->
Review (claude) of c5036dc

Verdict: accepted

**Source independence:** 24 passages compared with 15 sources, none shared beyond formulas and definitions of a dozen words (the closest is the constant-speed parametrization of §4.2 against KYZ17 Definition 1.1, which the mathematics forces); largest share CEG26, 17 of about 120 source citations; contents compared with CEG26 (introduction, preliminaries, energy estimate, the two proofs, harmonic functions on domains with corners): independent. No table, figure or list is taken over.

**Research link:** the definitions are those in which Geng–Shen (2024), Córdoba–Enciso–Grubic (2023), Dávila–del Pino–Musso–Wheeler (2024), Wahlén–Weber (2022), Iyer–Masmoudi (2020, 2022), Kiselev–Yao–Zlatoš (2015) and Zlatoš (2023, 2025) state their main theorems; rests on the README's consumers section and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round is repaired, and so are its five small corrections and three format notes. I recomputed every statement, Check and convention of the README, read the fifteen sampled targets against fifteen source texts, and found no false statement, no missing hypothesis and no unsupported locator. `Suggested.lean` elaborates with `sorry` as its only warning, none of its five theorems closes in one tactic, and every supplier citation resolves on main. There are two small corrections and no format note; neither blocks.

## Repairs of the first round

- **F01 (the exterior-domain remark of §2.4): repaired.** The remark now reads "On exterior domains that are C¹ domains (Conventions) with d ≥ 3, or Lipschitz domains with d = 2, the resolvent problem is uniquely solvable in the class above for large |λ| in a sector (Theorem 1.6, p. 7)". This is the hypothesis of GS26 Theorem 1.6 and Corollary 1.7 (GS26 lines 233–242). The two neighbouring "on those domains" now read "on the bounded domains of Theorem 1.1", which is what GS26 p. 4 covers (lines 118–127).
- **C01 (KYZ17 row of the sign table): repaired.** The row reads "kernel with v^⊥ = (v₂, −v₁), constant dropped; their operator form u = ∇^⊥(−Δ)^(−1+α)ω of p. 2, with ∇^⊥ = (∂₂, −∂₁), has the opposite sign | their ω in (1.2) is −θ". The operator form is on p. 2 (KYZ17 lines 34–35) and the kernel on p. 4 (lines 110–122). The same pattern occurs once more, in DEJ24: C01 below.
- **C02 (C¹ domains): repaired.** The Conventions define a C¹ domain through "the local-graph description of PDE §1.6 … with a C¹ graph function; a bounded C¹ domain is a Lipschitz domain (Tau Ceti `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`)". The declaration is in `Analysis/Sobolev/LipschitzDomain/ContDiff.lean` at the pin, with hypotheses: finite dimension, bounded, a `Cⁿ` graph function (`n ≥ 1`) at every frontier point.
- **C03 (locality bullet of §1.3): repaired.** It reads "if every point of the closure of Ω has a neighbourhood W such that χu ∈ W^(1,1)_0(Ω)^d for every χ ∈ C_c^∞(W), then u satisfies the condition". I checked the proof: with `W₁, …, W_n` covering `supp χ ∩ closure Ω`, `W₀` the complement of the closure and a partition of unity `η_i`, `(η_iχ)u ∈ W^(1,1)_0` for `i ≥ 1` and `η₀χu = 0` on Ω.
- **C04 (label of the last Check of §2.3): repaired.** "Finitely many complementary components do not suffice for uniqueness."
- **C05 (EPP25 Theorem 1.4 in §3.2): repaired.** The sheet is cited to p. 4, called stationary "since v ⊗ v = e₁ ⊗ e₁ again (first Check below)", and Theorem 1.4 is cited as the theorem that "starts infinitely many admissible weak solutions" from it (EPP25 lines 181–184).
- **N01: repaired.** No `version_note` of `sources.toml` describes how the manifest was assembled.
- **N02: repaired.** §5.3 names `Metric.infEDist`, "which is +∞ at the empty set; the real-valued `Metric.infDist` is 0 there". At the pin: `Metric.infEDist_empty : infEDist x ∅ = ∞` and `Metric.infDist_empty : infDist x ∅ = 0`.
- **N03: repaired.** The consumers section names a theorem of each paper. I found each at its number: CEG26 1.1–1.2, WW24 5.1 and 5.6, DdPMW26 1.1, IM26b 1.7–1.8 (lines 701, 714), IM26 1.2, Zla25 1.1 and 1.3, Zla26 1.1 (line 72), DEJ24 A.3 (line 1423), MZ24 1.1 (line 57), EPP25 1.4 (line 181), GS26 1.1, 1.5, 1.7.

The repair also changed "exterior domains" to "the exterior of finitely many disjoint closed discs" in the setting of §2.3. That is right: `ℝ² ∖ ({0} ∪ {1/n})` is an exterior domain whose complement has infinitely many components.

## C01 — The sign table gives one conversion for DEJ24's SQG law, but the source states that law with both signs

A consumer of DEJ24's corrected results reads the appendix, where the sign is the opposite of the one the table records, and would convert the wrong way. The table row "DEJ24 (3.11) | u = ∇^⊥(−Δ)^(−a)ω … | their ω is −θ" is right for (3.11) as printed (DEJ24 line 922, no minus sign, with `∇^⊥ = (−∂₂, ∂₁)` from line 697). The appendix restates the same system as (A.4) with `u = ∇^⊥ψ`, `ψ = −(−Δ)^(−1/2)ω`, and gives the stream function `−sin(x₂)` for `ω* = sin(x₂)` (lines 1586–1587). That is the convention of this roadmap, `ω = θ`: the velocity is `(cos x₂, 0)`, with scalar vorticity `sin x₂`. The second Check of §2.2 computes `(−cos x₂, 0)` "under their law (3.11)", which is correct for (3.11) and has the opposite sign from the appendix. Nothing stated here is affected, since the family is invariant under `θ ↦ −θ`.

Would the row add "(the appendix's (A.4) writes the law with ψ = −(−Δ)^(−1/2)ω, the convention here)"? The Check of §2.2 already names (3.11) and can stay.

## C02 — The remark of §2.4 cites GS26 p. 4 for a statement about L^∞_σ that the page makes only for C_(0,σ)

The sentence "Because the domain lies in C_(0,σ)(Ω) on the bounded domains of Theorem 1.1 (p. 4), A in L^∞_σ(Ω) is not densely defined there" sends a reader to p. 4 for the inclusion `D(A) ⊆ C_(0,σ)` of the operator in `L^∞_σ`. The page shows that `R(λ)F` is continuous on the closure for `F ∈ C_(0,σ)(Ω)` and says only that the operator in `L^∞_σ` "is defined in a similar manner" (GS26 lines 118–124). The inclusion is true, by the same argument: `R(λ)F ∈ W^(1,p)_0` with `p > d` for bounded `F`, so it is continuous, divergence-free and zero on the boundary, and Abe–Giga's lemma (quoted in §1.2) puts it in `C_(0,σ)`. Saying "(by the argument of p. 4 applied to F ∈ L^∞_σ, with Abe–Giga's lemma of §1.2)" would let the reader find it.

## Supplier citations

Every cross-roadmap citation was opened again on main. The repairs added one (the Conventions, PDE §1.6).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PDE §1.6 | yes | yes | the Lipschitz predicate as the region above a graph in a cylinder; "Prove that `C¹` domains satisfy it by the local-graph comparison" |
| 1.2 | IncompressibleFluids §1.1 | yes | yes | weak divergence and the solenoidal subspace |
| 1.2 | PDE §1.6 | yes | yes | extension operator for every `1 ≤ p ≤ ∞` |
| 1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem for compactly supported `C¹` fields on bounded Lipschitz domains, with the graph normal |
| 1.2 | EllipticSystemsAndElasticity §2.3 | yes | yes | Bogovskiĭ's operator from mean-zero test functions to test fields, `W^(k+1,p)` bounds, bounded connected Lipschitz, `1 < p < ∞` |
| 1.2 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham in `W^(−1,p)`: a functional vanishing on divergence-free `W^(1,p′)_0` fields is `−∇q`, `q ∈ L^p_0` |
| 1.3 | PDE §1.2, §1.6 | yes | yes | `W^(k,p)_0` as a closure; `ker T = W^(1,p)_0` for `1 ≤ p < ∞` on bounded Lipschitz domains |
| 2.1 | IncompressibleFluids Conventions, §1.1 | yes | yes | |
| 2.2 | IncompressibleFluids §6.1 | yes | yes | |
| 2.3 | IncompressibleFluids §6.1, §6.2, §6.5 | yes | yes | Biot–Savart law; two-dimensional global theory |
| 2.3 | PDE §1.6, §4.2 | yes | yes | trace; existence and uniqueness in the coercive case |
| 2.4 | IncompressibleFluids §1.4, §2.2 | yes | yes | `−ℙΔu = −Δu` on `H²_σ`; Stokes semigroup with generator `νΔ` on `H²_σ` |
| 2.4 | EllipticSystemsAndElasticity §3.1, §10.1 | yes | yes | Leray's formulation and the pressure recovered by §3.1 |
| 2.4 | PDE §1.2 | yes | yes | |
| 3.1 | IncompressibleFluids Conventions | yes | yes | |
| 3.2 | IncompressibleFluids §1.1, §6.1 | yes | yes | |
| 3.2 | GeometricMeasureTheory §6.2; PDE §1.6 | yes | yes | graph normal; Lipschitz-graph surface measure `√(1 + ‖∇γ‖²) dx` |
| 4.1 | IncompressibleFluids §6.1, §6.2 | yes | yes | |
| 4.1 | RieszPotentialTheory §1.2 | yes | yes | `∫ abs(x)^(α−n) φ = A(n, α)⁻¹ ∫ abs(ξ)^(−α) 𝓕φ` for `0 < α < n`, with `A(n, α) = π^(α−n/2) Γ((n−α)/2)/Γ(α/2)` in its Conventions |
| 5.1, 7.1, 7.2 | IncompressibleFluids Conventions | yes | yes | |
| 6.1 | IncompressibleFluids §6.1 | yes | yes | |

Dependency check output:

```
depcheck: 33 roadmaps, 127 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. All five supplier roadmaps are on main. `additions.json` is `{"additions": []}` and the README has no gap.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1 periodic slab | `J = [a, b]`, `[0, ∞)`, `ℝ` | 2, 1, 0 boundary components; `y ↦ a + b − y` swaps `a` and `b` | true | none |
| §1.2 headline, `L^p_σ` = no-penetration | `d = 0`, `d = 1`; slit disc; pinned definition of the right side | `d = 0`: both `Lᵖ` spaces are 0. `d = 1`, `Ω = (a, b)`: test fields have `φ′ = 0`, so 0; `∫uφ′ = 0` for all `φ ∈ C_c^∞(ℝ)` makes the zero extension constant, so 0. Slit disc: `u = η′(r)e_θ`, `∇φ = ρ′θ e_r + (ρ/r)e_θ`, `∫u·∇φ = 2π∫ρη′ ≠ 0`, while test fields give 0. `TauCeti.solenoidalLp` is the intersection over `φ ∈ 𝓓(⊤, ℝ)` of the kernels of `u ↦ ∫⟪u, ∇φ⟫ dμ`, so with `μ = volume.restrict Ω` it is the README's condition | holds; Lipschitz needed | none |
| §1.2 Checks | uniform flow on the disc; `1_(r<1/2)x^⊥`; flow past a disc | `u·n = cos θ`; jump `1/2`, so distance `≥ 1/4`; `u_r = (1 − r⁻²)cos θ = 0` at `r = 1` | true | none |
| §1.3 no-slip | `Ω = ℝ^d`; Couette, Poiseuille, uniform flow; locality proof | `W^(1,1)_0(ℝ^d) = W^(1,1)`, so every `W^(1,1)_loc` field passes; `(x₂, 0) − B = 0` for `B = (x₂, 0)`; `x₂(1 − x₂) = 0` at 0 and 1; `(1, 0)` has trace 1; partition of unity as above | true | none |
| §1.3 Check, no-slip ⇒ no-penetration | `χ = 1` near `supp φ` | `div(χu) = χ div u + ∇χ·u = div u = 0` on `supp φ` | true | none |
| §2.1 weak forms | sign; Galilean boost | `∂_t v + div(v⊗v) + ∇p − f` against `φ` gives `∫(v·∂_tφ + v⊗v:∇φ + p div φ + f·φ) = 0`, as DLSz09 (2) | true | none |
| §2.3 circulation | smooth `u` round a hole; annulus | `−∫(u·∇^⊥χ + χw) = ∮ u·e_θ`; for `u = e_θ/r`: `−2π(χ(2) − χ(1)) = 2π` | true | none |
| §2.3 velocities | bounded Ω; slit disc; exterior of `{0} ∪ {1/n}` | `∫∇^⊥ψ·∇^⊥φ = ∫∇ψ·∇φ = −∫wφ`; slit disc complement connected, `∇^⊥Φ ≠ 0` with curl 0 in `𝒟′(Ω)`; infinitely many components | true | none |
| §2.4 headline, Stokes operator | sign; uniqueness of `A`; `Ω = E`; `d = 0, 1` | graph clause fixes `A`: `f ∈ L²_σ(Ω)` is determined by `(f, jv)` because `j` has dense range; `(Au, u) = −q(w, w) ≤ 0`; `λ(jw, jv) + q(w, v)` coercive with constant `min(1, λ)`; on `E`, `Δu − f = ∇π` with `π` harmonic and `∇π ∈ H⁻¹`, so 0 and `u ∈ H²`; `d ≤ 1`: all spaces 0 | holds | none |
| §2.4 strip Check | `U = (G/λ)(1 − c)`, `c = cosh(√λ(y − ½))/cosh(√λ/2)` | `−U″ − G + λU = Gc − G + G − Gc = 0`; `U(0) = U(1) = 0` | true | none |
| §2.4 `∇^⊥ψ` Check | `ψ ∈ C_c^∞` | `(Au, u) = ∫∇Δψ·∇ψ = −‖Δψ‖²`; `‖∇u‖² = ‖D²ψ‖² = ‖Δψ‖²` | true | none |
| §2.4 remarks on GS26 | hypotheses of Theorems 1.1, 1.6, Corollaries 1.5, 1.7 | bounded `C¹` (`d ≥ 3`) or Lipschitz (`d = 2`); exterior likewise; angle `π/2`, uniformly bounded, in Corollary 1.5 only | as the source, after the repair | C02 (locator) |
| §3.1 kinematic condition | graph; translating circle | `(0, η_t) − v` against `(−∇′η, 1)`: `η_t + v′·∇′η − v_d`; `∂_t z − c = 0` | true | none |
| §3.2 jump formula | `d = 1`, `v = sign x`; flat sheet; tanh; oscillating field | `∂v = 2δ = [v]νδ`; `[v]·Jν = 2e₁·(−1, 0) = −2 = −∂₂u₁`; mass of `−δ⁻¹sech²` is `−2`; `∫₀¹ t⁻²abs(cos t⁻²) dt = ½∫₁^∞ s^(−1/2) abs(cos s) ds = ∞` | true | none |
| §4.1 headline, `C_α` | from the supplier's `A(n, α)`; `α = 0, ½` | kernel of `(2π abs ξ)^(−2+2α)` is `c abs(x)^(−2α)`, `c = π^(1−2α)Γ(α)/((2π)^(2−2α)Γ(1−α)) = Γ(α)/(π4^(1−α)Γ(1−α))`; `−J∇` gives `2αc x^⊥ abs(x)^(−2−2α)`; `2αc = 4^αΓ(1+α)/(2πΓ(1−α))`; `C₀ = C_(1/2) = 1/(2π)` | holds | none |
| §4.1 Lean statement | junk values; integrability | `0^(negative) = 0` in `Real.rpow` only at `y = x` and `ξ = 0`, null sets; symbol times `θ̂` is `O(abs(ξ)^(−1+2α))` at 0, integrable for `α > −½`; kernel `abs(x)^(−1−2α)` integrable at 0 for `α < ½` | holds | none |
| §4.1 sign table | unit vortex in each law | Zla25 (1.2) `−∇^⊥` with `∇^⊥ = (∂₂, −∂₁)`: `+J∇`, so `−θ`; Zla26: `ω = ∂₂u₁ − ∂₁u₂`, `−θ`; KYZ17 kernel `−θ`, operator `+θ`; MZ24, HHM25, DEJ24 (3.3): as here; DEJ24 (3.11) `−θ`, (A.4) `+θ` | right for the equations it names | C01 |
| §4.1 half-plane | disc of radius ½ at height `h` | `(π/4)/(2π·2h) = 1/(16h)` | true | none |
| §4.2 patches | KYZ17 Definition 1.2; disc | per-component Hausdorff motion agrees with the union's once components are separated; circle moves by `√(R² + h²abs(u)²) − R = O(h²)` | true | none |
| §5.1 Checks | still water; falling frame; resting ball | `−∇P − ge_d = 0`; `v + gte_d` gives `Dv/Dt = −∇P`; `P = σ(d−1)/R` | true | none |
| §5.2, §5.3 | still water both ways; `Z = ∅`; diameter `D` | `a = g`, `−g`; `infEDist z ∅ = ∞`; `dist ≤ 1`: `c·dist ≥ c′dist`; `dist > 1`: `c ≥ c·dist/D` | true | none |
| §6.1 vorticity functions | `ψ = −cY − ω₀Y²/2`; Couette; Euler identity | velocity `(−c − ω₀Y, 0)`, `−Δψ = ω₀`; `ψ = Y²/2`, vorticity `−1`; `(u·∇)u = ∇(abs(u)²/2) + ωJu`, `Ju = ∇ψ` | true | none |
| §6.2 Bernoulli condition | laminar flow; curvature | `Q = c²/2 + gh`, `Q′ = c²/2`, `Q″ = c²`; `H = −η″/(1+η′²)^(3/2) = 1` at the crest of `−X²/2` | true | none |
| §6.4 solitary waves | DdPMW26 with `c = d = 1` | `Ψ_S(−1) = 1 − ω/2 = β`, `m = ω/2 − 1`, `Q = ½` | true | none |
| §7.1 Prandtl equations | `ν`-scaling; Lean predicate | `V∂_yU = √νṼ·U_Y/√ν`, `ν∂_y²U = U_YY`; the predicate asks openness, `C¹`, `U_yy` continuous, both equations pointwise | true; README and Lean agree | none |
| §7.2 Prandtl scaling | both momentum equations | `vu_Y = VU_y`; second equation over `√ε`: `P_y/ε` | as IM26 (1.9)–(1.11) | none |
| §7.3 headline, Blasius | general `U_∞, ν, x₀`; IM26 as printed; wall clause | `U_x = −U_∞zf″/(2s) = −V_y`; `UU_x + VU_y = −U_∞²ff″/(2s)`; `νU_yy = U_∞²f‴/s`; printed form: `U_x + V_y = zf″/(2s)`; at `y = 0`: `(U_∞f′(0), −½√(νU_∞/s) f(0))` | holds | none |
| §7.4 Falkner–Skan | general `m`; `β = 0, 1`; unnormalised variable | `uu_x + vu_y = x^(2m−1)(mf′² − ((m+1)/2)ff″)`, `u_yy = ((m+1)/2)x^(2m−1)f‴`: `((m+1)/2)(f‴ + ff″) + m(1 − f′²) = 0`; without the factor: `(2 − β)f‴ + ff″ + β(1 − f′²) = 0` | true | none |

Lean signatures: I put `#check` on the declarations in one trial file and compared each elaborated type with its README statement. No section binder is lost: the first headline carries `1 < p`, `p ≠ ∞`, boundedness, connectedness and `IsLipschitzDomain E′`; the gSQG headline `0 < α < 1/2` and `Fact (finrank = 2)`; the Blasius headline `0 < U_∞`, `0 < ν`, `ContDiff ℝ 3 f`. Nothing changed.

One-tactic probe, on a copy of the file: each of the five sorried theorems was tried with `rfl`, `simp`, `infer_instance`, `intros; rfl` and `constructor <;> simp`. None closes. No declaration restates a definition, mirrors a Check or computes a value: no padding.

Headline theorems: the Summary lists four, and all four are in `Suggested.lean` (the Stokes headline as two theorems). The module docstring names the complex Stokes operator as not statable; `TauCeti.solenoidalLp` and `TauCeti.SolenoidalW1p` are `ℝ`-modules at the pin, so the reason holds.

Overlap check: read IncompressibleFluids (main), IncompressibleFlows (open), PlanePotentialFlowAndLift (open), StokesReciprocity, QuasilinearHyperbolicSystems, EllipticSystemsAndElasticity and GeneralEllipticBoundaryProblems (main); nothing shared. IncompressibleFluids' scope names domains with boundary, the Stokes operator on a domain, no-slip, boundary layers, water waves, patches and sheets as outside it. A search of every roadmap on main and at the open heads for the Prandtl equations, generalized SQG, patch solutions and the spaces `L^∞_σ`, `C_(0,σ)` finds no other owner; "Blasius" in PlanePotentialFlowAndLift is the force theorem of potential flow, a different object.

Source independence: 24 passages compared with 15 sources, none shared beyond formulas and definitions of a dozen words (the closest is the constant-speed parametrization of §4.2 against KYZ17 Definition 1.1, which the mathematics forces); largest share CEG26, 17 of about 120 source citations; contents compared with CEG26 (introduction, preliminaries, energy estimate, the two proofs, harmonic functions on domains with corners): independent. No table, figure or list is taken over.

Research link: the definitions are those in which Geng–Shen (2024), Córdoba–Enciso–Grubic (2023), Dávila–del Pino–Musso–Wheeler (2024), Wahlén–Weber (2022), Iyer–Masmoudi (2020, 2022), Kiselev–Yao–Zlatoš (2015) and Zlatoš (2023, 2025) state their main theorems; rests on the README's consumers section and the sources read.

## Verified sound

- Elaboration: `Suggested.lean` elaborates at the pins; five warnings, all `sorry`. No `set_option`, no sorried data, `theorem` throughout, 241 lines.
- Sources, the seeded sample (15 targets, 15 texts opened; no locator was flagged by the author as unverified). §1.1: DEJ24 Theorem 1.1 (p. 3) and Theorems A.1, A.3 (pp. 37–38), MZ24 (1.1), CEG26 Remark 2.1 (p. 5). §1.3: GS26 (1.1), IM26 (1.4) (p. 2), IM26b (1.2) (p. 3). §2.1: DLSz09 (1)–(2), EPP25 p. 3, DEJ24 (3.1)–(3.2) (p. 18). §2.4: GS26 (1.1)–(1.3), (1.9), Theorem 1.1, Remarks 1.2–1.3, p. 4, Corollary 1.5, Theorem 1.6, Corollary 1.7. §3.1: CEG26 (1.1c), (2.3), (2.4), pp. 5–6; KYZ17 (1.6), Remark 2; HHM25 (3.6) (p. 17). §3.2: EPP25 p. 4, Theorem 1.4. §4.1: Zla25 (1.1)–(1.3); KYZ17 (1.2); DEJ24 (3.10)–(3.11), Lemma 3.9, Theorem 3.10. §5.1: CEG26 (1.1a)–(1.1d), (2.1)–(2.3), p. 5; SZ08 (BC) and p. 4; DdPMW26 (1.1)–(1.2). §6.1, §6.2, §6.4: WW24 (2.3a)–(2.3d), pp. 6–8, (2.9)–(2.11); DdPMW26 (1.3)–(1.9). §7.1–§7.4: IM26 (1.1)–(1.13), (1.21)–(1.24); IM26b (1.1)–(1.6), Lemma 1.1, (1.21)–(1.24). Every number and page is as cited. Outside the sample: Zla26 (1.1)–(1.2), HHM25 (1.1), (1.5)–(1.6), KYZ17 Definitions 1.1–1.2 and Remarks 2–4, CEG26 (1.2), (1.3), (2.15), (2.21), (4.5) (p. 25).
- Library names: the library names in code font in the README (about sixty) were each located at the pins, among them `TauCeti.solenoidalLp` (`Analysis/PDE/Incompressible/Solenoidal.lean`), `TauCeti.topologicalClosure_map_solenoidalSubmodule` (for an additive Haar measure, `1 < p`, `p ≠ ∞`), `Set.IsLipschitzDomain` (`Analysis/Sobolev/LipschitzDomain/Basic.lean`: at every frontier point a chart in which the set is the region above a Lipschitz graph), `TauCeti.SolenoidalW1p.IsTestField` (two fields: the `Lᵖ` class and the weak derivative are those of the test field), `ContinuousLinearMap.closedFormOperator` with `mem_graph_closedFormOperator_iff`, `isSelfAdjoint_closedFormOperator` and `isResolventAt_closedFormOperator_neg_ofReal` (`Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic.lean`), `TauCeti.mem_graph_generator_stokesSemigroup_iff` (generator graph equals `ν •` the weak Laplacian, `ν ≠ 0`), `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`, Mathlib `Metric.infEDist`, `Metric.hausdorffDist`, `TestFunction.monoCLM`. None is missing. The 14 names the README presents as its own are all declared in `Suggested.lean`.
- Duplication: no target is stated by Mathlib, Tau Ceti or another roadmap; the whole-space cases are cited to IncompressibleFluids and recovered by Checks.
- Arrangement: seven layers by subject, drawn from sixteen papers; no layer corresponds to a section of CEG26 or of any other source.
- Manifest: all sixteen cited works are recorded; no local path; AG13 uncertified and cited by its locator.
- Process residue: no pull-request number, date, hand-off note or machine path in the README, the Lean file or the manifest.
- Downstream use: GS26 Theorem 1.1, 6 clauses: bounded Lipschitz domain, `d = 2` → PDE §1.6 (`Set.IsLipschitzDomain`); bounded `C¹` domain, `d ≥ 3` → Conventions with PDE §1.6; `λ` in a complex sector → Mathlib, over `ℂ` on the complexification (§2.4; not at the pins, as the docstring says); `F ∈ L^∞_σ(Ω)` → §1.2; the solution with no-slip → §2.4, §1.3; the bound → Mathlib. A real version (`t > 0`, `F ∈ L²_σ(Ω)`, `IsStokesPair Ω u (t • u − F)`, conclusion `t‖u‖_∞ ≤ C‖F‖_∞`, hypotheses `Bornology.IsBounded`, `IsLipschitzDomain E′`, `finrank = 2`) elaborates in a trial file against the package's definitions with no further hypothesis.
- Downstream use: DdPMW26 Theorem 1.1, 6 clauses: constant vorticity → §6.1; steady wave with `Ψ = 0` on `S` and `Ψ = β` on the bed → §6.3; Bernoulli condition → §6.2; solitary limit `Ψ_S` → §6.4; overhanging → §6.5; evenness → §6.3.
- Downstream use: Zla25 Theorem 1.3, 4 clauses: half-plane law → §4.1; patch solution → §4.2; `H³` class bounded on compact time intervals → §4.2; sign conversion → Conventions.

## Not verifiable

- AG13, Lemma 6.3: recorded as uncertified; cited through GS26 p. 4 only, and the text was not read.
- The published versions: every locator was checked against the arXiv version the manifest names; the published numbering was not compared.
- Displays in the OCR texts of DdPMW26 ((1.3), (1.7), (1.9)), GS26 ((1.10)–(1.11)), EPP25 (the sheet on p. 4) and DEJ24 are garbled; I relied on the surrounding sentences. For the sign of DEJ24 (3.11) and (A.4) I also read the arXiv HTML rendering of v3, which agrees with C01 (its equation numbers differ from the PDF's).

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in IM26 at (1.21)–(1.23), p. 6: the source says the similarity variable is y/√(x+x₀) with normal velocity (zf′−f)/√(x+x₀) and equation ff″+f‴=0, without f(0)=0; it should be that variable with the normal velocity halved, equation f‴+ff″/2=0 and f(0)=0; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), pp. 6–7: the source says the similarity variable is y/x^((1−n)/2) with equation f‴+ff″+β(1−f′²)=0; it should be that variable times √((n+1)/2), or the equation with f‴ multiplied by 2−β; affects nothing.
- **Misprint** in KYZ17 at the sentence after (1.4), p. 4: the source says the kernel integral (1.2) is ∇^⊥(−Δ)^(−1+α)ω up to a positive factor, with ∇^⊥=(∂₂,−∂₁); it should be minus that operator, as in Zla25 (1.2); affects nothing.
- **Misprint** in DEJ24 at (3.11), p. 24: the source says u=∇^⊥(−Δ)^(−α)ω with ∇^⊥=(−∂₂,∂₁); it should be minus that, as in its (3.3)–(3.4) at α=1 and its (A.4); affects nothing.
- **Error** in DEJ24 at Theorem 1.1, p. 3 (and Theorem 2.5): the source says the twisting bounds hold for every flow near a monotone shear; it should assume in addition that a transported vorticity stays L²-close to a monotone profile; affects a stated result; corrected in print at Appendix A, Theorems A.1 and A.3, pp. 37–38.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: it states no theorem of the sixteen research papers it cites, and its four headline theorems are classical or computational (README Summary). Whether a definitions-first roadmap fits is yours to decide.
- **Licence.** AG13 (Acta Math. 2013) is uncertified in `sources.toml` and was not read; it supports one remark of §1.2.
- **Not tested.** Published versions of the fifteen arXiv texts were not compared with the arXiv numbering the locators use.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5036dc1cf1170d28ea3c0a0189bfa97722bcdd9", "job": "REV-PKG-FluidInterfacesAndBoundaryLayersDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
