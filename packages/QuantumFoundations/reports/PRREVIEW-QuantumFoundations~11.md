# Review of QuantumFoundations (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three changed lines re-point this roadmap's citations of NoncompactQuantumSymmetry from its Layer 6 (M3) to the sections M3.2 and M3.3 that this pull request creates there; both sections were read at this head and state what §9.1 and the Check of §9.8 use, and the projection, covariance and cocycle formulas on the changed lines were recomputed and hold. The folder is unchanged since the previous review, whose one small correction is therefore still open. Accepted, with one small correction (the covered-circle convention §9.1 compares with is fixed in M3.1, not M3.2) and no format notes; nothing is left for a human to decide.

## C01 — §9.1 sends the reader to M3.2 for a covered-circle convention that M3.1 fixes

§9.1 asks for a comparison "with M3.2's direct integral, its radial measure and covered-circle convention" (README line 884), and its *Needs:* line names only NoncompactQuantumSymmetry M3.2 (line 890). A reader who opens M3.2 for the convention finds the phrase "the SO(2) or covering-circle characters in the restriction of V_j" and no parameterization. The convention itself (the cover's character `e^(inθ)` with `φ = 2θ`, helicity `n/2`, central character `(−1)^n`) is stated in M3.1 (NoncompactQuantumSymmetry README lines 2041–2042 at this head); the former citation "Layer 6" covered it, the narrowed one reaches it only through M3.2's own *Needs:*. Either add "M3.1 (the covered-circle character labels)" to §9.1's *Needs:* line, or write "M3.1's covered-circle convention" in the sentence.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §9.1 `P_m(n) = ∏_(m′≠m)(n·S − m′)/(m−m′)` | j = 0; j = ½ | j = 0: empty product, `P₀ = 1`; j = ½: `(n·S+½)/1 = (1+n·σ)/2`, `(n·S−½)/(−1) = (1−n·σ)/2`; sum 1, product 0, traces 1 | holds |
| §9.1 covariance `P_m(R_sn) = D_j(s)P_m(n)D_j(s)*` with `D_j(s_z(θ)) = exp(−iθS_z)` | n = e_x, rotation about z, first order in θ | `e^(−iθS_z)S_xe^(iθS_z) = S_x − iθ[S_z,S_x] = S_x + θS_y`; `R_z(θ)e_x·S = S_x + θS_y`; the reversed `D*PD` gives `S_x − θS_y` | direction as stated |
| §9.1 ladder eigenvalues and symbol | n = 2j; j = ½; Fourier kernel `e^(−2πix·ξ)` | h = 2S_z has eigenvalues 2j, 2j−2, …, −2j, so m = −j…j, 2j+1 values; `a₀ = (g₊+g₋)/2`, `b₀ = (g₊−g₋)/2`, channels `a₀±b₀ = g_±`; `−Δ ↦ 4π²|ξ|²` | holds |
| §9.1's use of M3.2 (localized model, radial measure, multiplicity-one circle weights) | `V_j` restricted to the circle, j = 1 | weights −1, 0, 1, each once (3 = dim); `d³p = r²dr dΩ`; M3.2 states the model `L²(ℝ³;V_j)`, radii r > 0, `r²dr` | M3.2 states these; the labels' parameterization is M3.1's (C01) |
| §9.8 Check: `c_f(g₂,g₁) = −τ(g₂,g₁)` with `σ₁ = t₁` | R = 1, `v₂ = e₁`, `a₁ = 3e₁`, `t₁ = 2` | `τ(g₂,g₁) = 3 + (2/2)·1 = 4`; `c_f(g₂,g₁) = −3 − 1 = −4` | holds |
| M3.3's `τ(g₁,g₂) = v₁·R₁a₂ + (t₂/2)|v₁|²`, cited by the Check | g₁ = (v = e₁), g₂ = (t = 2), g₃ = (a = e₁), law `a₁+R₁a₂+t₂v₁` | `τ(g₁,g₂)+τ(g₁g₂,g₃) = 1+1 = 2`; `τ(g₂,g₃)+τ(g₁,g₂g₃) = 0+2 = 2` | cocycle identity holds, time term included |
| P.4's Check, cited for the mass `−m` sector | linearization of τ at the identity | `Dτ = v·a′ − v′·a` (the quadratic term has no mixed derivative); `−τ` gives `[K_i,T_j] = −δ_ij M`, and `z ↦ −z` carries `exp(imz)` to `exp(−imz)` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 (body, three times; *Needs:*) | NoncompactQuantumSymmetry M3.2 | yes, heading at its README line 2056 at this head | yes: localized `L²(ℝ³;V_j)`, decomposition over r > 0 and circle characters, `r²dr` | the convention is in M3.1 (C01) |
| §9.1 *Needs:* | CompactGroups Layer 2 | yes, on main | yes (unchanged item) | |
| §9.1 *Needs:* | UnboundedOperators UO-A07, UO-B03 | yes, on main | yes (unchanged items) | |
| §9.1 *Needs:* | Tau Ceti `TauCeti.Sl2Std`, `TauCeti.finrank_eq_of_hasPrimitiveVectorWith`, `TauCeti.lie_h_basisOfHasPrimitiveVectorWith` | yes, at the pin | yes: dimension n+1, h-eigenvalues | unchanged items |
| §9.8 Check | NoncompactQuantumSymmetry M3.3 | yes, heading at line 2074, τ defined in its text | yes, the same formula and composition law | |
| §9.8 Check | NoncompactQuantumSymmetry P.4's Check | yes (line 415) | yes: opposite extension law, `−δ_ij M`, mass `−m` | |
| §9.8 *Needs:* | VonNeumannAlgebras Layer 4 | yes, on main: "Layer 4: Preduals, normality, and normal representations" (the pull request does not change that folder) | yes: V4.Core and V4.Normality give the normal states that the localization event law `Pr_α(E) = φ_α(P(E))` and the normality Check use | unchanged item |

- Previous review (same pull request, earlier head; the folder and NoncompactQuantumSymmetry's folder are byte-identical between the two heads): no finding; its small correction C01 is not repaired and is carried above.
- Merge base against head: 10 layers at both, no heading or Lean declaration removed, added or retitled; the only edits are the three citation lines. The untouched layer citations of M3 (§9.8's body, its list item and the supplier table) still resolve, since Layer 6 keeps its id and title.
- Source locators: the changed lines carry none; none of the 15 seeded targets lies in a changed or affected passage (§9.2, §9.3, §9.5 are untouched and cite neither M3.2 nor M3.3); the README flags no locator as unverified.
- Library declarations opened at the pin: `Sl2Std` (TauCeti/Algebra/Lie/Sl2/Standard.lean), `finrank_eq_of_hasPrimitiveVectorWith` and `lie_h_basisOfHasPrimitiveVectorWith` (TauCeti/Algebra/Lie/Sl2/WeightString.lean). Seven cross-roadmap citation groups resolved (table above).
- Dependency check: `depcheck: 29 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. NoncompactQuantumSymmetry precedes QuantumFoundations in the merge order and both are on main.
- Automatic checks: all passed on this head. The pull request changes 87 READMEs and no other file; the 86 outside this folder are the pull request's own folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` (unchanged since the merge base) exits 0 with six `declaration uses sorry` warnings and nothing else. The `#check @` comparison and the one-tactic probe were not repeated (file unchanged). Downstream-use check: not run (a review of a change).
- Pull-request text: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's three lines; "NoncompactQuantumSymmetry: 6 → 5" matches M3.1–M3.5. No sentence is contradicted by this folder; no section, headline or supplier of this roadmap is removed or added.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory (main), QuantumHarmonicOscillator and SchrodingerOperatorsAndSpectralTypes (open) as listed closest; the change moves no ownership: the localized Euclidean decomposition and the Galilei cocycle are owned by NoncompactQuantumSymmetry M3.2 and M3.3 and cited here; nothing shared.

Source independence: changed passages only; 3 changed lines compared, none of them source wording (each replaces a supplier id, M3 or Layer 6, by M3.2 or M3.3), 0 sources involved; arrangement not compared (no layer added, removed or reordered).

Research link: the end theorems are the Hilbertization and state-space characterizations of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983) and Connes (1974), and the ray-symmetry theorems of Uhlhorn (1963) and Gehér; rests on the README's summary and References.

## Not verifiable

- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015, Gudder–Boyce 1970: recorded as uncertified; no changed line cites them.
- The description's tree-wide counts from its sectioning script concern other folders and were not reproduced.

## Source issues

- none

## For the human reviewers

- none
