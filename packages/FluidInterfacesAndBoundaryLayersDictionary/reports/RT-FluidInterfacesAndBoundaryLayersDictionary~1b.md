<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35373#issuecomment-7748785212 -->
Red team round 1 pass b (claude) of c5036dc

Verdict: needs_changes

**Source independence:** 14 passages compared with 13 sources (definitions of §1.2, §2.1, §2.2, §2.4, §3.1, §3.2, §4.1, §4.2, §5.1, §6.1, §6.4, §7.3, §7.4 and two docstrings), none shared beyond formulas and hypothesis lists the mathematics forces; largest share CEG26, about 17 of 101 locators; contents compared with CEG26 (its sections 1–6: introduction, preliminaries, a priori energy estimate, local existence, singularity formation, Dirichlet-to-Neumann map) and with DEJ24: independent, no layer corresponds to a section of either.

**Research link:** The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) With Lebesgue measure on ℝ^d and p = ∞, `solenoidalClosure` is the image of C_(0,σ)(Ω), not of L^∞_σ(Ω)

   In §1.2, the paragraph defining `solenoidalClosure ν p Ω` (README lines 182–186) allows
   1 ≤ p ≤ ∞ and ends "with ν Lebesgue measure on ℝ^d it is the image of L^p_σ(Ω) under extension by
   zero", with no restriction on p; the docstring of `solenoidalClosure` in `Suggested.lean` (lines
   74–75) says the same. By the roadmap's own convention (Conventions, Tensors; §1.2, third space),
   L^∞_σ(Ω) is the no-penetration subspace of L^∞, and the closure of the solenoidal test fields in
   L^∞ is C_(0,σ)(Ω). So at p = ∞ the sentence says that the L^∞ closure of the test fields is
   L^∞_σ(Ω), which the sixth Check of the same section refutes: on the unit disc
   u = 1_(|x|<1/2) x^⊥ lies in L^∞_σ(Ω) and is at L^∞ distance at least 1/4 from every continuous
   field, hence from every test field. The preceding clause of the same sentence gets the case
   distinction right for ν the restriction to Ω; only the second clause lost it. An implementer who
   takes the docstring as the specification of the p = ∞ case proves a false identification.
   Smallest repair, in both places: "with ν Lebesgue measure on ℝ^d it is the image under extension
   by zero of L^p_σ(Ω) for p < ∞, and of C_(0,σ)(Ω) for p = ∞". On the disc witness the repaired
   sentence is true: the field is in neither closure.

2. **F02** (P2) The identification of §2.3 on ℝ² uses Weyl's lemma, which its `*Needs:*` line does not cite

   The first Check of §2.3 (README lines 435–438) states that on Ω = ℝ² a pair (ω, u) is a Yudovich
   solution exactly when ω is `Orientation.IsYudovichSolution` and u(t) = ω(t) ⋆ K₂, "because the
   difference of two velocities has harmonic bounded components tending to zero"; the paragraph
   before the `*Needs:*` line (line 411) rests the uniqueness on ℝ² on this Check, and the Scope
   section promises it as the Check that recovers IncompressibleFluids §6.5. The difference v of two
   velocities is only square integrable on compact sets, with div v = 0 and curl v = 0 in 𝒟′(ℝ²). Its
   components are weakly harmonic (Δv₁ = ∂₁ div v − ∂₂ curl v = 0), and to apply the cited Liouville
   theorem `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant` one needs a harmonic
   representative: that is Weyl's lemma. Nothing in the `*Needs:*` line of §2.3 (lines 418–422), in
   the Layer 2 Dependencies or in the supplier contracts provides it; the sections of PDE that are
   cited (§1.6, §4.2) do not state it. It is owned: PDE §3.1 states "a locally integrable function
   that is weakly harmonic is almost everywhere equal to a harmonic function", and the pinned Tau
   Ceti has the ∂̄ form `HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq`
   (`TauCeti/Analysis/Complex/Wirtinger/Weyl.lean`), which applies directly because v₁ − i v₂ is
   weakly holomorphic when div v = curl v = 0. Smallest repair: add "PDE §3.1 (Weyl's lemma)" to the
   `*Needs:*` line of §2.3, to the PDE item of the Layer 2 Dependencies and to "From
   TauCetiRoadmap.PDE" in the supplier contracts, and say "by Weyl's lemma" in the Check. PDE is on
   main, so the edge is downward.

Two findings (both P2, each repaired by one clause or one citation), five small corrections and
one format note. The four headline theorems are true as typed in `Suggested.lean` on every
instance I computed, every supplier section cited exists and states what is used, and the
dependency check reports no upward edge and no cycle.

## C01 — The third conjunct of `blasiusProfile_spec` holds by unfolding the definitions

At y = 0 the Blasius variable is 0 · √(…) = 0, so the profile at (x, 0) is
(U_∞ f′(0), −½√(νU_∞/(x + x₀)) f(0)), and with x + x₀ > 0 and U_∞, ν > 0 it vanishes exactly when
f(0) = f′(0) = 0: `Suggested.lean` lines 236 and 212–221. This is the second Check of §7.3 word for
word, and as a target it asks an implementer for nothing beyond `simp` on the two definitions. The
first two conjuncts (divergence-free; Prandtl equation ⇔ f‴ + ff″/2 = 0) are the content. Delete
the third conjunct from `Suggested.lean` and the matching sentence of its docstring; the README
keeps the statement in the headline bullet and the Check.

## C02 — The closing line of the References points to a file the roadmap folder will not contain

The last paragraph of the README (line 1373) says the locators are to "the arXiv versions listed
in `sources.toml`". No roadmap folder on the content repository's main branch carries a
`sources.toml`, so a reader of the published roadmap finds no such file. Each reference entry
already names its arXiv version (for example "arXiv:2303.00027v4"), so the sentence can read
"Locators are to the arXiv versions listed above, whose printed page numbers equal the PDF page
numbers." (I confirmed the page claim on eight of the texts: the number printed at the foot or head
of each page equals its position.)

## C03 — Zla25, Theorem 1.3 is a finite-time singularity theorem, cited as if it concerned the equivalence of the patch formulations

In §4.2 (line 799) the sentence listing the equivalence of the contour and Hausdorff forms, the
weak form, and "Yudovich solutions of patch form are patch solutions" as theorems of KYZ17 ends
"(also Zla25, Theorem 1.3, p. 5)". That theorem (Zla25 line 200) says that solutions of the H³
gSQG patch model on the half-plane cease to exist in finite time for α ∈ (0, 1/4]; it says nothing
about the equivalences. It is correctly cited under Downstream consumers. Remove the parenthesis
here, or say what it is cited for ("the patch model whose blow-up is Zla25, Theorem 1.3").

## C04 — CEG26 (4.5) is the bound a ≥ c·dist(z, z_*), without the truncation by 1

§5.3 (lines 900–902) attributes the degenerate condition a(z) ≥ c min{1, dist(z, Z(t))} to "CEG26,
(4.5), p. 25, with one corner z_*". The source's condition is inf σ/|z − z_*| > 1/A (CEG26 lines
1206–1210), with no minimum. The roadmap's form is its own (it is what makes the cornerless case
the classical condition), and the third Check of §5.3 already proves the two agree on surfaces of
bounded diameter with a corner. Say so at the citation: "(CEG26, (4.5), p. 25, states
a ≥ c|z − z_*| for one corner z_* of a bounded region; third Check below)".

## C05 — The second Check of §1.1 does not say which map is the bijection

"Restriction to [0, L) × J is a bijection between continuous functions on the channel and
continuous L-periodic functions on ℝ × J" (lines 155–156): restriction to [0, L) × J takes either
kind of function to a function on [0, L) × J, not one kind to the other, and it is not onto the
continuous functions there. What is meant is that composition with the quotient map
ℝ × J → (ℝ/Lℤ) × J is a bijection from continuous functions on the channel onto continuous
L-periodic functions on ℝ × J, and that either is determined by its restriction to [0, L) × J.

## N01 — The Conventions table renames DEJ24's parameter under the heading "As written"

DEJ24 (3.11) writes its exponent as α (DEJ24 lines 922–923); the row for it (line 101) and §4.1
(line 735) write it as a. Since the roadmap's α is 1 − (their α), the renaming is sensible, but
the column headed "As written" should say "their α, written a here".

## Tables

### Declarations of `Suggested.lean` (14 read; elaborated types compared with the README)

I ran no Lean. I compared the elaborated type of every declaration with its README statement: no
declaration lost a section binder its statement needs, and nothing changed.

| declaration | section, context in scope | instances computed | result |
| --- | --- | --- | --- |
| `solenoidalClosure` (abbrev) | Walls; E real inner product, finite-dimensional, Borel; ν finite on compacts, `Fact (1 ≤ p)` | Ω = ℝ^d, 1 < p < ∞: equals `TauCeti.solenoidalLp` by `TauCeti.topologicalClosure_map_solenoidalSubmodule`; disc, p = ∞: 1_(r<1/2)x^⊥ at distance ≥ 1/4, so closure ≠ L^∞_σ | body is the stated closure; docstring wrong at p = ∞ with Lebesgue measure (R01) |
| `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | Walls; 1 < p, p ≠ ∞, bounded, `IsConnected`, `IsLipschitzDomain E'` | d = 1, Ω = (a, b): both sides {0} (test fields with u′ = 0 vanish; ∫uφ′ = 0 for all φ on ℝ forces u = 0). d = 0: both {0}. Annulus 1 < r < 2: x^⊥/r² = ∇^⊥log r lies in both sides (log r is constant on each boundary circle). Slit disc: left side misses ∇^⊥η(r), ∫u·∇(ρθ) = 2π∫ρη′ ≠ 0, and the slit disc is not a Lipschitz domain | true on the instances; the hypothesis that excludes the counterexample is present |
| `stokesFormSpace`, `dirichletForm`, `IsStokesPair` (defs) | Stokes; same E | Ω = ∅: form space {0}. ℝ^d, u a solenoidal test field: q(u, v) = −(Δu, v), so (u, Δu) is a pair, sign of Δ | real bodies on pinned carriers; match §2.4 |
| `exists_isSelfAdjoint_stokesOperator` | Stokes | single-valued because j(V) is dense in L²_σ(Ω); (Au, u) = −q(w, w) ≤ 0; λ‖u‖² + q(u, u) = 0 ⇒ u = 0; Ω = ∅: zero space, 0 operator | true; graph condition determines A, not vacuous |
| `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | Stokes; ν = 1 ≠ 0 as `mem_graph_generator_stokesSemigroup_iff` needs | d = 1: both sides on the zero space. General d: testing q(w, ℙφ) = q(w, φ) and (f, ℙφ) = (f, φ) gives Δu = f in 𝒟′ | true; not one library lemma |
| `gsqgConstant`, `gsqgKernelVelocity` (defs) | GSQG; `Fact (finrank = 2)`, orientation explicit | C₀ = 1/(2π); C_(1/2) = 2Γ(3/2)/(2πΓ(1/2)) = 1/(2π) | match §4.1 |
| `inner_gsqgKernelVelocity_eq_fourierInv` | GSQG; 0 < α < 1/2, θ Schwartz real | kernel of (2π|ξ|)^(−2+2α) is c|x|^(−2α), c = A(2, 2 − 2α)/(2π)^(2−2α) = Γ(α)/(π4^(1−α)Γ(1 − α)); −J∇(c|x|^(−2α)) = 2αc Jx|x|^(−2−2α); 2αc = 4^αΓ(1 + α)/(2πΓ(1 − α)); α = 1/2: c = 1/(2π), the kernel of (−Δ)^(−1/2) in the plane; α → 0: K₂, curl u = +θ | true; sign and constant agree on both sides |
| `IsStationaryPrandtlSolution`, `blasiusVariable`, `blasiusProfile` (defs) | Prandtl; no variables | U = V = 0, dpE = 0 on an open set: all clauses hold | match §7.1, §7.3 |
| `blasiusProfile_spec` | Prandtl; U_∞, ν > 0, f ∈ C³ | s = x + x₀: U_x = −U_∞zf″/(2s), V_y = +U_∞zf″/(2s); UU_x + VU_y = −U_∞²ff″/(2s); νU_yy = U_∞²f‴/s; y ↦ z onto (0, ∞). IM26's printed variant: U_x + V_y = zf″/(2s) ≠ 0 | true; third conjunct is definitional (C01) |

### Adversarial pass (values computed)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, planar rotation | ψ = |x|²/2 | u = x^⊥ = (−x₂, x₁), ω = 2 = Δψ; (∇u − ∇uᵀ)₂₁ = ω = (ωJ)₂₁ | holds | none |
| Conventions, gSQG at α = 0 | ψ = (−Δ)⁻¹θ | curl(−∇^⊥ψ) = −Δψ = θ | holds | none |
| Conventions, sign table | Zla25 (1.2), Zla26 (1.1), KYZ17 (1.2) and p. 2, DEJ24 (3.11), HHM25 (1.1) | Zla25: −∇^⊥_Z(−Δ)^(−1+α)θ with ∇^⊥_Z = −J∇ is the law here at −θ; Zla26: ∇^⊥_ZΔ⁻¹ω has curl −ω; KYZ17 kernel uses −J(x − y), its operator form has the other sign; DEJ24: J∇(−Δ)^(−a)ω is the law here at −ω | all rows hold | none |
| Conventions, curvature | sphere radius R; graph η = −X²/2 | H = (d − 1)/R; H = −η″/(1 + η′²)^(3/2) = 1 at the crest | holds | none |
| Conventions, Bernoulli | laminar speed λ, surface Y = h | Q = λ²/2 + gh, Q′ = λ²/2, Q″ = λ² | holds | none |
| §1.2 slit-disc Check | u = ∇^⊥η(r), φ = ρ(r)θ | u·∇φ = η′ρ/r; ∫ = 2π∫₀¹ρη′ | holds | none |
| §1.2 disc Check | 1_(r<1/2)x^⊥ | ∇^⊥ of Ψ with Ψ′ = r·1_(r<1/2); jump 1/2 | holds; refutes the p = ∞ clause of the `solenoidalClosure` sentence | R01 |
| §1.2 exterior Check | ∇(x₁ + x₁/r²) | u_r = (1 − 1/r²)cos θ = 0 at r = 1 | holds | none |
| §1.3 Checks | Couette, Poiseuille, uniform flow | (x₂, 0) vanishes at x₂ = 0, equals (1, 0) at x₂ = 1; x₂(1 − x₂) vanishes at both | holds | none |
| §2.1 weak form | pair ∂_tv + div(v⊗v) + ∇p = f with φ | ∫(v·∂_tφ + (v⊗v):∇φ + p div φ + f·φ) = 0 | sign holds | none |
| §2.2 torus Check | ω* = sin y under DEJ24 (3.11) | u = ∇^⊥ sin y = (−cos y, 0); scalar vorticity −sin x₂ | holds | none |
| §2.3 circulation | annulus, u = x^⊥/r², χ radial | Γ = −∫χ′(r)/r dx = −2π(χ(2) − χ(1)) = 2π; Stokes' theorem gives ∮u·τ counter-clockwise | holds | none |
| §2.3 curl identity | smooth u | ∫u·∇^⊥φ = ∫(∂₂u₁ − ∂₁u₂)φ = −∫ωφ | holds | none |
| §2.3 slit-disc Check | Φ ∈ W^(1,2)_0(D), −ΔΦ = line measure on [1/4, 3/4] × {0} | curl ∇^⊥Φ = ΔΦ = 0 in 𝒟′(Ω); complement of the slit disc connected, no data | holds | none |
| §2.3 ℝ² Check | difference v of two velocities | weakly harmonic components; needs a harmonic representative | true, input uncited | R02 |
| §2.4 strip Check | U = (G/λ)(1 − cosh(√λ(y − 1/2))/cosh(√λ/2)) | U″ = −G·ratio, so −U″ − G + λU = 0; U(0) = U(1) = 0 | holds | none |
| §2.4 planar Check | u = ∇^⊥ψ, ψ ∈ C_c^∞(Ω) | (Au, u) = ∫∇Δψ·∇ψ = −‖Δψ‖² = −‖∇u‖² | holds | none |
| §2.4 class operator | (0, p) ∈ 𝒞 with ∇p ∈ X ∖ {0} | (0, −∇p) is in the graph | "exactly when" holds both ways | none |
| §3.2 jump formula | v = sign(x₂)e₁, ν = e₂; v = sign(x₂)e₂ | [v] = 2e₁, [v]·Jν = −2, vorticity −2δ; divergence 2δ | holds | none |
| §3.2 negative control | x₂ sin(x₂⁻²) | ∫₀¹t⁻²|cos t⁻²|dt = ½∫₁^∞s^(−1/2)|cos s|ds = ∞; |x₂ sin(x₂⁻²)| ≤ 1 | holds | none |
| §4.1 torus mode | θ = e^(ik·x) on (ℝ/2πℤ)² | ξ = k/2π: −2πiJξ(2π|ξ|)^(−2+2α) = −i|k|^(−2+2α)k^⊥ | holds | none |
| §4.1 half-plane | disc radius 1/2 at (0, h), α = 0 | image vortex of strength π/4 at distance 2h: speed (π/4)/(2π·2h) = 1/(16h) | holds | none |
| §5.1–§5.3 | still water, upside down, resting ball, frame change | a = g; a = −g; P = σ(d − 1)/R; D_t(v + gte_d) = −∇P; min{1, δ} ≥ δ/max{1, D} for δ ≤ D | hold | none |
| §5.3 empty corner set | Z = ∅ | `Metric.infEDist` = ∞, min = 1; `Metric.infDist` = 0 | holds | none |
| §6.1–§6.4 | ψ = −cY − ω₀Y²/2; Couette ψ = Y²/2; DdPMW26 c = d = 1 | velocity (−c − ω₀Y, 0), −Δψ = ω₀; vorticity −1; Q = 1/2, Ψ_S(−1) = 1 − ω/2, m = ω/2 − 1 | hold | none |
| §7.1–§7.2 scaling | Y = y/√ν, Ṽ = V/√ν; v = √εV, Y = √εy | V∂_yU = Ṽ∂_YŨ, ν∂_y²U = ∂_Y²Ũ; second equation divided by √ε gives P_y/ε | hold | none |
| §7.3 second normalisation | g(η) = f(√2η)/√2 | g‴ + gg″ = 2(f‴ + ff″/2); V = (ηg′ − g)/√(2(x + x₀)) | holds | none |
| §7.4 | β = 0, 1; η without √((m + 1)/2) | m = 0, 1; equation f‴ + ((m + 1)/2)ff″ + m(1 − f′²) = 0, times 2 − β = 2/(m + 1) gives (2 − β)f‴ + ff″ + β(1 − f′²) = 0; f″ = f″(0)exp(−∫f) at β = 0 | holds | none |

### Supplier citations

Every roadmap cited is on the content repository's main branch; I opened each section there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | IncompressibleFluids §1.1 | yes | yes | weak divergence, solenoidal test fields, density on E |
| §1.2 | PDE §1.6 | yes | yes | Lipschitz predicate, extension operator for 1 ≤ p ≤ ∞ |
| §1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem for compactly supported C¹ fields on bounded Lipschitz domains |
| §1.2 | EllipticSystemsAndElasticity §2.3 | yes | yes | B from mean-zero test functions to test fields, div Bf = f, W^(1,p) bound, bounded connected Lipschitz |
| §1.2 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham in W^(−1,p): ℓ(v) = ∫q div v with q ∈ L^p_0 |
| §1.3 | PDE §1.2 | yes | yes | W^(k,p)_0 as closure of test functions, 1 ≤ p ≤ ∞ |
| §1.3 | PDE §1.6 | yes | yes | trace equals restriction on continuous functions, kernel W^(1,p)_0, 1 ≤ p < ∞ |
| §2.1 | IncompressibleFluids Conventions | yes | yes | classical solutions, index conventions |
| §2.1 | IncompressibleFluids §1.1 | yes | yes | weak divergence |
| §2.2 | IncompressibleFluids §6.1 | yes | yes | shear Check: ω = −g′ |
| §2.3 | IncompressibleFluids §6.1 | yes | yes | scalar vorticity |
| §2.3 | IncompressibleFluids §6.2 | yes | yes | K₂ ⋆ ω bounded, solenoidal, with vorticity ω for ω ∈ L¹ ∩ L^∞ |
| §2.3 | IncompressibleFluids §6.5 | yes | yes | Yudovich solutions on ℝ² with the same weak form |
| §2.3 | PDE §1.6 | yes | yes | trace on the half-disc |
| §2.3 | PDE §4.2 | yes | yes | Lax–Milgram for f ∈ L² and for ℓ ∈ H⁻¹ |
| §2.3 | (none) Weyl's lemma | PDE §3.1 | not cited | R02 |
| §2.4 | IncompressibleFluids §1.4 | yes | yes | H¹_σ, ℙ onto H¹_σ, −ℙΔ = −Δ on H²_σ |
| §2.4 | IncompressibleFluids §2.2 | yes | yes | Stokes semigroup, generator νΔ on H²_σ |
| §2.4 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham |
| §2.4 | EllipticSystemsAndElasticity §10.1 | yes | yes | Leray's formulation and the pressure |
| §2.4 | PDE §1.2 | yes | yes | W^(1,2)_0 |
| §3.1 | IncompressibleFluids Conventions | yes | yes | fields and gradients |
| §3.2 | IncompressibleFluids §1.1, §6.1 | yes | yes | weak divergence; vorticity tensor ∇u − (∇u)ᵀ = ωJ |
| §3.2 | GeometricMeasureTheory §6.2 | yes | yes | graph normal (−1, ∇γ)/√(1 + |∇γ|²) pointing out |
| §3.2 | PDE §1.6 | yes | yes | surface measure of a Lipschitz graph |
| §4.1 | IncompressibleFluids §6.1, §6.2 | yes | yes | Biot–Savart kernel x^⊥/(2π|x|²) |
| §4.1 | RieszPotentialTheory §1.2 | yes | yes | ∫|x|^(α−n)φ = A(n, α)⁻¹∫|ξ|^(−α)𝓕φ, 0 < α < n, Schwartz φ; constant recomputed |
| §5.1 | IncompressibleFluids Conventions | yes | yes | |
| §6.1 | IncompressibleFluids §6.1 | yes | yes | |
| §7.1, §7.2 | IncompressibleFluids Conventions | yes | yes | |

Scope statements about roadmaps not consumed were also checked: IncompressibleFluids' Scope lists
domains with boundary, the Stokes operator on a domain, no-slip, boundary layers, free boundaries
and water waves, vortex patches and vortex sheets as outside it; GeneralEllipticBoundaryProblems'
Scope excludes the Stokes operator and its semigroup. No roadmap on main or open roadmap whose
files I could search states the Prandtl equations, the Falkner–Skan or Blasius profiles, the
Rayleigh–Taylor condition, the Bernoulli free-surface condition, the kinematic condition or the
no-penetration spaces of a domain.

### Dependency check

```
depcheck: 33 roadmaps, 127 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The package adds nothing to a supplier (`additions.json` is empty)
and states no gap.

## Verified sound

- Declarations read: 14 of 14 (5 theorems, 9 definitions, 6 `sorry`, all in theorem bodies). No
  `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; every Lean name is in the
  README and every backticked name of the roadmap's own is declared.
- Targets read: all 23 sections of Layers 1–7 and the Conventions, line by line.
- Headline theorems: the four listed in the README are all stated in `Suggested.lean` (the second
  as two theorems); none is forced through a stand-in. The only item named as not statable (the
  complex Stokes operator) is named in the module docstring with what it lacks.
- Checks tested: the README has 100 Check items. I recomputed every one that carries a formula, a
  value or a counterexample (the large majority; the table above shows the values) and found all
  of them true. The remaining few only restate an invariance under translations or reflections;
  I read them and did not compute anything for them.
- Locators verified against the texts: about 75 in 15 sources (DEJ24 10, CEG26 11, GS26 9, KYZ17 8,
  WW24 6, IM26b 6, DdPMW26 5, IM26 4, Zla25 4, HHM25 3, SZ08 2, EPP25 2, MZ24 2, DLSz09 2, Zla26
  1). All resolve to the stated page; two do not support the sentence they stand in (C03, C04).
- Pinned declarations opened: every Tau Ceti and Mathlib declaration named in a `*Needs:*` line or
  in the supplier contracts (about 40), all present under the stated names
  (`TauCeti.solenoidalLp` is defined by pairings with gradients of test functions on the whole
  space against the given measure, so with the restricted measure it is the no-penetration
  subspace, as §1.2 says; `TauCeti.stokesSemigroup` takes the viscosity as `ℝ≥0` and its generator
  lemma needs ν ≠ 0; `ContinuousLinearMap.closedFormOperator` sends ju to h with q(u, v) = ⟪h, jv⟫,
  so A is minus it, as stated).
- Sibling citations checked: 30 rows above, all found and adequate.
- Library duplication: no pinned declaration states the Lipschitz-domain identification, a Stokes
  operator on an open set, the gSQG kernel or the Blasius computation.

## Not verifiable

- The 2026 journal data in six reference entries (CEG26, IM26, DdPMW26, IM26b, Zla26, GS26): I
  read only the arXiv versions.
- AG13, Lemma 6.3: recorded as uncertified; I confirmed only that GS26 (line 118) cites that
  lemma for the description of C_(0,σ)(Ω).
- EPP25, p. 3 (the pressure-free form), WW24 (2.11), p. 8, and CEG26, pp. 5–6 and p. 8 (corners,
  the two-sided bound): the pages exist and treat the subject, but OCR damage or length kept me
  from matching the exact display.
- Ownership against open pull requests was checked by searching the open roadmaps' READMEs for the
  objects; pull requests that bundle many roadmaps return their whole title list for a match, and
  I did not open each of those.

## Questions for the author

- In §5.1 the data allow g = 0, and the infinite-depth periodic variant asks P → +∞ as
  x_d → −∞. With g = 0 still water has P = 0. Is the variant meant for g > 0 only (CEG26, Remark
  2.1, says g > 0 matters there)?
- The first Check of §1.2 applies GeometricMeasureTheory §6.2, stated for compactly supported C¹
  fields on the whole space, to φu with u "C¹ of the closure". Is "C¹ of the closure" meant as
  "restriction of a C¹ field on ℝ^d"?

Source independence: 14 passages compared with 13 sources (definitions of §1.2, §2.1, §2.2, §2.4, §3.1, §3.2, §4.1, §4.2, §5.1, §6.1, §6.4, §7.3, §7.4 and two docstrings), none shared beyond formulas and hypothesis lists the mathematics forces; largest share CEG26, about 17 of 101 locators; contents compared with CEG26 (its sections 1–6: introduction, preliminaries, a priori energy estimate, local existence, singularity formation, Dirichlet-to-Neumann map) and with DEJ24: independent, no layer corresponds to a section of either.

Research link: The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers and the sources read.

## Source issues

- **Error** in DEJ24 at Theorem 1.1, p. 3, and Theorem 2.5: the source says the Lagrangian deviation of a flow L²-close to a shear obeys the stated twisting bounds; it should be assumed in addition that a transported vorticity stays L²-close to a profile with derivative bounded below; affects a stated result; corrected in print at Appendix A, Theorem A.3, p. 38.
- **Misprint** in IM26 at (1.21)–(1.23), p. 6: the source says the Blasius field uses z = y/√(x + x₀), the factor 1/√(x + x₀) in the normal velocity and the equation ff″ + f‴ = 0, without f(0) = 0; it should be either the equation f‴ + ff″/2 = 0, with the factor ½ in the normal velocity, or √(2(x + x₀)) in both places, and f(0) = 0; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), pp. 6–7: the source says the similarity variable is y x^((n−1)/2) with the equation f‴ + ff″ + β(1 − f′²) = 0; it should be the variable √((n + 1)/2) y x^((n−1)/2), or the equation (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.
- **Misprint** in KYZ17 at the Biot–Savart law of p. 2 and the sentence after (1.2), p. 4: the source says the kernel integral (1.2) equals ∇^⊥(−Δ)^(−1+α)ω up to a positive factor, with ∇^⊥ = (∂₂, −∂₁); it should be −∇^⊥(−Δ)^(−1+α)ω, as Zla25 (1.2) writes; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary of definitions; its four headline theorems are standard facts for which the README gives proof routes through suppliers and no literature locator for the theorem itself (README lines 204–212, 536–543, 749–753, 1136–1141).
- Scope: headline 4 (`blasiusProfile_spec`) is a differentiation identity for an explicit field; whether that is a headline is yours to decide (Suggested.lean lines 229–237).
- Licence: AG13 (Abe–Giga, Acta Math. 2013) is cited through GS26, p. 4, without its text; it is recorded as uncertified.
- Not tested: the 2026 journal volumes given for six references were not checked against the publishers; locators are to the arXiv versions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5036dc1cf1170d28ea3c0a0189bfa97722bcdd9", "job": "RT-FluidInterfacesAndBoundaryLayersDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
