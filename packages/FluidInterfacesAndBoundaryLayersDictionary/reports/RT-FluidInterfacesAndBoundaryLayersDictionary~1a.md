<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35373#issuecomment-7748302434 -->
Red team round 1 pass a (claude) of c5036dc

Verdict: accepted

**Source independence:** 16 passages compared with 11 sources (the definitions of KYZ17 1.1 and 1.2, GS26 p. 4 and Theorem 1.6, CEG26 Remark 2.1 and (4.5), WW24 pp. 6 and 8, DdPMW26 p. 2, IM26 p. 6, IM26b Lemma 1.1, MZ24 Theorem 1.1, DEJ24 Theorem A.3, EPP25 p. 4, Zla25 p. 2, SZ08 p. 4), none shared beyond formulas and hypotheses that can be written one way; largest share DEJ24, 19 of 152 citations (CEG26 and WW24 18 each); contents compared with DEJ24, CEG26 and WW24: independent (no layer follows a source's sections; each layer draws on three or more papers).

**Research link:** The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; README, Downstream consumers, and the sources' introductions, which were read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; four small corrections and three format notes, none blocking. Every line of
`packages/FluidInterfacesAndBoundaryLayersDictionary/README.md` (1374 lines) and of
`Suggested.lean` (241 lines) was read. No finding (P1 or P2) survived verification: each of the
four headline statements was recomputed and is true as typed, every supplier section cited exists
on main and states what is used, every Tau Ceti and Mathlib declaration named exists at the pins,
and every source locator that could be opened supports its sentence.

## C01 — The route of the Stokes headline applies Tau Ceti's closed-form lemmas to a space that has no inner product at the pin

In the Headline bullet of §2.4 (line 536) the route is "the operator of the closed form q along j
and Tau Ceti's lemmas on it", naming `ContinuousLinearMap.isSelfAdjoint_closedFormOperator` and
`ContinuousLinearMap.isResolventAt_closedFormOperator_neg_ofReal`. Both lemmas stand in a section
of `TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic.lean` whose variables are
`[InnerProductSpace 𝕜 V] [CompleteSpace V]`, while `stokesFormSpace Ω` is a submodule of
`TauCeti.SolenoidalW1p E 2 volume`, which at the pin carries only `NormedAddCommGroup`,
`NormedSpace ℝ` and `CompleteSpace` instances (`TauCeti/Analysis/PDE/Incompressible/Sobolev.lean`),
its norm measuring gradients in the operator norm. An implementer who follows the route as written
finds that the lemmas do not apply to the carrier of the Lean signature. The definition paragraph
(line 475) already says that the two norms are equivalent; the route does not say that this is a
step. Would add one clause to the route: V(Ω) is given the W^(1,2) inner product with the
Hilbert–Schmidt norm on gradients, an equivalent norm on `stokesFormSpace Ω`, and the operator is
transported along that continuous linear equivalence
(`ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv`, in
`TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedForm/Transport.lean`). The statement is
unaffected: it does not mention the norm of V.

## C02 — "All four spaces are closed" in §1.2 counts the test fields among them

The list of §1.2 (lines 174–180) has four bullets, the first of which is C^∞_(c,σ)(Ω); the first
fact after the Needs line (line 193) then says that all four spaces are closed. The test fields
are not closed in any Lᵖ(Ω)^d (they are dense in L^p_σ(Ω) and a proper subspace of it on the unit
disc, where 1_(|x|<1/2) x^⊥ of the sixth Check lies in the closure for p < ∞ and is not smooth),
so a reader cannot tell which four spaces and which ambient spaces are meant. The sentence is true
of L^p_σ(Ω), the no-penetration subspaces of Lᵖ(Ω)^d for 1 ≤ p ≤ ∞, and C_(0,σ)(Ω), each in its
Lᵖ or L^∞. Would say "The three kinds of closed subspace (L^p_σ(Ω), the no-penetration subspace of
Lᵖ(Ω)^d, C_(0,σ)(Ω)) are closed in Lᵖ(Ω)^d, resp. L^∞(Ω)^d".

## C03 — The second Check of §1.1 calls the identification "restriction to [0, L) × J"

In the Checks of §1.1 (line 155), restriction to [0, L) × J is said to be a bijection between
continuous functions on the channel and continuous L-periodic functions on ℝ × J. Restriction to
[0, L) × J takes a periodic function on ℝ × J to a function on [0, L) × J, which is neither of the
two sets named; and a continuous function on [0, L) × J need not come from a continuous function
on the channel (x ↦ x on [0, L)). What is meant is composition with the quotient map
ℝ × J → (ℝ/Lℤ) × J, which is the bijection, and whose inverse is determined by the values on
[0, L) × J. Would say so.

## C04 — DEJ24, Lemma 3.9 is cited for shears on rectangular tori, which it does not treat

In §2.2 (line 344) the sentence on the rectangular torus (ℝ/Lℤ) × (ℝ/L′ℤ), with horizontal
profiles of period L′ and vertical shears (0, V(x₁)) of period L, ends "(DEJ24, Lemma 3.9, p. 25)".
That lemma (DEJ24 line 940) is the L² Lyapunov stability of the one steady state sin(y) on the
square torus (ℝ/2πℤ)², among solutions odd in y; it has no rectangular torus and no vertical
shear. The sentence itself is a definition and needs no source. Would move the citation to the
example it supports, as the second Check of §2.2 already does ("the steady state ω* = sin(y) of
DEJ24, Lemma 3.9"), or write "for the example sin(y) on the square torus, DEJ24, Lemma 3.9, p. 25".

## N01 — The whole-space comparison of §2.4 is a declared target in one place and "§2.4's Check" in another

The bullet "The whole space" of §2.4 (line 546) is a target with a route and a declaration
(`isStokesPair_top_iff_mem_graph_generator_stokesSemigroup`), and the summary lists it in the
second headline; the contracts under IncompressibleFluids (line 1306) and the Scope paragraph
(line 1234) call the same statement a Check. One word for it in the three places.

## N02 — The docstring of `blasiusProfile_spec` names the wrong pair as the inconsistent one

The docstring says that IM26 prints "the variable y/√(x + x₀) with the equation f‴ + f f″ = 0, a
combination that is not divergence-free". Whether the field is divergence-free is decided by the
variable and the coefficient of V, not by the equation: with z = y/√(x + x₀) and
V = (zf′ − f)/√(x + x₀), U_x + V_y = zf″/(2(x + x₀)), as §7.3 of the README says correctly
(line 1130). "The variable y/√(x + x₀) with V = (zf′ − f)/√(x + x₀)" would match the README.

## N03 — §6.4 uses `Metric.hausdorffDist` without listing it

The definition of a solitary wave (line 1018) measures the vertical sections in Hausdorff
distance; the Mathlib contract (line 1267) lists `Metric.hausdorffDist` for §6.4, the `*Needs:*`
line of §6.4 does not.

## Declarations of Suggested.lean

The elaborated types supplied with the brief were compared, one by one, with the README
statements; none has lost a binder, and nothing in the file was changed (this pass is read-only
and ran no Lean).

| declaration | kind, section, context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `solenoidalClosure` | abbrev, Walls; E finite-dimensional inner product space, Borel; ν finite on compacts, `Fact (1 ≤ p)` in its own binders | §1.2 | d = 0 and d = 1: test fields are 0, closure {0} | real body, agrees |
| `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | theorem; `1 < p`, `p ≠ ∞`, bounded, connected, `IsLipschitzDomain E'` | §1.2 headline | d = 1, Ω = (a, b): left {0}; right {u : u′ = 0 on ℝ for the zero extension} = {0}. Slit disc (not Lipschitz): ∫ u·∇φ = 2π∫ρη′ ≠ 0 while it vanishes on test fields, so the hypothesis is used. Empty frontier forces E = 0, both sides 0 | true as typed |
| `stokesFormSpace` | def, Stokes | §2.4 | Ω = ⊤: all of H¹_σ by the pinned density; Ω = ∅: {0}; `monoCLM` is the inclusion since Ω ≤ ⊤ | agrees |
| `dirichletForm` | def | §2.4 | u = ∇^⊥ψ, ψ a test function: q(u, u) = ‖D²ψ‖² = ‖Δψ‖² | agrees |
| `IsStokesPair` | def | §2.4 | test field u on ℝ^d: q(u, v) = −(Δu, v), so (u, Δu) is a pair; sign that of Δ | agrees |
| `exists_isSelfAdjoint_stokesOperator` | theorem, every open Ω | §2.4 headline | Ω = ∅ or d = 1: H = V = 0, A = 0 on the zero space, all four clauses hold; f unique because jV is dense in H; ⟨Au, u⟩ = −q(w, w) ≤ 0; t > 0: t‖u‖² + q(u, u) coercive | true as typed |
| `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | theorem, u f in L²_σ(E) | §2.4, the whole space | u Gaussian curl in the plane: both sides give f = Δu; ⇒: test against Pφ + ∇π, the gradient part pairs to 0 with ∇u (div u = 0) and with f ∈ L²_σ | true as typed |
| `gsqgConstant` | def | §4.1 | C₀ = 1/(2π); C_(1/2) = 2·(√π/2)/(2π√π) = 1/(2π) | agrees |
| `gsqgKernelVelocity` | def; F of `finrank = 2`, orientation o | §4.1 | integrand O(|x − y|^(−1−2α)), locally integrable iff α < 1/2 | agrees |
| `inner_gsqgKernelVelocity_eq_fourierInv` | theorem, 0 < α < 1/2, θ Schwartz | §4.1 headline | RieszPotentialTheory's A(2, 2 − 2α) = π^(1−2α)Γ(α)/Γ(1 − α); kernel of (2π|ξ|)^(−2+2α) is c|x|^(−2α), c = 4^(α−1)Γ(α)/(πΓ(1 − α)); −J∇ gives 2αc x^⊥|x|^(−2−2α); 2αc = 4^αΓ(1 + α)/(2πΓ(1 − α)). Sign at α → 0: 2πi(ξ₁û₂ − ξ₂û₁) = θ̂, so curl u = θ. Both sides change sign with o | true as typed |
| `IsStationaryPrandtlSolution` | def, no section variables | §7.1 | U = V = 0, dpE = 0: holds; U = 1, V = 0: holds (no boundary condition in the predicate, as the README says) | agrees |
| `blasiusVariable`, `blasiusProfile` | defs | §7.3 | at y = 0: z = 0, U = U_∞f′(0), V = −½√(νU_∞/s) f(0) | agree |
| `blasiusProfile_spec` | theorem, U_∞, ν > 0, f ∈ C³ | §7.3 headline | s = x + x₀: U_x = −U_∞zf″/(2s), V_y = +U_∞zf″/(2s); UU_x + VU_y = −U_∞²ff″/(2s), νU_yy = U_∞²f‴/s; regularity clauses of the predicate hold for every C³ f, so the iff reduces to the ODE on z ∈ (0, ∞) | true as typed |

Headline theorems of the README: four (summary, lines 18–35). All four are stated, with the
whole-space half of the second as its own theorem. None is padding by the one-tactic probe: the
solenoidal identification needs Bogovskiĭ and de Rham, the two Stokes theorems the form set-up
and the Leray decomposition, the gSQG theorem the Fourier transform of the Riesz kernel, and the
Blasius theorem a chain-rule computation in two variables against a regularity predicate. The module docstring names the one statement that is
not statable (the complex Stokes operator) and what is missing.

## Adversarial pass on the README

| statement | instances tried | values | result |
| --- | --- | --- | --- |
| §1.2 slit-disc Check | u = ∇^⊥η(\|x\|), φ = ρ(\|x\|)θ | u·∇φ = η′ρ/r, integral 2π∫ρη′; 0 on test fields | holds |
| §1.2 flow past a disc | r = 1 | ∂_r((r + 1/r)cos θ) = (1 − 1/r²)cos θ = 0 | holds |
| §1.2 L^∞_σ ≠ C_(0,σ) | 1_(r<1/2)x^⊥ | jump 1/2, distance ≥ 1/4 | holds |
| §2.1 weak form | sign | −∫v·∂_tφ − ∫v⊗v:∇φ − ∫p div φ = ∫f·φ | holds |
| §2.3 circulation | annulus, u = x^⊥/\|x\|² | −2π(χ(2) − χ(1)) = 2π; general: −∮_(∂Ω near K) u·τ, counter-clockwise round K | holds |
| §2.3 slit-disc non-uniqueness | Φ with −ΔΦ a measure on the slit | curl 0 in 𝒟′(Ω), zero extension is ∇^⊥ of a W^(1,2)(ℝ²) function, complement connected | holds |
| §2.4 strip Check | U = (G/λ)(1 − cosh(√λ(y − ½))/cosh(√λ/2)) | −U″ + λU = G, U(0) = U(1) = 0 | holds |
| §2.4 class operator | single-valuedness | (0, f) in the graph iff f = −∇p ∈ X | holds |
| §3.2 jump formula | v = sign(x): v′ = 2δ, ν = +1; flat sheet | [v]·Jν = 2e₁·(−1, 0) = −2 = −∂₂v₁ | holds |
| §3.2 gradient Check | s = t⁻² | ½∫₁^∞ s^(−1/2)\|cos s\| ds = ∞ | holds |
| §4.1 half-plane Check | disc of radius ½ at height h | (π/4)/(2π·2h) = 1/(16h) | holds |
| §4.1 torus Check | k = 2πξ | −2πiJξ(2π\|ξ\|)^(−2+2α) = −i\|k\|^(−2+2α)k^⊥ | holds |
| Conventions, sign table | Zla25 (1.2), Zla26 (1.1), KYZ17 p. 2 and (1.2), HHM25 (1.1), MZ24 (1.1) | Zla: −(∂₂, −∂₁)(−Δ)^(−1+α)θ = +J∇(−Δ)^(−1+α)θ, the law here at −θ; KYZ17 operator form = the law here, kernel (1.2) its negative | holds |
| §5.1 frame change | v′ = v(t, x − gt²e_d/2) + gte_d | ∂_tv′ + v′·∇v′ = ∂_tv + v·∇v + ge_d = −∇P | holds |
| §5.2 | still water, upside down | a = g, a = −g | holds |
| §5.3 third Check | dist ≤ 1, dist > 1 | min{1, dist} ≥ dist/max{1, D} in both | holds |
| Conventions, curvature | sphere; graph η = −X²/2 | (d − 1)/R; −η″ = 1 | holds |
| §6.1 Euler identity | u = (ψ_Y, −ψ_X) | u·∇u = ∇\|u\|²/2 + ωJu, Ju = ∇ψ | holds |
| §6.4 second Check | c = d = 1 | Ψ_S(−1) = 1 − ω/2, Q = ½ | holds |
| §7.2 | scaling | UV_x + VV_y + P_y/ε = Δ_εV after division by √ε | holds |
| §7.3 remark on IM26 | z = y/√s, V = (zf′ − f)/√s | U_x + V_y = zf″/(2s); z = y/√(2s) form gives f‴ + ff″ = 0 | holds |
| §7.3 third Check | g(η) = f(√2η)/√2 | g‴ + gg″ = 2(f‴ + ff″/2) | holds |
| §7.4 third Check and remark on IM26b | a² = (m + 1)/2 | UU_x + VU_y = x^(2m−1)(mf′² − a²ff″), U_yy = a²x^(2m−1)f‴; without the factor: (2 − β)f‴ + ff″ + β(1 − f′²) = 0 | holds |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | IncompressibleFluids §1.1 | yes, on main | yes | weak divergence, solenoidal test fields |
| §1.2 | PDE §1.6 | yes | yes | predicate, extension operator for every 1 ≤ p ≤ ∞ |
| §1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem on bounded Lipschitz domains, for a Check |
| §1.2 | EllipticSystemsAndElasticity §2.3 | yes | yes | B maps mean-zero test functions to test fields, W^(k+1,p) bounds, bounded connected Lipschitz |
| §1.2 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham in W^(−1,p), same domains (layer opening) |
| §1.3 | PDE §1.2, §1.6 | yes | yes | W^(1,p)_0 as a closure; trace kernel |
| §2.1 | IncompressibleFluids Conventions, §1.1 | yes | yes | index conventions |
| §2.2 | IncompressibleFluids §6.1 | yes | yes | shear Check, ω = −g′ |
| §2.3 | IncompressibleFluids §6.1, §6.2, §6.5 | yes | yes | K₂, Yudovich weak form on ℝ² |
| §2.3 | PDE §1.6, §4.2 | yes | yes | trace; Lax–Milgram for functionals in H⁻¹ |
| §2.4 | IncompressibleFluids §1.4, §2.2 | yes | yes | −ℙΔ on H²_σ; generator νΔ |
| §2.4 | EllipticSystemsAndElasticity §3.1, §10.1 | yes | yes | Leray's formulation and the pressure |
| §2.4 | PDE §1.2 | yes | yes | |
| §3.2 | IncompressibleFluids §1.1, §6.1; GeometricMeasureTheory §6.2; PDE §1.6 | yes | yes | graph normal; Lipschitz-graph surface measure |
| §3.1, §5.1, §7.1, §7.2 | IncompressibleFluids Conventions | yes | yes | |
| §4.1 | IncompressibleFluids §6.1, §6.2 | yes | yes | |
| §4.1 | RieszPotentialTheory §1.2 | yes | yes | 0 < α < n covers s = 2 − 2α ∈ (1, 2); constant A(n, α) in its Conventions |
| §6.1 | IncompressibleFluids §6.1 | yes | yes | |

Dependency check, as run:

    depcheck: 33 roadmaps, 127 edges, 0 problem(s)

No UPWARD or CYCLE line. PlanePotentialFlowAndLift and GeneralEllipticBoundaryProblems are named
only in the scope boundaries, not as suppliers; the second is on main and says, as the README
reports, that the Stokes operator and its semigroup on domains are outside its scope.

## Copyright, licences and scope

Wording, arrangement and reuse were checked as follows; no table, figure, list of examples or
numerical data of a source is taken over.

Source independence: 16 passages compared with 11 sources (the definitions of KYZ17 1.1 and 1.2, GS26 p. 4 and Theorem 1.6, CEG26 Remark 2.1 and (4.5), WW24 pp. 6 and 8, DdPMW26 p. 2, IM26 p. 6, IM26b Lemma 1.1, MZ24 Theorem 1.1, DEJ24 Theorem A.3, EPP25 p. 4, Zla25 p. 2, SZ08 p. 4), none shared beyond formulas and hypotheses that can be written one way; largest share DEJ24, 19 of 152 citations (CEG26 and WW24 18 each); contents compared with DEJ24, CEG26 and WW24: independent (no layer follows a source's sections; each layer draws on three or more papers).

Research link: The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; README, Downstream consumers, and the sources' introductions, which were read.

## Verified sound

- Declarations read: 14 of 14; elaborated types compared with the README: 14.
- Targets and definitions read: all 23 sections of the seven layers, with the Conventions.
- Check bullets: 100 of 100 read and recomputed; the rows of the table above are those with a
  sign, a constant or a counterexample. None is false; the one whose wording does not say what it
  means is C03.
- Source locators opened: about 95 distinct locators in 15 sources (CEG26 13, DEJ24 12, GS26 10,
  WW24 9, KYZ17 9, DdPMW26 7, IM26b 7, IM26 6, Zla25 5, MZ24 4, Zla26 3, EPP25 4, HHM25 3,
  DLSz09 2, SZ08 2); all support their sentences except the one of C04. Printed page numbers equal
  the page positions in every text checked (running heads read in KYZ17, WW24, IM26, DEJ24, GS26).
- Sibling citations checked: 18 rows above, all on main.
- Pinned declarations opened: 32 Tau Ceti names and 12 Mathlib names of the contracts; all exist
  with the stated meaning. `Set.IsLipschitzDomain` quantifies over frontier points only, so the
  free type `E'` of the first headline is harmless (a nonempty frontier forces E ≃ ℝ × E′).
- Ownership: no roadmap on main and no open roadmap states the solenoidal spaces of a domain, the
  Stokes operator on a domain, the gSQG kernel, the water-wave objects or the Prandtl profiles
  (searched by object in the roadmaps on main and at the open heads); IncompressibleFluids lists
  these settings as outside it (its Scope and ownership).
- Policy: no pull-request number, process word, `lemma`, `set_option`, machine path or computational
  algorithm in the README, the Lean file or the manifest; `additions.json` is empty and the
  package changes nothing outside its folder.

## Not verifiable

- AG13, Lemma 6.3: no text (paywalled, recorded as uncertified). The README cites it through
  GS26, p. 4, which was read and does attribute the description of C_(0,σ)(Ω) to that lemma.
- DEJ24, GS26, DdPMW26, EPP25 and Zla26 are read from OCR of image-only files. Fractions and
  some symbols are lost there: the range a ∈ [1/2, ∞) and the ⊥ of DEJ24 (3.11), the ½ of
  DdPMW26 (1.7) and (1.9), the kernel of Zla26 (1.2). The README's values are consistent with
  what is legible and with each other (Ψ_S(−1) = 1 − ω/2 follows from (1.7) as the README writes
  it), but the printed formulas themselves could not be read.
- No Lean was run in this pass; that the file elaborates rests on the elaborated types supplied.

## Source issues

- **Misprint** in IM26 at (1.21)–(1.23), printed page 6: the source takes z = y/√(x + x₀), V = (zf′ − f)/√(x + x₀) and ff″ + f‴ = 0, without f(0) = 0; it should be V = (zf′ − f)/(2√(x + x₀)) with f‴ + ff″/2 = 0 and f(0) = 0, or z = y/√(2(x + x₀)) throughout; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), printed pages 6–7: the source takes η = y x^((n−1)/2) with the equation f‴ + ff″ + β(1 − f′²) = 0; it should be η = √((n + 1)/2) y x^((n−1)/2), or the equation (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.
- **Error** in KYZ17 at the sentence after (1.4), printed page 4: the source says the kernel integral (1.2) is a positive multiple of its operator law ∇^⊥(−Δ)^(−1+α)ω; it should be a negative multiple, with its ∇^⊥ = (∂₂, −∂₁) and v^⊥ = (v₂, −v₁); affects nothing.
- **Error** in DEJ24 at Theorem 1.1, printed page 3 (and Theorem 2.5): the source claims flow-map bounds for every velocity L²-close to a monotone shear; it should also require a transported vorticity close to a monotone profile; affects a stated result; corrected in print at Appendix A, Theorems A.1 and A.3, printed pages 37–38.

## For the human reviewers

- Scope: the roadmap proves no theorem of the papers it cites; its four headlines are a classical density theorem, a form-method operator, a kernel constant and a chain-rule computation (README lines 13–35). Whether a dictionary of this kind is wanted is yours.
- Licence: none open. All fifteen readable sources are arXiv versions; AG13 is cited by locator only, through GS26, p. 4.
- Not tested: five sources (DEJ24, GS26, DdPMW26, EPP25, Zla26) were read from OCR; formulas with fractions there could not be compared symbol by symbol.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5036dc1cf1170d28ea3c0a0189bfa97722bcdd9", "job": "RT-FluidInterfacesAndBoundaryLayersDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
