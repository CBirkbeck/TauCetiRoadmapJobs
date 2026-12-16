# Design report: HyperkahlerAndQuaternionKahlerGeometryDictionary

Deliverables:

- `packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/design/README.md`: 8 layers (0–7),
  25 sections, Downstream consumers, Scope and ownership, Exact supplier contracts, References.
- `packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/design/plan.json`: 25 targets, 9
  suppliers, 1 gap. `design.validate_plan` returns `[]`.
- `packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/sources.toml`: `cited_for`
  recomputed from the README. SZ24 gains 3.2 and 4.9, Hei12 loses 4.5 and HSVZ22 loses 4.6. No
  work was added or removed and no text was requested.

## Coverage

Every final target of the triage is a section of the same number.

| triage | README | notes |
|---|---|---|
| 0.1 quaternionic Hermitian structures | §0.1 | forms determine the structure; Sp(m) = unitary quaternionic matrices (Tau Ceti `TauCeti.isCompact_unitary_quaternion`) |
| 0.2 definite triples | §0.2 | metric g_ω, hyperkähler and oriented conditions |
| 1.1 hyperkähler structure | §1.1 | Hit92 Thm 2 (closed triples) and Ricci-flatness stated with routes; quotients |
| 1.2 hyperkähler triple | §1.2 | same datum as 1.1 in dimension 4 |
| 1.3 twistor sphere | §1.3 | twistor space not in scope |
| 2.1 hyperkähler moment map | §2.1 | — |
| 2.2 hyperkähler quotient | §2.2 | Hit92 Thm 3 stated with route (see decision 2) |
| 3.1 Gibbons–Hawking | §3.1 | — |
| 3.2 Taub–NUT | §3.2 | widened to multi-centre metrics (needed by the ALE/ALF checks and examples) |
| 4.1–4.9 instantons and ends | §4.1–§4.9 | ALE kept as triage added it |
| 5.1–5.2 special Kähler | §5.1–§5.2 | — |
| 6.1 quaternion-Kähler | §6.1 | m ≥ 2 only (decision 6) |
| 6.2 ℍH^m and quotients | §6.2 | symmetric space supplied by RealSemisimpleLieGroups §5.8 (gap) |
| 7.1 ADHM and Nakajima metric | §7.1 | freeness and the Hilbert-scheme identification cited, not stated |
| 7.2 Bogomolny equation | §7.2 | — |
| 7.3 monopole moduli | §7.3 | smoothness, completeness, hyperkähler property and centre = moment map cited |

## Design decisions and changes from the triage

1. **ℍH^m moves to a supplier.** Triage said ℍH^m "has no owner". RealSemisimpleLieGroups
   owns Riemannian symmetric spaces (Layer 5) and already builds complex hyperbolic space in §5.7
   with the same ball-model route. The quaternionic case is therefore the gap
   `quaternionic-hyperbolic-space`, filed as a new §5.8 of RealSemisimpleLieGroups Layer 5
   ("Riemannian symmetric spaces"). The full statement is in the README contracts and the plan's
   gap entry. §6.2 here builds only the quaternion-Kähler structure on it.
2. **The hyperkähler quotient route.** HamiltonianReduction §R3.0a reduces at a regular level of
   one moment map. Z = μ⁻¹(ζ) is a level of the combined map 𝔤* ⊗ ℝ³, so §R3.0a does not apply
   as stated. The route is:
   - Tau Ceti's regular level (`TauCeti.regularLevelChartedSpace`) for the combined map;
   - SmoothBundlesConnections B1.4 for the free proper quotient;
   - generic descent in HamiltonianReduction §R3.0 (`TauCeti.SmoothForm.descendedForm`);
   - the closed-triple criterion of §1.1.

   The kernel computation ker(i*ω_a) = 𝔤x is in the README.
3. **No Newlander–Nirenberg.** Hit92 Theorem 2 follows from:
   - the Tau Ceti involutivity criterion
     `TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`;
   - `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero`.

   ComplexKahlerGeometry §1.4 is therefore not a supplier. Also not suppliers:
   - CKG §5.1 and §8.2: the nilmanifolds are explicit quotients, and their degree comes from
     B6.2;
   - ComplexTori: replaced by CKG §7.6;
   - DAHAQuantumInvariants and ComplexComparisonPartII: the Hilbert-scheme identification is
     cited, not stated;
   - RiemannianGeometry §1.2 and YangMillsConnectionsAndCaloricGauge §3.1: unused;
   - DifferentialGeometry Layer 5: unused.
4. **Quaternion-Kähler only for m ≥ 2.** Triage kept "self-dual Einstein" as the dimension-4
   convention. No consumer needs it, and it depends on the orientation: a hyperkähler
   4-manifold has W⁺ = 0 for the orientation of I. With m = 1 the definition would hold for every
   oriented 4-manifold, because Λ⁺ is always parallel (this is a Check in 6.1). The
   4-dimensional convention is therefore dropped and listed under "Outside this roadmap".
5. **Monopole notation and normalisation.**
   - The notation is KS15's: N_k unframed (Definition 2.7), M_k^c centred, and
     M⁰_k = M_k^c/U(1).
   - Triage's "centred N_k (KS15 §2.7)" was a misattribution. KR24 §6 writes N_k for M_k/ℝ³, and
     the README notes the clash.
   - The inner product on 𝔰𝔲(2) is −½tr, which matches KS15 (2.38) "taking (−1/2) tr".
6. **The ALE group** is Γ ⊂ Sp(1) acting by right multiplication. That action commutes with
   I, J, K and is CC21's "Γ ⊂ SU(2)" under ℍ ≅ ℂ². Left multiplication does not preserve the
   triple; this is a Check in 4.3.
7. **The centre** is read from the gauge-invariant |Φ|, which is the norm of KS15 (2.53). So it is
   well defined on N_k without choosing an adapted gauge.
8. **Deep theorems are cited and not stated:**
   - smoothness, completeness and the hyperkähler property of M_k;
   - that the centre is the moment map;
   - ADHM freeness and the Hilbert-scheme identification;
   - all classification, existence, Torelli and decay results.

### Catches in the sources (recorded in the README)

- **SZ24, Definition 6.12(2).** It describes the ALG* involution as "rotation by π" on the circle
  factor. A lift of (x, y, θ₂) ↦ (−x, −y, θ₂ + π) that preserves Θ negates
  dx ∧ Θ + V dy ∧ dθ₂, so it preserves only one form of the triple. The involution that preserves
  the triple is CVZ24's ι = (r, θ₁ + π, −θ₂, −θ₃). This catch was already in the triage and is
  confirmed here.
- **KS15, after (2.42).** It states the circle action has period 2π/m and is non-trivial for
  0 < t < 2π/m. But e^((π/m)Φ) is −1 at infinity, the constant −1 acts trivially on
  configurations, and −e^((π/m)Φ) is framed, so t = π/m acts trivially. The effective period is
  π/m, and N_k = M_k/U(1) is unaffected. This catch is new in the design; KS15 lines 733–740 are
  the passage.
- **Fre99 (2.2)** writes ω_T(ξ₁, ξ₂) = g(ξ₁, Tξ₂), which is −ω_T in the Tau Ceti convention. The
  (1.5)/(1.16) conventions used in Layer 5 agree with ours: on ℂ with τ = i both give dx ∧ dy.
- **Hum26 (2.20)** has R with the opposite sign. With it, (2.24) and (2.27), which compute
  g(R(v, Jv)v, Jv), give sectional curvature −4 in our convention: the two sign changes cancel.
  Hum26 calls Z "the unit ball" where the unit sphere is meant; the README defines the unit sphere.
- **Fre99, Remark 1.19.** It is about d^∇π^(1,0), not d^∇I. An earlier draft of 5.1 claimed that
  d^∇I = 0 alone forces torsion-freeness. That is false (d^∇π^(1,0) = ½(T − i d^∇I)), and the
  README states the correct version.
- **Hit92 §2.4** is the twistor construction of Taub–NUT, not the Gibbons–Hawking ansatz. It is
  cited only in 3.2.

## Adversarial pass

The table has one row per statement. Unless marked otherwise, the values were computed by hand.
Numerical checks were run with numpy in the worker's Python (scripts in the scratch directory):

- `gh.py`: the Gibbons–Hawking triple and the standard triple;
- `bps.py` and `energy.py`: the charge-one monopole;
- `adhm.py`: the ADHM moment maps.

| § | instances tried | computed values | outcome |
|---|---|---|---|
| 0.1 | standard ℍ; right-multiplication triple; (I, I); x ↦ 2x | IJ(1) = k = K(1); (I + J)² = −2, (2I)² = −4; R_iR_j = −R_k with anti-self-dual forms e⁰¹ − e²³, e⁰² + e¹³, e⁰³ − e¹²; (ω_K♭)⁻¹ω_J♭(1) = i; dim Sp(1) = 3, dim GL(1, ℍ) = 4; x ↦ 2x multiplies ω_a by 4 | convention ω_A = g(A·, ·) matches `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` (docstring ω(u, w) = ⟪Ju, w⟫) and `Compatible.metric`; Sp(m) acts on rows from the right (Tau Ceti acts on columns from the left, noted) |
| 0.2 | standard; c·standard; diag(1, 1, −1); (ω_I, ω_J, ω_J + ω_K); (ω_I, ω_J, ω_I); right triple | Q = Id; Q ↦ c²Q, g_(cω) = cg_ω; J₁J₂ = −J₃; Q rows (1,0,0),(0,1,1),(0,1,2), det 1, \|ω_J + ω_K\|² = 4; singular Q; Q = −Id | first draft's "\|det A\|^(2/3)·…" fixed to metric \|det A\|^(1/3)g_ω (check A = c·Id gives c); definite ≠ hyperkähler witnessed; orientation discriminated |
| 1.1 | flat ℍ^m, ℍ^m/Λ; K3; f·standard with f = 4/(1 + \|x\|²)²; unit S²; ℍ/{±1} | d(fω_I) = df ∧ ω_I ≠ 0 (Lefschetz injective on 1-forms), Ric = 3g on S⁴; ρ(e₁, Ie₁) = 1, Σ⟨R(e₁, Ie₁)e_l, Ie_l⟩ = −2 ⇒ factor −½; tr(IA) = tr(J⁻¹IJ·J⁻¹AJ) = −tr(IA) | closedness is needed (conformal sphere); freeness needed; K3 normalisation σ = ω_J + iω_K matches K3Surfaces §2.1 |
| 1.2 | standard on ℝ⁴, ℝ⁴/ℤ⁴; f·standard; A ∈ O(3) with det −1 | pointwise hyperkähler but not closed; closed, same metric, J₁J₂ = −J₃ | same datum as 1.1 in dimension 4 (both directions stated) |
| 1.3 | u = ±eᵢ; u = (1/√2, 1/√2, 0); diag(1, 1, −1) | I_u² = −½(−1 + 0 − 1) = −1; (I, J, −K) has IJ = K ≠ −K | rotations of determinant −1 excluded; K3Surfaces §5.2 consistent |
| 2.1 | circle q ↦ qe^(it) on ℍ; adjoint action on 𝔤 ⊗ ℍ; left circle | μ = −½qiq̄, μ(1) = (−½, 0, 0), \|μ\| = ½\|q\|²; at q = 1, v = j: dμ(v) = k = (g(I_a·i, j))_a = (0, 0, 1); μ₁ sign checked by d⟨μ₁, ξ⟩ = ω_I(ξ_X, ·); left circle conjugates J to L_(je^(−2it)), ω_I moment map −½\|q\|² | sign convention d⟨μ, ξ⟩ = ι_(ξ_X)ω as in HamiltonianReduction; first draft's translation example (incoherent) replaced |
| 2.2 | circle on ℍ, ζ ≠ 0 and ζ = 0; diagonal circle on ℍ², ζ ≠ 0 and ζ = 0 | single free orbit ⇒ point; μ⁻¹(0) = {(q, qju)}, (q, qju)·e^(it) = (qe^(it), qe^(it)jue^(2it)), quotient ℍ/{±1}, slice (q, qj) horizontal (⟨(v, vj), (qi, −qk)⟩ = 0), metric 2\|dq\|²; Eguchi–Hanson T*ℂP¹ | freeness hypothesis needed (cone at 0); coadjoint-fixed ζ needed for orthogonality; dimension 4n − 4 dim G |
| 3.1 | V ≡ 1; V = 1/(2\|x\|) on ℍ ∖ 0; trivial bundle; V = 1 + x₁²; anti-self-dual sign | at q = 1: dy₁ = dx₀, dy₂ = dx₃, dy₃ = −dx₂, θ = dx₁, orientation dx₀₁₂₃, (ω₁, ω₂, ω₃) = (ω_I, ω_J, ω_K) (hand and `gh.py`); \|dy(v)\| = \|q\|\|v\| horizontally; ∫∗dV = −2π, Chern −1; ΔV = 2; ∗(E₁ ∧ E₄) = E₂ ∧ E₃; numerically ω_a ∧ ω_b = 2δ_ab vol and J₁J₂ = J₃ (also for SZ24's labelling) | x = −μ; CVZ24's (ω_I, ω_J, ω_K) = (ω₃, −ω₂, ω₁) has determinant +1; Hit92 §2.4 removed from 3.1 (it is the Taub–NUT twistor example) |
| 3.2 | N = 1, c = 0; Taub–NUT; N = 2, c = 0; V = c + 1/\|x − p\| | g = (1 + 2rh)(g₀ − P₀) + (1 + 2rh)⁻¹(P₀ + 2⟨qi, dq⟩α + \|q\|²α²), P₀-terms combine to −⟨qi, dq⟩²(2h + \|q\|²h²)/(1 + 2rh) (smooth); Taub–NUT volume (8π²λ/3)ρ³; ℍ/ℤ_N in GH form has V = N/(2r') after rescaling | coefficient ½ forced (else orbifold ℤ/2); first draft's "N = 2 is Eguchi–Hanson" weakened to the end statement |
| 4.1 | flat ℝ⁴/Γ'; Taub–NUT; T⁴, K3, ℝ⁴ ∖ 0; S⁴ curvature norm | \|Rm\|² ↦ c⁻⁴\|Rm\|², dvol ↦ c⁴dvol (scale-invariant only in dim 4); Taub–NUT ∫r⁻⁶r²dr < ∞; \|Rm\|² on S⁴ = 2n(n − 1) = 24 (Hilbert–Schmidt full sum; 6 for i < j, k < l) | non-flat kept as separate hypothesis (CVZ24 adds it, SZ24 does not) |
| 4.2 | identity on ℝ⁴; (1 + \|x\|⁻¹)g_Euclid; r' = r + c; ALG* weights | k = 0 term 2\|x\|⁻¹ (\|g_Euclid\| = 2), order 1 not 2; r^(−δ−k)s^(δ'+k) = r^(δ'−δ)(log r)^((δ'+k)/2) → 0 | reference-metric independence stated with route; weight classes coincide |
| 4.3 | Γ = 1, {±1}; ⟨L_i⟩ | L_iL_jL_i⁻¹ = L_(iji⁻¹) = −L_j; unit-ball volume π²/2 | right multiplication required; volume (π²/2)(ρ⁴ − R⁴)/\|Γ\| |
| 4.4 | A_(−1), A₀, D₂, k ≠ 2; ι*θ = θ | A_(2k−5) has Chern 4 − 2k, V = c + (k − 2)/\|x\|; R_j normalises μ_n (e^(iα)j = je^(−iα)), (qj)i(qj)‾ = −qiq̄, R_j*θ₀ = −θ₀, R_j² = −1 ∈ μ_n (n even), free; binary dihedral order 2n = 4\|k − 2\|; volume (8π²c/3)ρ³ | first draft's existence argument replaced by the explicit R_j construction; uniqueness via R_(α/2); k ≥ 0 left as a cited theorem (SZ24 Rem 6.10) |
| 4.5 | q = U + Vj; β = 1, ½; β = 2/5; wrong gluing | (i/2)(dU ∧ dŪ + dV ∧ dV̄) = e⁰¹ + e²³, dU ∧ dV = (e⁰² − e¹³) + i(e⁰³ + e¹²); volume πβ(ρ² − R²)Area; e^(4πiβ) ≠ 1 | crystallographic list β ∈ {1/6, 1/4, 1/3, 1/2, 2/3, 3/4, 5/6, 1} (CVZ24 Table 2.1) |
| 4.6 | ισ₂ι⁻¹; σ₂σ₁; Θ invariance; flat product; R bound | ισ₂ι⁻¹(θ) = (θ₁, θ₂ − 2π, θ₃ − 2πθ₁ + 2π²) = σ₃^νσ₂⁻¹; σ₂σ₁ = σ₃^(2ν)σ₁σ₂ (θ₃ differs by 4π²); dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV for dx ∧ dy ∧ dθ₂; Chern (1/2π)(ν/π)(2π)² = 2ν; ι*Θ = −Θ; V(R) = 1 | SZ24 Def 6.12(2) catch; first draft's "V constant (ν = 0)" check replaced by the flat-product negative |
| 4.7 | V ≡ 1 GH over T² × (R, ∞); V = bz | ALH end with T³ = T² × S¹; ALH* instead for b > 0 | the orientation-flip check of the draft replaced by the GH comparison |
| 4.8 | b = 0; HSVZ22 (2.19) | ∫∗dV = 2πb; distance (2/3)√b z^(3/2); volume 2π²bρ²; exponent 4/3; A = 2π gives V = bz | b > 0 needed for V > 0 |
| 4.9 | Taub–NUT, multi-centre c = 0, ℂ × T², ℝ × T³ | exponents 4, 3, 2, 2, 1, 4/3; ALG* volume ρ² log ρ ~ (distance)²; ALG vs ALG* separated by π₁ of level sets (virtually ℤ³ vs Heisenberg) | ℝ × T³ (two ends) is not ALH |
| 5.1 | flat ℂⁿ; C_β; F = z³/6; parallel (x, y + x²); parallel (x, x + y) | Gauss curvature 1/(2(Im z)³), distance to the real axis ∫(Im z)^(1/2) finite; Δ(y + x²) = 2 ⇒ not special; (x, x + y) special with w = (−1 + i)z, τ = −1 + i | first draft's non-example (x, x + y) was in fact special and is replaced; torsion statement corrected (Fre99 Rem 1.19) |
| 5.2 | flat ℂⁿ; S-transform; real/imaginary shifts; C_β monodromy; opposite sign | τ = −1/τ̃, Im > 0; (i/2)dz ∧ dz̄ = dx ∧ dy; continuation (cos 2πβ z + sin 2πβ w, −sin 2πβ z + cos 2πβ w), inverse of SZ24's R_β; Re w = +y gives τ = −i and −ω | Prop 1.38(a)–(c) restated exactly (adapted Darboux unique up to (x, y + Ax + b)) |
| 6.1 | ℍP^m; dimension 4; rotating frame on flat ℍ² | right multiplications transform by u⁻¹(·)u; diag(1, −1, …) has dφ = −id; [½(L_i + R_i), L_j] = L_k on one factor ∉ Q | first draft's ℂP⁴ holonomy claim (wrong: U(4)) replaced by the rotating-frame negative; m ≥ 2 justified |
| 6.2 | m = 1; Möbius differential; x ↦ xa; Ricci | g_𝔹 = \|dx\|²/(1 − \|x\|²)² for m = 1, curvature −4; d[(Ax + b)(cx + d)⁻¹] = R_s ∘ L_(A − yc); (uq)a = (ua)(a⁻¹qa); Ric = −(12 + 4m − 4) = −4(m + 2); Killing form 4(m + 2)Re tr ⇒ 8(m + 2)g_𝔹, m = 1: −4/24 = −1/6 = 𝔰𝔬(4, 1) value | componentwise conjugation is not an isometry for m ≥ 2 (x = (1, i)/2, dx = (j, k)); that check dropped; −1 ∈ Sp(m, 1) acts trivially, excluded by torsion-freeness |
| 7.1 | n = r = 1; centred n = 2; t = 0; random data n = r = 2 (`adhm.py`) | J² = −1, IJ = −JI with J(B₁, B₂, i, j) = (B₂*, −B₁*, j*, −i*); μ_ℂ = μ_J + iμ_K with pairing −tr: both sides −1.181234 − 5.636172i; level {j = 0, \|i\|² = t}; dimension 4nr, centred 4n − 4 | first draft's sign-flipped J replaced by Car11's; t = 0 quotient (ℂ²)ⁿ/S_n restricted to r = 1 |
| 7.2 | charge-one solution (`bps.py`, `energy.py`); −Φ; −tr normalisation; mass 0 | residual of ∗F − ∇Φ ≈ 1e-11; \|Φ\| → 1 − 1/(2r); degree +1 in basis iσ_a; action 12.409 (r < 40) + 2π/40 ≈ 12.566 = 4π = KS15 (2.38); −tr gives √2 and 8π; d_A^*F = ∗d_A∇Φ = ∗[F, Φ] = [∇Φ, Φ], ∇^*∇Φ = −∗d_AF = 0; ∗φ_λ*F = λφ_λ*∗F | sign of the second-order equation derived, not assumed; scaling stated by dilation (KS15 rescales the metric) |
| 7.3 | translates of the charge-one solution; t = π; k = 1 | \|Φ(z − c)\| expansion gives v + c; e^(πΦ) = −1 at ∞ ⇒ trivial action; dimensions 4, 3, 1, 0 | KS15 period catch; draft's "rotations rotate complex structures" check (unsupported) replaced; universal-cover statement corrected to KS15 (2.55)'s cover |

Interface checks:

- **K3Surfaces.** §2.1 and §5.2 normalise σ = ω_J + iω_K and the twistor sphere the same way.
- **HamiltonianReduction.** The sign d⟨μ, ξ⟩ = ι_(ξ_M)ω is the same.
- **LengthSpacesAndPointedLimitsDictionary §3.5.**
  - Its first Check is the cone C_β with angle 2πβ, the base of the ALG ends.
  - Its consumer note names gravitational-instanton roadmaps for Layers 1–2.
  - This roadmap uses only §3.1 and §3.5 and supplies nothing back.
- **RealSemisimpleLieGroups.**
  - The §5.8 text follows the §5.7 route: ball model, invariance, Killing normalisation and
    curvature.
  - §5.8 is the next free id: Layer 5 ends at §5.7, and the README never mentions 5.8.

## Notions moved down, Part IIs, gaps

- **Notions moved down:** none, apart from the gap.
- **Gap** `quaternionic-hyperbolic-space`. Supplier RealSemisimpleLieGroups, section "Layer 5:
  Riemannian symmetric spaces", new §5.8, needed by 6.2. The package stage records it in
  `additions.json`, a file this job does not name.
  - `additions.package_problems` currently reports exactly this: "additions.json missing" and
    "gap quaternionic-hyperbolic-space: no supplier addition".
  - Both are expected at design time.
- **Proposed Part IIs:**
  - the hyperkähler metric on the cotangent bundle of a special Kähler manifold (Fre99 §2);
  - twistor spaces and Hitchin's twistor correspondence (Hit92 Theorem 1);
  - quaternion-Kähler quotients, Swann bundles and the Einstein property of quaternion-Kähler
    metrics;
  - smoothness, completeness and the hyperkähler property of the monopole moduli spaces, and
    that the centre is the moment map (KS15 §2.7, AH88);
  - freeness of the ADHM action and the identification with framed sheaves and Hilbert schemes
    (NY03 §3.1, Nak99).

## Sources

- **Unreadable:** none new. The five uncertified keys are the settled ones (HKLR87, Sal82,
  Bes87, Nak99, AH88). None was requested again, and each is cited only beside an open witness
  or for a theorem the roadmap does not state.
- **No request** for missing texts was made in this run.
- **Hit92** (Numdam) is cited by section and theorem only. Every formula stated from it was
  recomputed by hand: the closed-triple route, the quotient and the adjoint moment maps.
- **Locators verified in the text this run:**
  - KS15: Definition 2.6, the discussion after it, Definitions 2.7 and 2.9, (2.38)–(2.42),
    §2.7, (2.53)–(2.55);
  - Fre99: (1.5)–(1.16), Remarks 1.17–1.21 and 1.35, Definition 1.37, Proposition 1.38 and
    (1.39)–(1.40);
  - Hum26: (2.20)–(2.28) and §2.3.2;
  - SZ24: Theorems 1.1, 1.2 and 6.19, Corollary 1.3, Remark 6.10 and §3.1.1;
  - CVZ24: Theorems 1.5, 1.7, 1.10, 1.12 and 1.13;
  - KR24: Theorems 4.5 and 6.5;
  - Hit92 §2.4.

  The other locators were read in the earlier part of this run.

## Ownership and open pull requests

- **Ownership.** `roadmaps overlaps` on the README found no other open pull request changing this
  roadmap and no ids dropped or defined only in revisions. The closest vocabulary is
  HamiltonianReduction (0.16) and SeibergWittenTheory, YangMillsConnectionsAndCaloricGauge and
  PositiveMass (0.13), with no result or heading overlap. Earlier ownership greps found no
  owner, on main or in open pull requests, of hyperkähler or quaternion-Kähler structures,
  Gibbons–Hawking, special Kähler, ADHM or monopole moduli.
- **`roadmaps resolve`.** The only citation found nowhere is "RealSemisimpleLieGroups §5.8", the
  planned addition. No Lean names were flagged.
- **Library names.** The resolver does not check library names, so every backticked Mathlib and
  Tau Ceti name was grepped by hand in the pinned checkouts, namespace included. These
  corrections were made:
  - the pointwise Hodge star is `Orientation.hodgeStar`;
  - `CovariantDerivative.IsLeviCivitaConnection` and `CovariantDerivative.leviCivitaConnection`
    are Mathlib;
  - `TauCeti.instIsManifoldAddQuotient` and `TauCeti.SmoothForm.addDescend` are `to_additive`
    names;
  - `IsZLattice`, not `ZLattice`.
- **Open pull requests on suppliers.** Every one keeps the cited section ids:
  - LengthSpacesAndPointedLimitsDictionary is open pull request #6314 (in the merge order); this
    roadmap cites §3.1 and §3.5;
  - #4352 (HamiltonianReduction, SmoothBundlesConnections);
  - #3027 (ComplexKahlerGeometry);
  - #5317 (YangMillsConnectionsAndCaloricGauge);
  - #334 (DifferentialGeometry);
  - #2696 (SymplecticGeometry);
  - the aggregate #5417.
- **Suspicious text:** none found in issues, pull requests or fetched sources.

## Gate

Dependency check (the brief's command):

```
candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 146 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

The full gate was also run on a scratch copy, with a placeholder `Suggested.lean` and
`metadata.toml`. Every content check is 0. The only failures are `depcheck=1` ("NOT IN ORDER",
expected before intake) and `git=1` (the scratch copy is not a repository).
