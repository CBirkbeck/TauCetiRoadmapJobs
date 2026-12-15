<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35373#issuecomment-7746155816 -->
Review (claude) of e82cd98

Verdict: needs_changes

**Source independence:** 22 passages compared with 14 sources, none shared beyond formulas and definitions of a dozen words; largest share DEJ24, 18 of about 140 source citations; contents compared with DEJ24 (introduction, twisting in Hamiltonian flows, applications to fluids, correction appendix): independent. No table, figure or list is taken over.

**Research link:** the definitions are those in which Geng–Shen (2024), Córdoba–Enciso–Grubic (2023), Dávila–del Pino–Musso–Wheeler (2024), Wahlén–Weber (2022), Iyer–Masmoudi (2020, 2022), Kiselev–Yao–Zlatoš (2015) and Zlatoš (2023, 2025) state their main theorems; rests on the README's consumers section and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The remark of §2.4 states Geng–Shen's exterior-domain results without the boundary regularity the source assumes

   A consumer who takes the remark as the statement to formalise would state unique solvability of
   the resolvent problem, and analytic semigroups on `C_(0,σ)(Ω)` and `L^∞_σ(Ω)`, for every exterior
   domain in the sense the same section defines two paragraphs earlier (open, connected, bounded
   nonempty complement). The source proves this only for an exterior `C¹` domain when `d ≥ 3` and an
   exterior Lipschitz domain when `d = 2`: Theorem 1.6 opens with exactly that hypothesis (GS26
   line 233), and so does Corollary 1.7 (GS26 line 240). The README's sentence, in the remarks of
   §2.4 (line 511), reads "On exterior domains the resolvent problem is uniquely solvable in the
   class above for large |λ| in a sector (Theorem 1.6, p. 7), with analytic semigroups on
   C_(0,σ)(Ω) and L^∞_σ(Ω) (Corollary 1.7, p. 7)". The neighbouring sentences on bounded domains do
   carry the hypothesis ("bounded C¹ domains with d ≥ 3 and bounded Lipschitz domains with d = 2"),
   and the same remark records that the estimate fails on general Lipschitz domains for `d ≥ 3`, so
   the omission here is not harmless.

   The smallest change: "On exterior C¹ domains with d ≥ 3 and exterior Lipschitz domains with
   d = 2 the resolvent problem is uniquely solvable …". The definition of the solution class for an
   arbitrary exterior domain (line 495) can stay as it is: it is a definition, and asserts nothing.

**Summary.** The package is sound in its mathematics: the four headline theorems, every sampled
locator and every Check I recomputed hold, `Suggested.lean` elaborates with `sorry` as its only
warning, and the supplier citations all resolve on main. One sentence must change before
acceptance: the remark of §2.4 on exterior domains attributes to Geng–Shen's Theorem 1.6 and
Corollary 1.7 a statement for all exterior domains, where the source assumes a `C¹` boundary for
`d ≥ 3` and a Lipschitz boundary for `d = 2`. There are five small corrections and three format
notes, none blocking.

## C01 — The conventions row for KYZ17 lists an operator form whose sign, with the source's own `∇^⊥`, is the opposite of the conversion given

The table of sign conventions gives, for KYZ17 (1.2), "u = ∇^⊥(−Δ)^(−1+α)ω; kernel with
v^⊥ = (v₂, −v₁)" and the conversion "their ω is −θ". The conversion is right for the kernel
integral (1.2), which is the source's definition: at `α = 0` and a unit point vortex it gives
`(x₂, −x₁)/|x|²`, clockwise, against the counter-clockwise `K₂` here. It is wrong for the operator
form as KYZ17 write it, because their `∇^⊥` is `(∂₂, −∂₁)` (KYZ17 line 35), and
`(∂₂, −∂₁)(−Δ)⁻¹δ = (−x₂, x₁)/(2π|x|²)` is counter-clockwise, that is `ω = +θ`. The two forms
disagree by a sign in the source itself (KYZ17 lines 121–122 call them equal up to a positive
factor); Zla25 (1.2), with the same kernel, writes `−∇^⊥`. Since the model is invariant under
`θ ↦ −θ` nothing stated here is affected, but a reader converting through the operator form gets
the wrong sign.

Would the row keep only the kernel, or add "(the source's operator form, with its
`∇^⊥ = (∂₂, −∂₁)`, has the opposite sign)"? The Check of §4.1 already speaks of "KYZ17's (1.2)"
and needs no change.

## C02 — "Bounded C¹ domain" is used in three sections and tied to no definition or supplier

The remarks of §2.4 quote Geng–Shen for bounded `C¹` domains, the fifth Check of §1.2 uses a
bounded `C¹` domain and the third Check of §2.3 a `C¹` boundary, but the README defines only
Lipschitz domains (through PDE §1.6 and `Set.IsLipschitzDomain`). The class is available: PDE
§1.6 treats domains whose boundary charts are `C¹` graphs as a case of its predicate, and Tau
Ceti states the hypothesis in that form (`TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`,
`Analysis/Sobolev/LipschitzDomain/ContDiff.lean`). One clause in the Conventions saying that a
`C¹` domain is a domain whose boundary charts of PDE §1.6 have `C¹` graph functions would let a
consumer state the hypothesis of Geng–Shen's Theorem 1.1 without guessing.

## C03 — The API bullet of §1.3 on locality restates the definition

"The condition is local: it holds on Ω exactly when it holds for χu with every χ" follows by
unfolding: if `χ′u ∈ W^(1,1)_0` for all `χ′` then `χ′(χu) = (χ′χ)u` is, and conversely
`χu = χ′(χu)` for `χ′ = 1` on `supp χ`. As a target it asks an implementer for nothing. A
statement with content would be the localisation to open sets: if every point of the closure of
`Ω` has a neighbourhood `W` such that `χu ∈ W^(1,1)_0(Ω)` for every `χ` supported in `W`, the
condition holds (a partition of unity on `supp χ`).

## C04 — The label of the last Check of §2.3 says the opposite of what the Check shows

"Uniqueness needs more than finitely many complementary components" reads as a requirement that
there be more components. The Check shows that the hypothesis of finitely many complementary
components is not enough: on the slit disc, whose complement is connected, `∇^⊥Φ` is a nonzero
velocity of `w = 0` (I recomputed it: `ΔΦ` is supported on the segment, which test functions of
`Ω` avoid, and the extension by zero of `∇^⊥Φ` is `∇^⊥` of a `W^(1,2)` function). "Finitely many
complementary components do not suffice for uniqueness" says it.

## C05 — Theorem 1.4 of EPP25 is cited beside the claim that the flat periodic sheet is stationary

In §3.2 the sentence "EPP25's flat periodic sheet … is a stationary one on the torus (EPP25,
p. 4, and Theorem 1.4, p. 5)" cites a theorem that states the opposite phenomenon: infinitely
many admissible weak solutions with that sheet as initial datum (EPP25 lines 181–184). That the
sheet is a stationary vortex-sheet solution is this roadmap's own Check (the first of §3.2). Cite
p. 4 for the datum and say what Theorem 1.4 is cited for, or drop it from that sentence.

## N01 — Three `version_note` entries of `sources.toml` carry process words

"added in triage, not in the filed list" (KYZ17, DLSz09), "doi from the filed target" (CEG26) and
"added in design for the curvature sign" (SZ08) describe how the manifest was assembled, not the
source.

## N02 — The convention `dist(z, ∅) = +∞` of §5.3 is not Mathlib's `Metric.infDist`

`Metric.infDist z ∅ = 0`, while `Metric.infEDist z ∅ = ⊤`. The README states its convention, so
nothing is wrong; a clause naming the extended distance would spare an implementer the slip.

## N03 — The consumers are named by subject only

`## Downstream consumers` lists subjects. Naming, for each, the theorem of the cited paper that a
consumer would state (the manifest already records Theorem 1.1 of Zla26, Theorems 1.7–1.8 of
IM26b, Theorem 1.1 of DdPMW26) would make the test of the dictionary explicit.

## Supplier citations

Every section is new; each cross-roadmap citation was opened on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | IncompressibleFluids §1.1 | yes | yes | weak divergence and solenoidal fields; `TauCeti.IsSolenoidalOn`, `TauCeti.solenoidalLp` at the pin |
| 1.2 | PDE §1.6 | yes | yes | Lipschitz predicate, extension operator `exists_extension` for `1 ≤ p ≤ ∞` |
| 1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem for compactly supported `C¹` fields on bounded Lipschitz domains |
| 1.2 | EllipticSystemsAndElasticity §2.3 | yes | yes | Bogovskiĭ's operator on mean-zero test functions, `W^(k+1,p)` bounds, bounded connected Lipschitz |
| 1.2 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham in `W^(−1,p)` gives `q ∈ L^p_0` with `ℓ = −∇q`; with `ℓ = w ∈ L^(p′)` this is `q ∈ W^(1,p′)` |
| 1.3 | PDE §1.2, §1.6 | yes | yes | `W^(k,p)_0` as closure of test functions; trace agrees with restriction, `ker T = W^(1,p)_0` for `1 ≤ p < ∞` |
| 2.1 | IncompressibleFluids Conventions, §1.1 | yes | yes | index conventions and the classical solution concept are in its Conventions |
| 2.2 | IncompressibleFluids §6.1 | yes | yes | shear example with `ω = −g′` |
| 2.3 | IncompressibleFluids §6.1, §6.2, §6.5 | yes | yes | `K₂ = x^⊥/(2π‖x‖²)`; Yudovich on `ℝ²` |
| 2.3 | PDE §1.6, §4.2 | yes | yes | trace; Lax–Milgram for `ℓ ∈ H⁻¹` |
| 2.4 | IncompressibleFluids §1.4, §2.2 | yes | yes | `−ℙΔ = −Δ` on `H²_σ`; generator `νΔ` on `H²_σ` |
| 2.4 | EllipticSystemsAndElasticity §3.1, §10.1 | yes | yes | Leray's formulation and recovery of the pressure |
| 2.4 | PDE §1.2 | yes | yes | |
| 3.1 | IncompressibleFluids Conventions | yes | yes | |
| 3.2 | IncompressibleFluids §1.1, §6.1 | yes | yes | vorticity tensor `∇u − (∇u)ᵀ = ωJ` |
| 3.2 | GeometricMeasureTheory §6.2; PDE §1.6 | yes | yes | graph normal; Lipschitz-graph surface measure `√(1 + ‖∇γ‖²) dx` |
| 4.1 | IncompressibleFluids §6.1, §6.2 | yes | yes | |
| 4.1 | RieszPotentialTheory §1.2 | yes | yes | `𝓕(A(n,α)|x|^(α−n)) = |ξ|^(−α)`, `0 < α < n`; used at `n = 2`, order `2 − 2α ∈ (1, 2)` |
| 5.1, 7.1, 7.2 | IncompressibleFluids Conventions | yes | yes | |
| 6.1 | IncompressibleFluids §6.1 | yes | yes | |

Dependency check output: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`. No UPWARD or CYCLE
line. All five supplier roadmaps are on main. `additions.json` is empty and the README has no gap.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.2 headline, `L^p_σ = no-penetration` on bounded connected Lipschitz `Ω` | `d = 1`, `Ω = (a, b)`; slit disc; `E′` free in the Lean signature | `d = 1`: both sides `{0}` (solenoidal test fields have `φ′ = 0`; `∫uφ′ = 0` for all `φ` forces `u` constant, hence 0). Slit disc: `u = η′(r)e_θ`, `∇φ = ρ′θ e_r + (ρ/r)e_θ`, `∫u·∇φ = 2π∫ρη′ ≠ 0` while test fields give 0, so the spaces differ. `E′`: a nonempty frontier forces `E ≃ ℝ × E′`, so it is determined | holds; hypothesis needed | none |
| §1.2 Checks | disc rotation and uniform flow; `1_(r<1/2) x^⊥`; flow past a disc | `u·n = cos θ ≠ 0` for `(1,0)`; jump `1/2` gives `L^∞` distance `≥ 1/4`; `u_r = (1 − r⁻²)cos θ = 0` at `r = 1` | true | none |
| §1.1 periodic slab | `J = [a,b]`, `[0,∞)`, `ℝ` | boundary components 2, 1, 0 | true | none |
| §2.1 weak forms | sign of `f`; Galilean boost | integrating `∂_t v + div(v⊗v) + ∇p − f` against `φ` gives `∫(v·∂_tφ + v⊗v:∇φ + p div φ + f·φ) = 0`, matching DLSz09 (2) | true | none |
| §2.3 circulation | annulus `u = x^⊥/‖x‖²`; channel shear | `−∫χ′(r)/r dx = −2π(χ(2) − χ(1)) = 2π`; mean of `∇^⊥ψ` is `−∫(ψ(x,1) − ψ(x,0)) = 0` | true | none |
| §2.3 uniqueness and its failure | `ℝ²`; slit disc | Liouville for an `L²_loc` div-free curl-free field tending to 0; `∇^⊥Φ ≠ 0` with curl 0 in `𝒟′(Ω)` | true | C04 (label) |
| §2.4 headline, Stokes operator | sign; `Ω = ℝ^d`; `λ > 0`; strip with growing pressure | `closedFormOperator` sends `ju` to `h` with `q(u,v) = ⟨h, jv⟩`, so `A = −T` has `(Au,u) = −‖∇w‖² ≤ 0`; shifted form `q + λ‖j·‖²` coercive with constant `min(1, λ)`; on `ℝ^d` testing `Δw = f` with `ℙφ` gives the generator graph; strip: `−U″ − G + λU = G c − G + G − G c = 0`, `U(0) = U(1) = 0` | holds | none |
| §2.4 operator in a class | single-valuedness; injectivity | `(0, f)` in the graph iff `f = −∇p ∈ X` for some `(0, p) ∈ 𝒞` | true | none |
| §2.4 remark on exterior domains | hypothesis of the source | source: exterior `C¹` (`d ≥ 3`) or Lipschitz (`d = 2`); README: all exterior domains | overclaim | R01 |
| §3.2 jump formula | `d = 1`, `v = sign x`; flat sheet; tanh shear; oscillating counterexample | `∂v = 2δ = [v]ν δ`; `[v]·Jν = 2e₁·(−1,0) = −2`, and `ω = −∂₂u₁ = −2δ`; `−δ⁻¹sech²` has mass `−2`; `∫₀¹ t⁻²|cos t⁻²| dt = ½∫₁^∞ s^(−1/2)|cos s| ds = ∞` | true | none |
| §4.1 headline, constant `C_α` | `α = 0`, `1/2`; direct computation | `c = A(2, 2−2α)/(2π)^(2−2α) = Γ(α)/(π 4^(1−α) Γ(1−α))`; `−J∇(c|x|^(−2α)) = 2αc x^⊥|x|^(−2−2α)`; `2αc = 4^α Γ(1+α)/(2πΓ(1−α))`; `C₀ = 1/(2π)`; `C_(1/2) = 2·(1/2)Γ(1/2)/(2πΓ(1/2)) = 1/(2π)` | holds | none |
| §4.1 integrability and symbol | `α → −1/2`, `α → 1/2`; torus mode | `∫₀ r^(2α) dr` finite iff `α > −1/2`; `∫₀ r^(−2α) dr` finite iff `α < 1/2`; `ξ = k/2π` gives `−i|k|^(−2+2α)k^⊥` | true | none |
| §4.1 sign conventions | unit point vortex at `α = 0` in each source's law | Zla25, Zla26, KYZ17 kernel: clockwise, so `−θ`; DEJ24 (3.11) with `∇^⊥ = (−∂₂,∂₁)`: `−θ`; MZ24, HHM25: as here; KYZ17 operator form: counter-clockwise, `+θ` | table right except the KYZ17 operator form | C01 |
| §4.1 half-plane non-invariance | disc of radius 1/2 at height `h` | circulation `π/4`, distance `2h`, speed `(π/4)/(4πh) = 1/(16h)` | true | none |
| §4.2 patch solutions | union versus per-component Hausdorff motion; disc patch | components are separated by `δ > 0`, so for small `h` the distance of the unions is the maximum over `k`; circle moved by `√(R² + h²|u|²) − R = O(h²)` | agrees with KYZ17 Definition 1.2 | none |
| §5.2 Taylor coefficient | still water; upside-down; sign against CEG26 | `a = −∇P·n = g e_d·e_d = g`; `g e_d·(−e_d) = −g`; Hopf: `P > 0` inside, `P = 0` on the surface, so `−∂_n P > 0` for the outward normal | true | none |
| §5.3 degenerate condition | diameter `D`, `dist ≤ 1` and `> 1` | `dist ≤ 1`: `a ≥ c·dist ≥ c′dist`; `dist > 1`: `a ≥ c ≥ c·dist/D` | true | N02 |
| §6.1 vorticity functions | `ψ = −cY − ω₀Y²/2`; Couette; Euler identity | velocity `(−c − ω₀Y, 0)`, `−Δψ = ω₀`; `ψ = Y²/2`, vorticity `−1`; `(u·∇)u = ∇(|u|²/2) + ωJu` with `Ju = ∇ψ` | true | none |
| §6.2 Bernoulli condition | laminar flow; graph curvature | `Q = c²/2 + gh`, `Q′ = c²/2`, `Q″ = c²`; `H = div N = −η″/(1+η′²)^(3/2)`, equal to 1 at the crest of `−X²/2`; sphere `(d−1)/R` | true | none |
| §6.3 steady waves | laminar flow against WW24 (2.3), (2.9) | `ψ = λ(Y − h)`: 0 on `S`, `−λh` on the bed, so `m = λh`; `Q′ = λ²/2` as in the source | true | none |
| §6.4, §6.5 | DdPMW26 normalisation `c = d = 1` | `Ψ_S(−1) = 1 − ω/2 = β`, `m = ω/2 − 1`, `Q = 1/2` | true | none |
| §7.1 Prandtl equations | `ν`-scaling | `V∂_yU = √νṼ·Ũ_Y/√ν`, `ν∂_y²U = Ũ_YY` | true | none |
| §7.2 Prandtl scaling | both momentum equations | `v u_Y = VU_y`; `εΔu = U_yy + εU_xx`; second equation divided by `√ε` gives `P_y/ε` | matches IM26 (1.9)–(1.11) | none |
| §7.3 headline, Blasius | general `U_∞, ν, x₀`; source's printed form; `√2` rescaling | `z_x = −z/(2s)`, `U_x = −U_∞zf″/(2s) = −V_y`; `UU_x + VU_y = −U_∞²ff″/(2s)`; `νU_yy = U_∞²f‴/s`; printed IM26 form: `U_x + V_y = zf″/(2s) ≠ 0`; `g‴ + gg″ = 2(f‴ + ff″/2)` | holds | none |
| §7.4 Falkner–Skan | `β = 0`, `1`; unnormalised variable | `β = 2m/(m+1)`, `m + 1 = 2/(2−β) > 0`; with `η = y x^((m−1)/2)`: `F‴ + ((m+1)/2)FF″ + m(1 − F′²) = 0`, times `2 − β`; `β = 0`: `f″ = f″(0)e^(−∫f)` | true | none |

Lean signatures: the elaborated type of each of the 14 declarations was compared with its README
statement; no section binder is lost and the generality agrees (the Stokes statements for every
open set of a finite-dimensional real inner product space, the gSQG statement for
`0 < α < 1/2` on an oriented plane, the Blasius statement for `U_∞, ν > 0` and any `x₀`).
Nothing changed.

One-tactic probe, on a copy of the file: each of the five sorried theorems was tried with
`rfl`, `simp`, `infer_instance` and `exact?`; none closes. No declaration restates a definition,
mirrors a Check or computes a value. No padding.

Headline theorems: the Summary lists four (solenoidal fields on Lipschitz domains; the Stokes
operator on an open set, with the whole-space comparison; the gSQG kernel; the Blasius profile).
All four are stated in `Suggested.lean`. The module docstring names the complex Stokes operator
as not statable, for want of complexified solenoidal spaces at the pins; I found none.

Overlap check: read IncompressibleFluids (main), IncompressibleFlows (open), PlanePotentialFlowAndLift
(open), StokesReciprocity, QuasilinearHyperbolicSystems, EllipticSystemsAndElasticity and
GeneralEllipticBoundaryProblems (main); nothing shared. IncompressibleFluids lists domains with
boundary, the Stokes operator on a domain, boundary layers, water waves, patches and sheets as
outside it; IncompressibleFlows works on tori and Euclidean space and leaves bounded domains out;
GeneralEllipticBoundaryProblems leaves the Stokes operator on domains out; PlanePotentialFlowAndLift
owns complex potentials and the flow past a cylinder, which §1.2 uses only as a Check.

Source independence: 22 passages compared with 14 sources, none shared beyond formulas and
definitions of a dozen words; largest share DEJ24, 18 of about 140 source citations; contents
compared with DEJ24 (introduction, twisting in Hamiltonian flows, applications to fluids,
correction appendix): independent. No table, figure or list is taken over.

Research link: the definitions are those in which Geng–Shen (2024), Córdoba–Enciso–Grubic (2023),
Dávila–del Pino–Musso–Wheeler (2024), Wahlén–Weber (2022), Iyer–Masmoudi (2020, 2022),
Kiselev–Yao–Zlatoš (2015) and Zlatoš (2023, 2025) state their main theorems; rests on the README's
consumers section and the sources read.

## Verified sound

- Elaboration: `Suggested.lean` elaborates at the pins; five warnings, all `sorry`. No
  `set_option`, no sorried data, `theorem` throughout, 241 lines.
- Sources, the seeded sample (15 targets, 14 texts opened): §1.1 (DEJ24 Theorem 1.1 and Appendix
  A with Theorems A.1 and A.3; MZ24 (1.1); CEG26 Remark 2.1); §2.1 (DLSz09 (1)–(2); EPP25 p. 3;
  DEJ24 (3.1)–(3.2)); §2.4 (GS26 (1.1)–(1.3), (1.9), Theorem 1.1, Remarks 1.2–1.3, p. 4,
  Corollary 1.5, Theorem 1.6, Corollary 1.7); §3.2 (EPP25 p. 4, Theorem 1.4); §4.1 (Zla25
  (1.1)–(1.3); KYZ17 (1.2); DEJ24 (3.10)–(3.11), Lemma 3.9, Theorem 3.10); §4.2 (KYZ17
  Definitions 1.1–1.2, (1.6), Remarks 2–4, the nested-patch note; Zla25 p. 2 and Theorem 1.3;
  HHM25 (1.5)–(1.6), (3.6)); §5.2 (CEG26 after (2.15), (2.21), Hopf's lemma on p. 8, (1.3));
  §6.1–§6.3, §6.5 (WW24 (2.3a)–(2.3d), the hypothesis on γ, Lemma 2.1, (2.7)–(2.11); DdPMW26
  (1.1)–(1.9) and the definition of overhanging); §7.1–§7.4 (IM26 (1.1)–(1.13), (1.21)–(1.24);
  IM26b (1.1)–(1.6), Lemma 1.1, (1.21)–(1.24)). Every theorem number and page is as cited; the
  one statement the source does not support as written is R01. No locator was flagged by the
  author as unverified. Outside the sample I also opened Zla26 (1.1)–(1.2), SZ08 pp. 1 and 4,
  HHM25 (1.1) and CEG26 (1.1)–(1.3).
- Library names: 45 cited declarations located at the pins by file and definition, among them
  `TauCeti.solenoidalLp` (`Analysis/PDE/Incompressible/Solenoidal.lean`, the annihilator of test
  gradients for every `1 ≤ p ≤ ∞`), `TauCeti.topologicalClosure_map_solenoidalSubmodule`
  (`…/Incompressible/Density.lean`), `TauCeti.SolenoidalW1p.IsTestField` and
  `…dense_setOf_exists_mem_solenoidalSubmodule` (same file),
  `ContinuousLinearMap.closedFormOperator` with its graph, self-adjointness and resolvent lemmas
  (`Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic.lean`),
  `TauCeti.mem_graph_generator_stokesSemigroup_iff` (`…/Incompressible/StokesSemigroup.lean`),
  `Orientation.IsYudovichSolution` (`…/Incompressible/Yudovich.lean`), `Orientation.biotSavartKernel`
  (`…/BiotSavart/Basic.lean`, `Jx/(2π‖x‖²)`), `Set.IsLipschitzDomain`
  (`Analysis/Sobolev/LipschitzDomain/Basic.lean`), `TauCeti.IsJordanCurve`
  (`Topology/JordanCurve/Basic.lean`), Mathlib `AddCircle.fourierCoeff`, `TestFunction.monoCLM`,
  `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`. None is missing. All 14
  backticked names the README presents as its own are declared in `Suggested.lean`.
- Duplication: no target is stated by Mathlib, Tau Ceti or another roadmap; the whole-space
  cases are cited to IncompressibleFluids and recovered by Checks.
- Arrangement: seven layers by subject, drawn from sixteen papers; no layer corresponds to a
  source's section.
- Downstream use: GS26 Theorem 1.1, 6 clauses: bounded Lipschitz domain, `d = 2` → PDE §1.6;
  bounded `C¹` domain, `d ≥ 3` → PDE §1.6 with `C¹` graphs, not named in the README (C02);
  `λ` in a complex sector → Mathlib; `F ∈ L^∞_σ(Ω; ℂ^d)` → §1.2; solution `(u, p)` of the
  resolvent problem with no-slip → §2.4, §1.3; the bound `|λ|‖u‖_∞ ≤ C‖F‖_∞` → Mathlib. A real
  version (`λ > 0`, through `IsStokesPair`, with `Set.IsLipschitzDomain`) elaborates in a trial file
  against the package's definitions with no further hypothesis.
- Downstream use: DdPMW26 Theorem 1.1, 6 clauses: constant vorticity → §6.1; steady wave with
  `Ψ = 0` on `S` and `Ψ = β` on the bed → §6.3; Bernoulli condition → §6.2; solitary limit
  `Ψ_S` with `c = d = 1` → §6.4; overhanging → §6.5; evenness → §6.3 (symmetric).
- Downstream use: Zla25 Theorem 1.3 (finite-time loss of `H³` patch solutions on the half-plane
  for `α ∈ (0, 1/4]`), 4 clauses: half-plane law → §4.1; patch solution → §4.2; `H^m` class,
  bounded on compact time intervals → §4.2; sign conversion → Conventions.

## Not verifiable

- AG13, Lemma 6.3: the manifest records it as uncertified; it is cited through GS26 p. 4 only and
  the text was not read.
- The published versions: every locator was checked against the arXiv version the manifest
  names; the published numbering was not compared.
- Displays in the OCR texts of DdPMW26 (the factors ½ in (1.3), (1.7) and (1.9)) and GS26
  ((1.10)–(1.11)) are garbled; I relied on the surrounding sentences, which fix the values.
- Some of the cited library names sit in modules whose compiled files were not available for
  a `#check`; I read their declarations in the pinned sources instead.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in IM26 at (1.21)–(1.23), p. 6: the source says the similarity variable is y/√(x+x₀) with normal velocity (zf′−f)/√(x+x₀) and equation ff″+f‴=0, without f(0)=0; it should be that variable with normal velocity halved, equation f‴+ff″/2=0 and f(0)=0, or variable y/√(2(x+x₀)); affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), pp. 6–7: the source says the similarity variable is y/x^((1−n)/2) with equation f‴+ff″+β(1−f′²)=0; it should be that variable times √((n+1)/2), or the equation with f‴ multiplied by 2−β; affects nothing.
- **Misprint** in KYZ17 at the sentence after (1.4), p. 4: the source says the kernel integral (1.2) is ∇^⊥(−Δ)^(−1+α)ω up to a positive factor, with ∇^⊥=(∂₂,−∂₁); it should be minus that operator, as in Zla25 (1.2); affects nothing.
- **Error** in DEJ24 at Theorem 1.1, p. 3 (and Theorem 2.5): the source says the twisting bounds hold for every flow near a monotone shear; it should assume in addition that a transported vorticity stays L²-close to a monotone profile; affects a stated result; corrected in print at Appendix A, Theorems A.1 and A.3, pp. 37–38.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: it states no theorem of the sixteen research papers it cites; its four headline theorems are classical or computational (README Summary). Whether a definitions-first roadmap fits is yours to decide.
- **Licence.** AG13 (Acta Math. 2013) is uncertified in `sources.toml` and was not read; it supports one remark of §1.2.
- **Not tested.** Published versions of the fifteen arXiv texts were not compared with the arXiv numbering the locators use.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e82cd983e4d1cafdde5cb4c43939f8043313f45a", "job": "REV-PKG-FluidInterfacesAndBoundaryLayersDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
