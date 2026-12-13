# Review of QuantumFoundations (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three changed lines move this roadmap's citations of NoncompactQuantumSymmetry from its Layer 6 (M3) to M3.2 and M3.3, the sections this pull request creates in that layer. Both sections exist at this head and state what §9.1 and the Check of §9.8 use. The projection, covariance and cocycle formulas on the changed lines were recomputed and hold. Accepted, with one small correction (the covered-circle convention that §9.1 compares with is fixed in M3.1, not M3.2) and no format notes; nothing is left for a human to decide.

## C01 — §9.1 sends the reader to M3.2 for a covered-circle convention that M3.1 fixes

§9.1 asks for a comparison "with M3.2's direct integral, its radial measure and covered-circle convention" (README line 884), and its *Needs:* line now names only NoncompactQuantumSymmetry M3.2 (line 890). M3.2 decomposes the localized model over "the SO(2) or covering-circle characters in the restriction of V_j" but never parameterizes them. The convention (the character `e^(inθ)` with `φ = 2θ`, helicity `n/2` and central character `(−1)^n`) is in M3.1 (NoncompactQuantumSymmetry README line 2041 at this head). The old citation "Layer 6" covered M3.1; the narrowed one reaches it only through M3.2's own *Needs:*. A reader who opens M3.2 for the convention finds none. The repair would be to add "M3.1 (the covered-circle character labels)" to §9.1's *Needs:* line, or to write "M3.1's covered-circle convention" in the sentence.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §9.1 `P_m(n) = ∏_(m′≠m)(n·S − m′)/(m−m′)`: rank one, orthogonal, sum one | j = 0, ½, 1, 3/2, 2; random unit n | Traces all 1; `ΣP_m = 1`; `P_aP_b = 0` for a ≠ b; j = ½: `(1±n·σ)/2`; j = 1, n = e_z: `diag(1,0,0)` | holds |
| §9.1 covariance `P_m(R_sn) = D_j(s)P_m(n)D_j(s)*`, `D_j(s_z(θ)) = exp(−iθS_z)` | j = ½ to 2, random axis, θ = 0.7 | `D P D*` equals `P(Rn)` for every m; the reversed `D* P D` fails for every j > 0 | direction as stated |
| §9.1 symbol `a(ξ) = Σ_m g_m(λ(ξ))P_m(ξ/|ξ|)`, `λ = 4π²|ξ|²` | j = ½; j = 0; free model | j = ½: `a₀ = (g₊+g₋)/2`, `b₀ = (g₊−g₋)/2`, channels `a₀±b₀ = g±`; j = 0: empty product `P₀ = 1`, scalar §8.3; `−Δ ↦ 4π²|ξ|²` under `e^(−2πix·ξ)` | holds |
| §9.1's use of M3.2: localized model, radial measure, multiplicity-one circle weights | `V_j` restricted to the covering circle; `d³p` | Weights m = −j…j, 2j+1 of them in dimension 2j+1, each once; `d³p = r²dr dΩ`; `p = 2πξ` rescales by `(2π)³` | M3.2 states these; the parameterization is M3.1's (C01) |
| §9.8 Check: `c_f(g₂,g₁) = −τ(g₂,g₁)` with `σ₁ = t₁` | R = 1, `v₂ = e₁`, `a₁ = 3e₁`, `t₁ = 2` | `τ(g₂,g₁) = 3 + 1 = 4`; `c_f(g₂,g₁) = −3 − 1 = −4` | holds |
| M3.3's `τ(g₁,g₂) = v₁·R₁a₂ + (t₂/2)|v₁|²`, cited by the Check | g = (v=e₁), h = (a=e₁), k = (a=3e₁) | `τ(g,h)+τ(gh,k) = 1+3 = 4`; `τ(h,k)+τ(g,hk) = 0+4 = 4` | cocycle identity holds |
| P.4's Check, cited for the `−m` sector | the law with `−τ` | `z ↦ −z` carries the `−τ` extension to the `τ` one and `exp(imz)` to `exp(−imz)`; bracket `[K_i,T_j] = −δ_ij M` | holds |
| `projectiveCollineation_semilinear` (unchanged) | rank 2 over 𝔽₅; rank 3 over 𝔽₂ | ℙ¹(𝔽₅): all 720 bijections preserve its one line, but `|PGL(2,5)| = 120`; ℙ²(𝔽₂): 168 collineations = `|GL(3,2)|`, σ = id | `3 ≤ rank` needed |
| `projectiveCollineation_unique_scalar` (unchanged) | rank 1 over ℂ | `S = id`, `S′ = conj` induce the same map of the single point, with σ ≠ σ′ | `2 ≤ rank` needed |
| `kakutaniMackey_real` / `_complex` (unchanged) | ℝ²; ℓ² | ℝ²: a discontinuous fixed-point-free pairing of lines meets every hypothesis and comes from no inner product; ℓ²: `perp = ⊥`, `e = id` | rank ≥ 3 needed; positive case holds |
| `naimark_dilation_finite` (unchanged) | n = 1, effects (1/3, 2/3); outcomes = 0 | `V = (√(1/3), √(2/3))ᵀ`, `Q_i = E_ii`, m = 2 ≤ 2; outcomes = 0 forces 1 = 0, so n = 0 and m = 0 | holds |
| `uhlhorn` (unchanged) | ℂ² | Orthogonality pairs antipodes of the Bloch sphere; swapping two antipodal pairs preserves it, is discontinuous, is neither unitary nor antiunitary | `3 ≤ rank` needed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 (body ×3, *Needs:*) | NoncompactQuantumSymmetry M3.2 | yes, heading added by this pull request (its README line 2056) | yes: localized `L²(ℝ³;V_j)`, decomposition over r > 0 and circle characters, `r²dr` | the convention itself is in M3.1 (C01) |
| §9.1 *Needs:* | CompactGroups Layer 2 | yes, on main (under RepresentationTheory) | yes: complete reducibility (2.2), Schur for continuous intertwiners (2.3) | unchanged item |
| §9.1 *Needs:* | UnboundedOperators UO-A07 | yes, §1.7 on main | yes: maximal multiplier model | unchanged item |
| §9.1 *Needs:* | UnboundedOperators UO-B03 | yes, §2.3 on main | yes: strong commutation | unchanged item |
| §9.1 *Needs:* | Tau Ceti `TauCeti.Sl2Std`, `TauCeti.finrank_eq_of_hasPrimitiveVectorWith`, `TauCeti.lie_h_basisOfHasPrimitiveVectorWith` | yes, at the pin | yes: rank n+1, h-eigenvalues n − 2i | n = 2j gives 2j, …, −2j |
| §9.8 Check | NoncompactQuantumSymmetry M3.3 | yes, heading added by this pull request (line 2074), τ at line 2091 | yes, the same formula | |
| §9.8 Check | NoncompactQuantumSymmetry P.4's Check | yes (line 415) | yes: opposite law, `−δ_ij M`, mass `−m` | |
| §9.8 *Needs:* | NoncompactQuantumSymmetry Layers 3–9, P.3, P.4 | yes | yes; Layer 6 now contains M3.1–M3.5 | `M4.SpatialLocalization`, `M5.AffineG5` found (lines 2664, 6240) |
| §9.8 *Needs:* | VonNeumannAlgebras Layer 4 | yes, on main | yes: preduals and normality | unchanged item |

- Previous review of this folder (of another pull request's head): accepted with no open finding; nothing to repair.
- Merge base against head: 10 layers at both, none removed or retitled; headings and Lean declarations unchanged; the only edits are the three citation lines. No id this roadmap cites is dropped. NoncompactQuantumSymmetry keeps every old id and only adds M3.1–M3.5.
- Source locators: the changed lines carry none. None of the 15 seeded targets falls in a changed or affected passage, so none was checked this round. The README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.Sl2Std` (TauCeti/Algebra/Lie/Sl2/Standard.lean:151), `TauCeti.finrank_eq_of_hasPrimitiveVectorWith` and `TauCeti.lie_h_basisOfHasPrimitiveVectorWith` (TauCeti/Algebra/Lie/Sl2/WeightString.lean:469, 474). Nine cross-roadmap citations were resolved (table above).
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. NoncompactQuantumSymmetry (merge order 168) precedes QuantumFoundations (226), and both are on main.
- Automatic checks run again: every check 0, except that the count of changes outside the folder lists the 86 other READMEs this pull request revises, all folders the pull request owns. `git diff origin/main...HEAD` touches 87 READMEs and no other file.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` (unchanged since the merge base) exits 0, with six `declaration uses sorry` warnings (lines 55, 64, 76, 88, 109, 126) and nothing else. No pinned declaration proves a headline. The `#check @` comparison was not repeated (file unchanged; no binder dropped). Downstream-use check: not run (review of a change).
- Pull-request text: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's three lines. "NoncompactQuantumSymmetry: 6 → 5" matches M3.1–M3.5, and "it changes 87 READMEs" matches the diff. No sentence is contradicted, and no section, headline or supplier of this roadmap is removed or added.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory (main), QuantumHarmonicOscillator and SchrodingerOperatorsAndSpectralTypes (open). Searched all roadmaps, open and on main, for the changed objects: the spin-j Euclidean-invariant classification is held only by this roadmap's §9.1. The Galilei cocycle is owned by NoncompactQuantumSymmetry M3.3 and cited here. Nothing else is shared.

Source independence: changed passages only; 3 changed lines compared, none of them source wording (each replaces a supplier id, M3 or Layer 6 by M3.2 or M3.3), 0 sources involved. The arrangement was not compared (no layer added, removed or reordered).

Research link: the end theorems are the Hilbertization and state-space characterizations of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983) and Connes (1974), and the ray-symmetry theorems of Uhlhorn (1963) and Gehér (2020). This rests on the README's summary and References.

## Not verifiable

- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015, Gudder–Boyce 1970: settled as uncertified in the manifest; no changed line cites them.
- The description's tree-wide counts from its sectioning script: they concern other folders and cannot be reproduced from the files given.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand, counts the 86 other READMEs of this pull request. Each is a folder the pull request owns and has its own review.

## Source issues

- none

## For the human reviewers

- none
