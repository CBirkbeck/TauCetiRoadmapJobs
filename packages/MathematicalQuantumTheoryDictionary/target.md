Verdict: design
Name: MathematicalQuantumTheoryDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap, filed as board issue #41469. It states definitions, each at the generality the
research papers that use them need, and with each a few Checks: a computed value, a degenerate case,
agreement with an existing roadmap's narrower notion, or a non-example. It states no theorem of a
paper. Out of scope: existence or uniqueness of Pekar minimisers, ultraviolet stability of the
Fröhlich Hamiltonian, the strong-coupling and effective-mass theorems, Spohn's equivalence, the
Kawahigashi–Longo–Müger and Carpi–Kawahigashi–Longo–Weiner theorems, the Lieb–Solovej inequality and
its cases of equality, and supersymmetric localisation. Where a notion only makes sense through a
theorem (a form limit, an index that does not depend on a choice, a braided tensor structure), the
section defines the object or the predicate. It records the theorem with a locator and does not
presuppose it.

The dictionary has four independent strands:

- the Pekar and Fröhlich models of the polaron;
- conformal nets on the circle and the nets of strongly local vertex operator algebras;
- SU(N) coherent states, Husimi functions and generalised Wehrl entropies;
- Grassmann algebras, functions of even elements and the Berezin integral.

**Why a design.**

- **No overlap on the board.** No open target or design covers any strand. The other open
  dictionary targets and designs (#41465–#41468, #42607, #42611, #42613) are about other subjects.
- **Nothing owns these notions.** No roadmap on main, no open roadmap pull request and neither
  pinned library defines them. The report gives the searches.
- **The nearest roadmaps own narrower or neighbouring objects:**
  - RelativisticQuantumFieldTheory §4.2 owns Haag–Kastler nets on four-dimensional Minkowski space,
    and §4.6 owns their symmetric DHR theory; neither treats nets on S¹ or braiding.
  - VertexOperatorAlgebrasAndTensorCategories owns algebraic conformal VOAs. It has no invariant
    scalar product and no energy bounds.
  - SegalBargmannSpaceAndCoherentStates (open PR #3282) owns the Glauber coherent states only.
  - SymplecticFieldTheory §0.3 owns the free supercommutative algebra over ℚ.
  - The only roadmap that planned a Berezin integral, SuperconnectionsAndMathaiQuillenForms (PR
    #2297), was closed without merging.
- **Not a Part II.** The dictionary continues no single roadmap.
- **Name.** The filed name is used by no roadmap, pull request, package or line of the merge order.

**Owned here.** There are 30 sections in seven layers, each named by its mathematics. *New* marks a
section that the filing needs but that no roadmap states. The filed rule "No gaps" requires these
sections.

- Layer 1, Pekar's functional:
  - §1.1 the Pekar energy at coupling α (filed "Pekar functional", made general in α);
  - §1.2 Pekar minimisers;
  - §1.3 the Landau–Pekar mass constant.
- Layer 2, the Fröhlich Hamiltonian and effective mass:
  - §2.1 field momentum and total momentum (*new*);
  - §2.2 the Fröhlich Hamiltonian;
  - §2.3 Lee–Low–Pines fibres and fibre energies (split out of the filed "Fröhlich Hamiltonian");
  - §2.4 the effective mass of a translation-invariant system and of the Fröhlich polaron (*new* in
    general; the energy–momentum half of the filed "Effective mass of the Fröhlich polaron").
- Layer 3, polaron path measures:
  - §3.1 the retarded Coulomb interaction;
  - §3.2 the Fröhlich polaron path measure;
  - §3.3 the effective diffusion coefficient;
  - §3.4 the diffusive effective mass (the path-integral half of the filed effective-mass entry).
- Layer 4, conformal nets on the circle:
  - §4.1 intervals, the Möbius group in Diff₊(S¹) and positive energy (*new*);
  - §4.2 Möbius covariant nets and conformal nets;
  - §4.3 tensor products of nets (*new*, needed by a filed Check of §4.10);
  - §4.4 representations;
  - §4.5 the index and minimal index of an inclusion of von Neumann algebras of any type (*new*,
    the general form of Subfactors §2.5);
  - §4.6 localised endomorphisms, statistical dimension and the representation category;
  - §4.7 split property;
  - §4.8 strong additivity;
  - §4.9 the μ-index;
  - §4.10 complete rationality.
- Layer 5, conformal nets of vertex operator algebras:
  - §5.1 unitary vertex operator algebras (*new*);
  - §5.2 energy bounds and smeared vertex operators (*new*);
  - §5.3 strongly local vertex operator algebras and their nets.
- Layer 6, coherent states and Wehrl entropies:
  - §6.1 coherent states of a compact group, and the symmetric SU(N) coherent states;
  - §6.2 Husimi functions;
  - §6.3 generalised Wehrl entropies.
- Layer 7, Grassmann algebras:
  - §7.1 Grassmann algebras over ℝ and ℂ: parity, body and soul (*new*);
  - §7.2 functions of even elements;
  - §7.3 Grassmann derivatives and the Berezin integral.

The filed entries map one to one onto §§1.1–1.3, 2.2 with 2.3, 2.4 with 3.4, 3.1–3.3, 4.2, 4.4,
4.6–4.10, 5.3, 6.1–6.3 and 7.2–7.3. The filed entries "Pekar functional" and "Pekar minimizer" both
define the minimiser predicate. It is defined once, in §1.2.

**Cited, not restated.** Each of the following is owned elsewhere and cited by section:

- Haag–Kastler nets on Minkowski space: RelativisticQuantumFieldTheory §4.2.
- The four-dimensional DHR category: RelativisticQuantumFieldTheory §4.6.
- Connes fusion: Subfactors §1.2.
- Statistical dimension and minimal index for II₁ factors: Subfactors §§2.4–2.5.
- C*-categories, C*-tensor categories and conjugates: CategoricalOperatorAlgebras CA1a–CA2a.
- Fock space, dΓ, creation and annihilation operators and the CCR: QuantumFoundations §§6.3–6.4.
- Projective representations: QuantumFoundations §7.2 and NoncompactQuantumSymmetry P.2–P.4.
- The topological group Diff(M), including Diff⁺(S¹): GeometricTopology §3.1.
- Wiener measure: StochasticCalculus §1.2.
- Glauber coherent states and the Husimi density: SegalBargmannSpaceAndCoherentStates Layer 3.
- Pfaffians: QuadraticMajoranaHamiltonians Layer 1.
- Conformal VOA data: VertexOperatorAlgebrasAndTensorCategories Layer 0.

**The filed text is corrected in these places** (D1–D9; the design must carry each one):

- **D1. Coupling in the Pekar functional.** The filed Pekar functional has no coupling constant,
  but the filed Check 3 of "Pekar minimizer" scales minimisers in α. §1.1 therefore defines the
  energy at every coupling α > 0. The filed form is α = 1, the strong-coupling form of Brooks–
  Seiringer and of Brooks.
- **D2. Double-time versus ordered-time convention.**
  - The filed "Fröhlich polaron path measure" tilts by exp(α I_T), where I_T integrates over both
    time orders. This is Sellke (1.2).
  - The filed "Effective mass of the Fröhlich polaron" tilts by exp(α∫∫_{s<t}…), which is
    exp((α/2) I_T).
  - At the same α these are different measures. §3.2 fixes Sellke's convention and records the
    ordered-time measure as P̂_{α/2,T}.
- **D3. Kinetic-energy normalisation.**
  - The filed Fröhlich Hamiltonian uses −Δ (Seiringer (1.8); Brooks–Seiringer), so the free fibre
    energy is |P|² and the free effective mass is 1/2.
  - The filed effective-mass Check 2 (E₀(P) = P²/2, so m_eff = 1) is Sellke's −Δ/2 convention,
    which is also the convention of the path measure.
  - §2.4 states both as Checks. §3.4 records that Spohn's equivalence holds only between a
    Hamiltonian and a path measure with matching normalisations.
- **D4. Constants of the Pekar field form.** Brooks–Seiringer Part II, §1 writes the field
  potential with (−Δ)^(−1/2). That operator's kernel is (2π²)⁻¹|x|⁻², while the coupling function is
  v = π^(−3/2)|x|⁻²; the two differ by the factor 2√π. The design takes the joint energy of Brooks–
  Seiringer Part I (1.2) and Brooks (1.5) as normative. Those agree with the filed text and with
  v∗v = |x|⁻¹.
- **D5. The vacuum of a conformal net.** The vacuum is required to be invariant under PSU(1,1), as
  in Gui §2.1(e) and CKLW §3.3. Invariance under a projective representation of Diff₊(S¹) is not a
  well-posed condition on a vector.
- **D6. Theorems recorded, not part of a definition.** The filed definitions include several
  theorems:
  - "Equivalently, A(I) ∨ A(J′) ≅ A(I) ⊗̄ A(J′)" in the split property (KLM §2, for nets of
    factors);
  - the braided C*-tensor structure on Rep(A) and the rigidity of Rep^f(A) (DHR/FRS, Connes fusion);
  - the independence of the μ-index from E (KLM Proposition 5; CKLW §3.3);
  - that the net of a VOA is a conformal net (CKLW Theorem 6.8);
  - the finiteness of Z_{α,T} (Bley–Thomas Theorem 2.2).

  The filed text calls the last one "a target"; a dictionary has no such targets. Each is recorded
  with its locator and not assumed.
- **D7. Minimal index beyond II₁ factors.** The μ-index and the statistical dimension of a
  localised endomorphism are minimal indices of inclusions of type III factors. Subfactors §2.5
  defines the minimal index under its convention that inclusions are of II₁ factors. Its
  inverse-weight construction is stated for general von Neumann algebras. §4.5 states the general
  index and says that Subfactors §2.5 is the II₁ case.
- **D8. Retarded Coulomb Check 1 made precise.** "I_T is finite only for rough paths" becomes: I_T
  is infinite for every Lipschitz path.
- **D9. The "planned momentum and dispersion units" do not exist.** QuantumFoundations has only the
  two-body coordinate dictionary of Layer 9, and no open pull request adds total momentum or
  effective mass. These are §§2.1 and 2.4 here.

## Final targets

Every section is a definition with its Checks and a *Needs* line. Lean is optional; per the filed
rules, `Suggested.lean` declares what the pinned libraries can express:

- §1.1 and §3.1–§3.3, on Mathlib's `lintegral` and `Measure.tilted`;
- §6.1–§6.3, on `PiTensorProduct`/`SymmetricPower`, `Matrix.specialUnitaryGroup` and `Measure.haar`;
- §7.1–§7.3, on `ExteriorAlgebra` and `CliffordAlgebra.contractLeft`.

Every other section is a README target: neither library has bosonic Fock space over L²(ℝ³),
type III factors or the index.

"Check (new)" marks a check that the filing does not have, computed in this triage.

### Layer 1: Pekar's functional

**§1.1 The Pekar energy at coupling α.**

- **The coupling function.** Let v(x) = π^(−3/2)|x|⁻² on ℝ³.
- **The joint energy.** For α > 0, ψ ∈ H¹(ℝ³) with ‖ψ‖₂ = 1 and φ ∈ L²(ℝ³) (complex-valued, no
  normalisation), put

  E_α(ψ, φ) = ‖∇ψ‖² + ‖φ‖² − 2√α Re⟨φ, v∗|ψ|²⟩.

  At α = 1 this is Brooks–Seiringer Part I, §1 (1.2) and Seiringer §1.2 (1.14)–(1.17), the classical
  replacement in the strong-coupling form. For general α it is the classical replacement in the
  standard form H_α of §2.2, whose coupling function carries the factor √α (Seiringer (1.9)).
  Check 5 relates the two.
- **The reductions and the infimum:**
  - the field reduction F_α(φ) = inf_ψ E_α(ψ, φ);
  - the particle reduction 𝓟_α(ψ) = inf_φ E_α(ψ, φ);
  - e_Pek(α) = inf F_α = inf 𝓟_α.
- **Filed form.** The filed form is α = 1, the strong-coupling units of Brooks (1.5) and Brooks–
  Seiringer.
- **Checks:**
  1. Completing the square gives E_α(ψ, φ) = 𝓟_α(ψ) + ‖φ − √α v∗|ψ|²‖². The unique minimising field
     at fixed ψ is √α v∗|ψ|², and 𝓟_α(ψ) = ‖∇ψ‖² − α‖v∗|ψ|²‖².
  2. v∗v = |x|⁻¹ (RieszPotentialTheory §1.2, composition with n = 3, α = β = 1:
     ∫|x−y|⁻²|y|⁻²dy = π³/|x|). So ‖v∗ρ‖² = D(ρ, ρ) = ∫∫ρ(x)ρ(y)|x−y|⁻¹dxdy.
  3. Joint translation of ψ and φ, a constant phase on ψ and joint rotations leave E_α invariant.
  4. F_α(0) = 0 and is not attained: the dilations λ^(3/2)ψ(λ·) of a normalised ψ ∈ C_c^∞ have
     kinetic energy λ²‖∇ψ‖² → 0.
  5. (new) Scaling: 𝓟_α(α^(3/2)ψ(α·)) = α²𝓟₁(ψ), so e_Pek(α) = α² e_Pek(1).
  6. (new) e_Pek(α) < 0 for α > 0: 𝓟_α(λ^(3/2)ψ(λ·)) = λ²‖∇ψ‖² − αλD(|ψ|², |ψ|²) is negative
     for small λ.
  7. (new) F_α(φ) = ‖φ‖² + inf σ(−Δ − 2√α v∗Re φ), the bottom of the spectrum
     (SchrodingerOperatorsAndSpectralTypes §2.1; Brooks (1.5)).
- *Needs:* PDE Layer 1 (§§1.1–1.4: H¹ and the Sobolev embedding, which with the
  Hardy–Littlewood–Sobolev bound makes v∗|ψ|² square integrable); RieszPotentialTheory §1.2;
  QuantumFoundations §8.2 (kinetic energy); SchrodingerOperatorsAndSpectralTypes §2.1 and Layer 4;
  Mathlib convolution and `sInf`.

**§1.2 Pekar minimisers.**

- **The predicates.** At coupling α:
  - a particle minimiser is a normalised ψ ∈ H¹ with 𝓟_α(ψ) = e_Pek(α);
  - a field minimiser is a φ with F_α(φ) = e_Pek(α);
  - a minimising pair is a pair (ψ, φ) at which E_α attains e_Pek(α).
- **A centred representative.** This is the optional datum "a minimiser that is nonnegative, radial
  and centred at the origin". φ_Pek denotes the field of such a representative at α = 1, taken as
  data: neither its existence nor its uniqueness is part of the definition.
- **Lieb's theorem, recorded.** Minimisers exist and are unique up to translation and a constant
  phase. This is restated with its citation in Brooks–Seiringer Part I, §1 and in Brooks §1, after
  (1.9).
- **Checks:**
  1. ψ(· − a) and e^{iθ}ψ are minimisers with ψ.
  2. |ψ| is a minimiser with ψ, by the diamagnetic inequality (CriticalDispersiveScattering §1.2);
     the interaction depends only on |ψ|².
  3. ψ minimises at coupling 1 exactly when α^(3/2)ψ(α·) minimises at coupling α.
  4. (new) (ψ, φ) is a minimising pair exactly when ψ is a particle minimiser and
     φ = √α v∗|ψ|². That field is real and nonnegative.
- *Needs:* §1.1; CriticalDispersiveScattering §1.2.

**§1.3 The Landau–Pekar mass constant.**

- **Definition.** For φ ∈ H¹(ℝ³), m_LP(φ) = (2/3)‖∇φ‖². The Landau–Pekar constant is
  m_LP = m_LP(φ_Pek) for a field minimiser at α = 1 (Brooks–Seiringer Part II, §1; Brooks, after
  (1.9)).
- **Recorded.** By §1.2, Lieb's theorem and Check 1, the value does not depend on the minimiser
  chosen.
- **Checks:**
  1. Translations of φ leave m_LP(φ) unchanged.
  2. Rotations of φ leave m_LP(φ) unchanged.
  3. For radial φ(x) = f(|x|) in H¹, m_LP(φ) = (8π/3)∫₀^∞ r²|f′(r)|²dr.
  4. (new) For normalised ψ ∈ H¹ the field v∗|ψ|² lies in H¹, with ‖∇(v∗|ψ|²)‖² = 4π‖ψ‖₄⁴, because
     −Δ(v∗v∗ρ) = −Δ(|·|⁻¹∗ρ) = 4πρ. So m_LP(√α v∗|ψ|²) = (8πα/3)‖ψ‖₄⁴.
- *Needs:* §§1.1–1.2; PDE Layer 1; Mathlib polar coordinates (`integral_comp_polarCoord_symm` and
  the spherical measure).

### Layer 2: the Fröhlich Hamiltonian and effective mass

**§2.1 Field momentum and total momentum (new).**

- **Definitions.** Let F be the symmetric Fock space over L²(ℝ³) (QuantumFoundations §6.3) and
  P_j = −i∂_j the momentum components (QuantumFoundations §8.1, NoncompactQuantumSymmetry P.5).
  - The field momentum is P_f = (dΓ(P₁), dΓ(P₂), dΓ(P₃)), three strongly commuting self-adjoint
    operators (QuantumFoundations §6.3; OperatorTheory/UnboundedOperators UO-B03–B04).
  - The total momentum on L²(ℝ³) ⊗ F is P_tot,j, the closure of P_j ⊗ 1 + 1 ⊗ dΓ(P_j)
    (Brooks–Seiringer Part II, §1, in rescaled form).
- **Checks:**
  1. P_fΩ = 0, and P_f is P on the one-particle sector.
  2. P_f commutes with N = dΓ(1).
  3. exp(ia·P_f) = Γ(exp(ia·P)) (QuantumFoundations §6.3). Each exp(ia·P_tot,j) translates electron
     and field together.
  4. With the rescaled CCR [a, a†] = α⁻², the expression α²∫k a†_k a_k dk is the same P_f.
- *Needs:* QuantumFoundations §§6.1, 6.3, 8.1; NoncompactQuantumSymmetry P.5;
  OperatorTheory/UnboundedOperators UO-B03, UO-B04.

**§2.2 The Fröhlich Hamiltonian.**

- **The cutoff operators.** Take a coupling function g ∈ L²(ℝ³) and put g_x = g(· − x). The
  cutoff operator H^g_α = −Δ ⊗ 1 + 1 ⊗ N − √α(a(g_x) + a†(g_x)) acts on L²(ℝ³; F) ≅ L²(ℝ³) ⊗ F,
  with the interaction a decomposable operator in x. It is self-adjoint on D(−Δ ⊗ 1) ∩ D(1 ⊗ N) by
  Kato–Rellich, because ‖a^#(g_x)Ψ‖ ≤ ‖g‖‖(N+1)^(1/2)Ψ‖.
- **The Fröhlich Hamiltonian.** H_α is the predicate "H is self-adjoint and H^{v^Λ}_α → H in the
  norm-resolvent sense as Λ → ∞". Here v^Λ is the Fourier cutoff of v at |k| ≤ Λ, so v_x is
  √α π^(−3/2)|x − ·|⁻² as in Seiringer (1.8)–(1.9). A limit is unique.
- **Recorded.** H_α exists, is bounded below and is the operator of a closed form on
  Q(−Δ ⊗ 1 + 1 ⊗ N). This is the Lieb–Yamazaki bound, Seiringer §1.3, and the Gross transformation,
  Seiringer §1.4.
- **The strong-coupling form (filed).** h_α = −Δ + α⁻²dΓ(1) − a_α(v_x) − a_α†(v_x), with
  a_α = α⁻¹a and v_x = π^(−3/2)|x − ·|⁻². It is built by the same cutoff limit (Brooks–Seiringer
  Part I (1.1); Brooks (1.2)).
- **Checks:**
  1. For an L² cutoff, a(g_x) and a†(g_x) are mutually adjoint on the finite-particle core.
  2. On ψ ⊗ Ω the cutoff interaction has expectation 0 and N vanishes, so the expectation is
     ‖∇ψ‖².
  3. At zero coupling the operator is −Δ ⊗ 1 + 1 ⊗ N.
  4. [a_α(f), a_α†(g)] = α⁻²⟨f, g⟩.
  5. (new) Scaling: α⁻²H_α is unitarily equivalent to h_α, under the dilation x ↦ x/α and the
     matching rescaling of the field (Seiringer (1.11)–(1.13)). This is first checked at finite
     cutoff with Λ ↦ Λ/α.
  6. (new) Classical replacement: for the coherent vector Ω_φ with a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ
     (QuantumFoundations §6.4, Weyl operators), the expectation of the cutoff h_α in ψ ⊗ Ω_φ is the
     cutoff joint energy E₁(ψ, φ) of §1.1 (Brooks–Seiringer Part I, §1).
- *Needs:* §2.1; QuantumFoundations §§6.3–6.4; SchrodingerOperatorsAndSpectralTypes §2.3
  (Kato–Rellich) and §4.2; OperatorTheory/UnboundedOperators §4.7 (UO-D06, closed forms); Mathlib
  Hilbert spaces and Bochner L².

**§2.3 Lee–Low–Pines fibres and fibre energies.**

- **The fibre operators.** For P ∈ ℝ³, the fibre operator on F is
  H_α(P) = (P − P_f)² + N − √α(a(v) + a†(v)). It is defined at cutoff by Kato–Rellich on
  D(P_f²) ∩ D(N), and in the limit by the same predicate as in §2.2. In strong-coupling form:
  (P − P_f)² + α⁻²dΓ(1) − a_α(v) − a_α†(v).
- **The Lee–Low–Pines unitary.** The Fourier transform in x after exp(ix·P_f) conjugates H^Λ_α to
  the direct integral of the H^Λ_α(P).
- **The fibre energy.** E_α(P) = inf σ(H_α(P)). It equals the bottom of the joint spectrum of
  (P_tot, H_α) above P (Brooks–Seiringer Part II, §1; Dybalski–Spohn (1.5)).
- **Recorded.** E_α(P) ≥ E_α(0) (Gross, cited by Sellke §1 and Dybalski–Spohn (1.6)).
- **Checks:**
  1. With the interaction removed, H₀(P) = (P − P_f)² + N, and E₀(P) = min(|P|², 1). An n-phonon
     state has energy at least n; one phonon of momentum P gives 1. In strong-coupling units this is
     min(|P|², α⁻²), the continuum threshold of Brooks–Seiringer Part II (1.1).
  2. Γ(R)H_α(P)Γ(R)* = H_α(RP) for rotations R, since v is radial. Hence E_α(RP) = E_α(P).
  3. ⟨Ω, H_α(P)Ω⟩ = |P|².
- *Needs:* §§2.1–2.2; OperatorTheory/UnboundedOperators UO-B04 (joint spectral measure); Mathlib
  Fourier transform on L².

**§2.4 Effective mass (new in general).**

- **Definition.** For a function E: ℝ^d → ℝ, such as the fibre energy of a translation-invariant
  Hamiltonian, the effective mass is M_eff = lim_{P→0} |P|²/(2(E(P) − E(0))) ∈ (0, ∞], when the
  limit exists (Brooks–Seiringer Part II, §1; Brooks (1.6)).
- **Recorded.** For rotation-invariant E = E_r(|P|), twice differentiable at 0 with E_r″(0) > 0,
  M_eff = 1/E_r″(0) (Dybalski–Spohn (1.7)).
- **The Fröhlich effective mass.** m_eff(α) is M_eff of E_α (§2.3).
- **Checks:**
  1. E(P) = c + |P|²/(2m) gives m.
  2. The free particle with −Δ has M_eff = 1/2; with −Δ/2 (Sellke's convention, Sellke (1.1)) it has
     M_eff = 1.
  3. At zero coupling, m_eff = 1/2, by §2.3 Check 1.
  4. (new) The standard and strong-coupling forms have the same effective mass, since
     E^std_α(P) = α²E^sc_α(P/α) by §2.2 Check 5.
  5. (new) Non-example: E(P) = |P|²(2 + sin(1/|P|)) has no limit, so M_eff is undefined.
- *Needs:* §2.3; Mathlib limits along `𝓝[≠] 0`.

### Layer 3: polaron path measures

**§3.1 The retarded Coulomb interaction.**

- **Definition.** For continuous B: [0, T] → ℝ³,
  I_T(B) = ∫₀ᵀ∫₀ᵀ e^{−|t−s|}|B_t − B_s|⁻¹ ds dt ∈ [0, ∞]. It is a `lintegral` over both time orders
  with no factor 1/2 (Sellke (1.2)).
- **Checks:**
  1. For every Lipschitz path, and in particular for B_t = vt and for constant paths, I_T(B) = ∞
     (D8).
  2. Under Wiener measure, E|B_t − B_s|⁻¹ = √(2/(π|t−s|)), so
     E I_T = 2∫₀ᵀ∫₀ᵗ e^{−r}√(2/(πr)) dr dt ≤ 2√2 T.
  3. I_T depends only on increments and is invariant under O(3).
  4. (new) I_T is lower semicontinuous on C([0, T]; ℝ³), by Fatou, and hence measurable.
- *Needs:* StochasticCalculus §1.2 (Wiener measure on C₀([0, T]; V)) and §1.4; Mathlib `lintegral`,
  `ContinuousMap`.

**§3.2 The Fröhlich polaron path measure.**

- **Definitions.**
  - Let W_T be three-dimensional Wiener measure on C₀([0, T]; ℝ³).
  - For α ≥ 0 put Z_{α,T} = ∫exp(αI_T)dW_T ∈ [1, ∞].
  - When Z_{α,T} < ∞, P̂_{α,T} is the probability measure with density Z⁻¹exp(αI_T) (Sellke (1.2)).
- **Recorded.** Z_{α,T} < ∞ for all α ≥ 0 and T > 0 (Bley–Thomas Theorem 2.2 and §3.3; Sellke, after
  (1.2)). It is not assumed.
- **Convention (D2).** The tilt by exp(α∫∫_{s<t}…) is P̂_{α/2,T}.
- **Checks:**
  1. α = 0 gives W_T.
  2. Z ≥ 1.
  3. P̂_{α,T} is O(3)-invariant.
  4. (new) Z_{α,T} ≥ exp(α E_{W_T}I_T), by Jensen.
- *Needs:* §3.1; StochasticCalculus §1.2; Mathlib `Measure.tilted`, `withDensity`.

**§3.3 The effective diffusion coefficient.**

- **Definition.** Let (Q_T)_{T>0} be a family of probability measures, Q_T on C([0, T]; ℝ^d), with
  finite second moments of B_T − B₀. Then σ² = lim_{T→∞}(dT)⁻¹E_{Q_T}|B_T − B₀|², when the limit
  exists (Sellke (1.3)). It belongs to the family; it is not a moment of one process.
- **Checks:**
  1. Brownian motion (Q_T = W_T for all T) has σ² = 1, and so does the polaron family at α = 0.
  2. The laws of √c·B have σ² = c.
  3. Brownian bridges from 0 to 0 have σ² = 0.
- *Needs:* §3.2; StochasticCalculus §1.2.

**§3.4 The diffusive effective mass.**

- **Definition.** m_diff(α) = 1/σ²(α), where σ²(α) is §3.3 for (P̂_{α,T})_T, when it exists and is
  positive (Sellke (1.3)).
- **Recorded, not assumed.** Spohn's equivalence m_diff = m_eff holds for the Hamiltonian with
  kinetic energy −Δ/2 whose path measure is this one (Spohn 1987, as restated in Dybalski–Spohn
  (1.8) and §2 (2.5)–(2.7); Sellke §1). The design states the exact correspondence of couplings
  (D3).
- **Checks:**
  1. At α = 0, σ² = 1 and m_diff = 1.
  2. The tilt depends only on increments, so the law of B_T − B₀ is that under paths started at 0.
- *Needs:* §§2.4, 3.3.

### Layer 4: conformal nets on the circle

**§4.1 Intervals, the Möbius group and positive energy (new).**

- **Definitions:**
  - 𝓘 is the set of nonempty, non-dense open arcs I of S¹, with I′ the interior of the complement.
  - Möb ≅ PSU(1,1) is the closed subgroup of Diff₊(S¹) of boundary values of the automorphisms of
    the disc. It contains the rotation subgroup.
  - Diff_I(S¹) is the subgroup of diffeomorphisms that fix I′ pointwise.
  - A projective unitary representation of Diff₊(S¹) is strongly continuous for the quotient
    topology of PU(H).
  - It has positive energy when the generator L₀ of the rotations, in a lift to a unitary
    representation, is ≥ 0.

  These follow CKLW §§3.1–3.2 and Gui §2.1.
- **Checks:**
  1. Möb acts transitively on 𝓘, and simply transitively on positively oriented triples of points.
  2. The rotation by π takes the upper half circle to the lower.
  3. The trivial representation has positive energy with L₀ = 0.
- *Needs:* GeometricTopology §3.1 (the topological group Diff(M), Diff⁺(S¹)); ConformalMapping
  Layer 2 and BallQuotientsAndComplexHyperbolicLattices §1.6 (SU(1,1)); QuantumFoundations §7.2;
  NoncompactQuantumSymmetry P.2–P.4; Mathlib `Circle`.

**§4.2 Möbius covariant nets and conformal nets.**

- **Möbius covariant net.** This is a map I ↦ A(I) from 𝓘 to von Neumann algebras on a separable
  H₀ with:
  - isotony;
  - locality (A(I₁) and A(I₂) commute when I₁ ∩ I₂ = ∅);
  - a strongly continuous unitary representation U of Möb with U(g)A(I)U(g)* = A(gI);
  - positive energy;
  - a Möb-invariant unit vector Ω, unique up to phase and cyclic for ⋁_I A(I) (D5).
- **Conformal net.** In addition, U extends to a strongly continuous projective unitary
  representation of Diff₊(S¹) with covariance, and U(g) ∈ A(I) for g ∈ Diff_I(S¹).

  The sources are Gui §2.1(a)–(e), CKLW §3.3 and Kawahigashi §3.1.
- **Recorded, not assumed.** Additivity, Haag duality A(I)′ = A(I′), Reeh–Schlieder, and the fact
  that every A(I) is a type III₁ factor (Gui §2.1 (1)–(4)).
- **Checks:**
  1. The trivial net (A(I) = ℂ on H₀ = ℂ, U ≡ 1) is a conformal net.
  2. Ω is rotation-invariant, so L₀Ω = 0.
  3. By §4.1 Check 1, all A(I) are spatially isomorphic.
- **Comparison.** The Haag–Kastler nets of RelativisticQuantumFieldTheory §4.2 are indexed by regions
  of Minkowski space with Poincaré covariance. These nets are indexed by arcs of S¹ with Möbius or
  diffeomorphism covariance, so neither notion is a case of the other.
- *Needs:* §4.1; VonNeumannAlgebras Layers 1 and 4; Mathlib `VonNeumannAlgebra`.

**§4.3 Tensor products of nets (new).**

- **Definition.** (A ⊗ B)(I) = A(I) ⊗̄ B(I) on H_A ⊗ H_B, with U_A ⊗ U_B and Ω_A ⊗ Ω_B.
- **Recorded.** This is again a conformal net (vacuum uniqueness from positive energy).
- **Checks:**
  1. A ⊗ trivial ≅ A.
  2. ((A ⊗ B)(I))′ = A(I)′ ⊗̄ B(I)′, by the commutation theorem for tensor products.
- *Needs:* §4.2; VonNeumannAlgebras Layer 2 (tensor products and their commutants).

**§4.4 Representations.**

- **Definition.** A representation is a family π = (π_I) of normal unital *-representations on one
  separable H_π, compatible with inclusions. Morphisms are bounded operators intertwining every π_I.
  The vacuum representation is the identity family (Gui §2.1).
- **Recorded.** Every representation of a conformal net is covariant for the central extension of
  the universal cover of Diff₊(S¹) (Gui §2.1, citing Henriques).
- **Checks:**
  1. The vacuum representation and finite direct sums of representations are representations.
  2. Conjugating by a unitary W gives an isomorphic representation.
  3. The self-intertwiners form ⋂_I π_I(A(I))′, and π is irreducible exactly when this is ℂ.
- *Needs:* §4.2; VonNeumannAlgebras Layer 4 (normal representations).

**§4.5 Index and minimal index of an inclusion of von Neumann algebras (new; D7).**

- **The index of an expectation.** For N ⊂ M with a faithful normal conditional expectation
  E: M → N:
  - the Pimsner–Popa index is [M : N]_E = λ⁻¹, where λ is the best constant with E(x) ≥ λx on M₊
    (KLM §2);
  - for factors, Ind(E) = E⁻¹(1), with E⁻¹ the inverse operator-valued weight of Subfactors §2.5,
    whose construction does not use the II₁ convention.
- **The minimal index.** [M : N]_min = inf_E [M : N]_E ∈ [1, ∞], with ∞ when no finite-index
  expectation exists.
- **Recorded.** Ind(E) and the Pimsner–Popa index agree for factors.
- **Checks:**
  1. The inclusion N = M has index 1.
  2. ℂ ⊂ M_n(ℂ) has minimal index n², attained at the normalised trace (Subfactors §2.5, Checks).
  3. N ⊗ 1 ⊂ N ⊗ M_n(ℂ) has minimal index n².
  4. For II₁ factors the minimal index is that of Subfactors §2.5.
- *Needs:* Subfactors §2.5; VonNeumannAlgebras §11.4 (operator-valued weights) and §11.8.

**§4.6 Localised endomorphisms, statistical dimension and Rep(A).**

- **Definitions:**
  - Rep(A) is the C*-category of §4.4 (CategoricalOperatorAlgebras CA1a).
  - For a net satisfying Haag duality, an endomorphism localised in I is a representation that is
    the identity on A(J) for J ⊂ I′. It is equivalently an endomorphism ρ of A(I).
  - The statistical dimension is d(ρ) = ([A(I) : ρ(A(I))]_min)^(1/2), by §4.5 (Kawahigashi §3.2).
  - Rep^f(A) is the full subcategory of representations with d < ∞.
- **Recorded, not part of the definition (D6):**
  - the tensor product (composition of localised endomorphisms, or Connes fusion, Subfactors §1.2;
    Gui §2.1 and the Connes-fusion construction it cites);
  - the unitary braiding from charge transporters (Kawahigashi §3.2);
  - the coherence of the braided C*-tensor structure (FRS, cited in Gui §2.1);
  - that d does not depend on the interval;
  - that Rep^f(A) is rigid, with conjugates in the sense of CategoricalOperatorAlgebras CA2a.
- **Checks:**
  1. The vacuum is the unit and d = 1.
  2. A localised automorphism has d = 1 and is invertible.
  3. For the trivial net, Rep(A) is separable Hilbert spaces, Rep^f(A) is finite-dimensional ones,
     and the braiding is the flip.
  4. (new) The symmetric four-dimensional case is RelativisticQuantumFieldTheory §4.6. On S¹ the
     braiding need not be symmetric, which is why it is a separate section.
- *Needs:* §§4.4–4.5; Subfactors §1.2; CategoricalOperatorAlgebras CA1a–CA2a; Mathlib
  `BraidedCategory`; RelativisticQuantumFieldTheory §4.6 (comparison only).

**§4.7 Split property.**

- **Definition.** For all I, J ∈ 𝓘 with the closure of I inside J there is a type I factor F with
  A(I) ⊂ F ⊂ A(J) (CKLW §3.3 (42); KLM §2).
- **Recorded.** For nets of factors this is equivalent to A(I) ∨ A(J′) ≅ A(I) ⊗̄ A(J′) naturally
  (KLM §2). The trace-class condition on e^{−βL₀} implies it (CKLW §3.3).
- **Checks:**
  1. The trivial net is split, with F = B(ℂ).
  2. Splitting is monotone under shrinking I and enlarging J.
  3. U(g)FU(g)* splits (gI, gJ).
  4. (new) If F_A and F_B split A and B, then F_A ⊗̄ F_B, a type I factor, splits A ⊗ B (§4.3).
- *Needs:* §4.2; VonNeumannAlgebras Layers 2–3.

**§4.8 Strong additivity.**

- **Definition.** A(I) = A(I₁) ∨ A(I₂) whenever I₁ and I₂ arise by removing one interior point from
  I (CKLW §3.3 (43); KLM §2).
- **Recorded.** For Möbius covariant nets this is equivalent to Haag duality on the real line (KLM
  §3, after Definition 8).
- **Checks:**
  1. ⊇ holds by isotony.
  2. By §4.1 Check 1, one interval with one removed point suffices.
  3. The trivial net is strongly additive.
  4. (new) Strong additivity passes to A ⊗ B.
- *Needs:* §§4.2–4.3.

**§4.9 The μ-index.**

- **Definition.** For E = I₁ ∪ I₃ with disjoint closures and E′ = I₂ ∪ I₄:
  - A(E) = A(I₁) ∨ A(I₃);
  - μ_A(E) = [A(E′)′ : A(E)]_min ∈ [1, ∞], by §4.5;
  - μ_A = μ_A(E) when μ_A(E) does not depend on E.
- **Recorded.** Independence of E holds for split, strongly additive nets (KLM Proposition 5) and
  for split conformal nets (CKLW §3.3).
- **Checks:**
  1. Locality gives A(E) ⊂ A(E′)′.
  2. The trivial net has μ = 1.
  3. μ_A(gE) = μ_A(E) for g ∈ Möb.
- *Needs:* §§4.2, 4.5.

**§4.10 Complete rationality.**

- **Definition.** A net is completely rational when it is split, strongly additive and has finite
  μ-index (CKLW §3.3; KLM §3, Definition 8, whose Haag duality on ℝ is automatic on S¹; Kawahigashi
  §3.4).
- **Checks:**
  1. The trivial net is completely rational, with μ = 1.
  2. For completely rational A and B, A ⊗ B is split (§4.7 Check 4) and strongly additive (§4.8
     Check 4). Its μ-index is μ_A·μ_B, because (A ⊗ B)(E′)′ = A(E′)′ ⊗̄ B(E′)′ (§4.3 Check 2) and
     the minimal index is multiplicative under tensor products. That multiplicativity is recorded;
     the design must locate an open statement of it or keep only the first two parts.
- *Needs:* §§4.3, 4.7–4.9.

### Layer 5: conformal nets of vertex operator algebras

**§5.1 Unitary vertex operator algebras (new).**

- **Definition.** A VOA V (VertexOperatorAlgebrasAndTensorCategories 0.1–0.2), with a normalised
  invariant scalar product (positive definite, (Ω|Ω) = 1) and its PCT operator θ, an antilinear
  automorphism, satisfying the invariance identity of CKLW §5.1. By CKLW Proposition 5.1, θ is
  unique for a given scalar product.
- **Checks:**
  1. ℂΩ with c = 0 is unitary.
  2. The scalar product makes L_n and L_{−n} mutually adjoint.
  3. Distinct L₀-eigenspaces are orthogonal.
- *Needs:* VertexOperatorAlgebrasAndTensorCategories Layer 0.

**§5.2 Energy bounds and smeared vertex operators (new).**

- **Definitions:**
  - a ∈ V satisfies polynomial energy bounds if ‖a_n b‖ ≤ M(|n|+1)^s‖(L₀+1)^k b‖ for all n and b
    (CKLW §6 (100); Gui §3.1);
  - V is energy-bounded if every a ∈ V does.
- **The smeared operator.** For f ∈ C^∞(S¹), Y₀(a, f) = Σ_n f̂_n a_n on V, with
  f̂_n = (2π)⁻¹∫f(e^{iθ})e^{−inθ}dθ. It is closable, and its closure Y(a, f) acts on the completion
  H (CKLW §6 (105)–(108)).
- **Checks:**
  1. Y(Ω, f) = f̂₀·1 = (2π)⁻¹∫f, as in the filed §5.3 Check 3.
  2. Energy bounds pass to unitary subalgebras.
  3. e^{itL₀}Y(a, f)e^{−itL₀} = Y(a, f_t) (CKLW (111)).
- *Needs:* §5.1; OperatorTheory/UnboundedOperators (closable operators, Layer 1 and UO-E01); Mathlib
  `UniformSpace.Completion`, Fourier coefficients on `AddCircle`.

**§5.3 Strongly local VOAs and their nets.**

- **Definitions:**
  - A_V(I) is the von Neumann algebra generated by the closed operators Y(a, f), for a ∈ V and
    supp f ⊂ I, through their polar parts and spectral projections (VonNeumannAlgebras V10
    affiliation);
  - V is strongly local if it is energy-bounded and A_V(I) ⊂ A_V(I′)′ for all I (CKLW Definition
    6.7; Gui §3.3);
  - for V simple and strongly local, the triple (I ↦ A_V(I), U, Ω), with U the positive-energy
    representation integrating the Virasoro action, is the net of V.
- **Recorded.** It is an irreducible conformal net (CKLW Theorem 6.8, the
  Carpi–Kawahigashi–Longo–Weiner theorem).
- **Checks:**
  1. For V = ℂΩ, A_V is the trivial net.
  2. Isotony is immediate.
  3. A_V(I) is unital.
  4. (new) The single condition A_V(I) ⊂ A_V(I′)′ gives locality for every disjoint pair, by isotony.
- *Needs:* §§4.2, 5.2; VonNeumannAlgebras Layer 10; RelativisticQuantumFieldTheory §4.4 (the same
  construction from closed operators, for comparison).

### Layer 6: coherent states and Wehrl entropies

**§6.1 Coherent states.**

- **The general family.** For a continuous irreducible unitary representation π of a compact group
  G on a finite-dimensional H and a unit vector v₀, the coherent family is e_g = π(g)v₀ (Lieb–Solovej
  §1).
- **The symmetric SU(N) family (filed).**
  - H_M = Sym^M(ℂ^N) is the range of P₊ on (ℂ^N)^{⊗M} (QuantumFoundations §6.2), with R ↦ R^{⊗M}.
  - e_v = v^{⊗M} for unit v.
  - The coherent state |e_v⟩⟨e_v| depends only on [v] ∈ ℂP^{N−1}.
  - Equivalently, e_R = (Rv₀)^{⊗M}.
  - N = 2 gives the Bloch states.

  The sources are Nicola–Riccardi–Tilli §2 (2.1)–(2.2) and Lieb–Solovej §2.
- **Recorded.** Irreducibility of H_M (Lieb–Solovej Appendix A; the case N = 2 is
  RepresentationTheory/CompactGroups).
- **Checks:**
  1. dim H_M = C(N+M−1, M), which is GeometricQuantization §5.2 with n = N−1, k = M.
  2. ⟨v^{⊗M}, w^{⊗M}⟩ = ⟨v, w⟩^M.
  3. ∫_G |e_g⟩⟨e_g| dg = (dim H)⁻¹·1 for Haar probability, by Schur.
  4. (e₁⊗e₂ + e₂⊗e₁)/√2 is not coherent for N = M = 2: its coefficient matrix has rank 2.
- *Needs:* QuantumFoundations §6.2; RepresentationTheory/CompactGroups 0.1 and 2.3;
  GeometricQuantization §5.2; Mathlib `SymmetricPower`, `PiTensorProduct`,
  `Matrix.specialUnitaryGroup`, `Measure.haar`.

**§6.2 Husimi functions.**

- **Definition.** For a family (e_z)_{z∈Z} of unit vectors with ∫|e_z⟩⟨e_z|dμ = 1 weakly and a
  density operator ρ (QuantumFoundations §3.3), u_ρ(z) = ⟨e_z, ρe_z⟩ ∈ [0, 1].
- **Instances.** The SU(N) case is Z = SU(N) with μ = dim H_M·Haar (Nicola–Riccardi–Tilli (2.2)).
  The Glauber case is SegalBargmannSpaceAndCoherentStates Layer 3.
- **Checks:**
  1. ∫u_ρ dμ = 1.
  2. For ρ = |e_w⟩⟨e_w|, u_ρ(v) = |⟨v, w⟩|^{2M}, which is 1 exactly at [v] = [w].
  3. u_{R′ρR′*}(R) = u_ρ(R′⁻¹R).
  4. For a pure Glauber state the density is the Husimi Example of SegalBargmannSpaceAndCoherentStates
     Layer 3.
- *Needs:* §6.1; QuantumFoundations §3.3; SegalBargmannSpaceAndCoherentStates §§3.2–3.3 and Layer 3
  Examples (open PR #3282).

**§6.3 Generalised Wehrl entropies.**

- **Definitions.**
  - For Φ: [0, 1] → ℝ measurable with Φ∘u_ρ integrable (for instance Φ continuous), the SU(N)
    entropy is S_Φ(ρ) = ∫_{SU(N)}Φ(u_ρ(R))dR for Haar probability. In general it is ∫_Z Φ(u_ρ)dμ.
  - The Wehrl entropy is the case Φ = `Real.negMulLog` with u_ρ dμ a probability. For SU(N) it is
    dim H_M times S_Φ.

  The sources are Lieb–Solovej §1 and Nicola–Riccardi–Tilli Theorem 1.1.
- **Checks:**
  1. S_Φ is invariant under R′ρR′*.
  2. Φ(t) = t gives 1/dim H_M.
  3. For N = 2, M = 1 and ρ = |e₁⟩⟨e₁|, u = |R₁₁|² is uniform on [0, 1], and the Wehrl entropy is
     2∫₀¹(−t log t)dt = 1/2.
  4. The maximally mixed state gives Φ(1/dim H_M).
- *Needs:* §6.2; Mathlib `Measure.haar`, `Real.negMulLog`.

### Layer 7: Grassmann algebras

**§7.1 Grassmann algebras: parity, body and soul (new).**

- **Definitions:**
  - Λ = Mathlib's `ExteriorAlgebra K V`, with K = ℝ or ℂ and V finite-dimensional with basis
    ξ₁, …, ξ_N;
  - the ℤ/2-grading comes from `ExteriorAlgebra.gradedAlgebra`;
  - the body is the degree-0 part (the augmentation), and the soul is the rest.
- **Checks:**
  1. dim Λ = 2^N.
  2. Even elements are central, and odd elements square to 0.
  3. An even soul n satisfies n^{⌊N/2⌋+1} = 0.
  4. On purely odd V, SymplecticFieldTheory §0.3's free supercommutative algebra over ℚ, extended to
     K, is Λ.
- *Needs:* Mathlib `ExteriorAlgebra`; SymplecticFieldTheory §0.3.

**§7.2 Functions of even elements.**

- **Definition.** For even a = a₀ + n and f smooth near a₀ (K = ℝ) or holomorphic near a₀
  (K = ℂ), f(a) = Σ_{k≤N} f^{(k)}(a₀)n^k/k!. For commuting even elements, use the multivariable
  Taylor sum (BBS §11.3; Bauerschmidt–Crawford–Helmuth (1.11)–(1.13); BCHS §2).
- **Checks:**
  1. √(1 − 2ξη) = 1 − ξη and (1 − ξη)⁻¹ = 1 + ξη.
  2. exp(a + b) = exp(a)exp(b) for even a, b. For example
     exp(ξ₁η₁ + ξ₂η₂) = (1 + ξ₁η₁)(1 + ξ₂η₂).
  3. f ↦ f(a) is a K-algebra homomorphism, compatible with composition, and a is invertible exactly
     when a₀ ≠ 0.
- *Needs:* §7.1; Mathlib `iteratedDeriv`, `taylorWithinEval`, `IsNilpotent`.

**§7.3 Grassmann derivatives and the Berezin integral.**

- **Definitions:**
  - the left derivative ∂_{ξ_x} is the odd derivation given by contraction (Mathlib
    `CliffordAlgebra.contractLeft` at the zero form);
  - the Berezin integral ∫∏_x dη_x dξ_x F is the coefficient of the top monomial ∏_x ξ_xη_x in the
    fixed order, equivalently the composite of the ∂_{η_x}∂_{ξ_x}
    (Bauerschmidt–Crawford–Helmuth §1.2; BBS §11.3).
- **Checks:**
  1. ∫dηdξ ξη = 1 and ∫dηdξ ηξ = −1, while 1, ξ and η integrate to 0.
  2. ∫exp(Σ ξ_xA_{xy}η_y) = det A; for two sites, A₁₁A₂₂ − A₁₂A₂₁.
  3. One-site scaling multiplies the integral by λ, and the integral of a derivative vanishes.
  4. (new) For real antisymmetric A on 2n odd generators, ∫exp(½Σψ_iA_{ij}ψ_j) = Pf(A)
     (QuadraticMajoranaHamiltonians §1.1). For n = 1 it is A₁₂.
- *Needs:* §§7.1–7.2; QuadraticMajoranaHamiltonians Layer 1; Mathlib `ExteriorAlgebra`,
  `CliffordAlgebra.contractLeft`, `Matrix.det`.

## Suppliers

All of these are on main unless marked. The design cites them by section:

- QuantumFoundations:
  - §3.3 (density operators);
  - §§6.1–6.2 (tensor products, the symmetric subspace);
  - §6.3 (Fock space, Γ, dΓ, N);
  - §6.4 (creation and annihilation, CCR, the domain bound, Weyl operators);
  - §7.2 (projective lifts);
  - §§8.1–8.2 (momentum, free Hamiltonian).
- NoncompactQuantumSymmetry P.2–P.5.
- OperatorAlgebraDynamics D8, through QuantumFoundations.
- OperatorTheory/UnboundedOperators: UO-B03, UO-B04, UO-D06 (§4.7) and UO-E01.
- SchrodingerOperatorsAndSpectralTypes §§2.1, 2.3 and 4.2.
- PDE Layer 1.
- RieszPotentialTheory §1.2.
- CriticalDispersiveScattering §1.2.
- StochasticCalculus §§1.2 and 1.4.
- VonNeumannAlgebras Layers 1–4 and 10, and §§11.4 and 11.8.
- Subfactors §1.2, §2.4 and §2.5.
- CategoricalOperatorAlgebras CA1a–CA2a.
- RelativisticQuantumFieldTheory §§4.2, 4.4 and 4.6, for comparison.
- VertexOperatorAlgebrasAndTensorCategories Layer 0.
- BraidedFusionAndModularData: only for the recorded remark that Rep^f(A) of a completely rational
  net is modular.
- GeometricTopology §3.1.
- ConformalMapping (Completed) Layer 2.
- BallQuotientsAndComplexHyperbolicLattices §1.6.
- RepresentationTheory/CompactGroups 0.1 and 2.3.
- GeometricQuantization §5.2.
- SegalBargmannSpaceAndCoherentStates (open PR #3282): §§3.2–3.3 and the Layer 3 Examples.
- QuadraticMajoranaHamiltonians Layer 1.
- SymplecticFieldTheory §0.3.
- Mathlib (pinned): `ExteriorAlgebra`, `CliffordAlgebra.contractLeft`, `SymmetricPower`,
  `PiTensorProduct`, `Matrix.specialUnitaryGroup`, `Measure.haar`, `Measure.tilted`, `lintegral`,
  `IsBrownianReal`, `VonNeumannAlgebra`, `Circle`, `BraidedCategory`, `Real.negMulLog`.

## Consumers

Later roadmaps on the same subjects, which cite these sections for their definitions:

- the strong-coupling theory of the polaron (Brooks–Seiringer, Brooks, Sellke);
- the Kawahigashi–Longo–Müger and Carpi–Kawahigashi–Longo–Weiner theorems, and Gui's categorical
  extensions;
- the Lieb–Solovej inequality and the Nicola–Riccardi–Tilli equality and stability statements;
- the arboreal gas and the H^{0|2} model (Bauerschmidt–Crawford–Helmuth).

On the existing side, AffineLieAlgebraTensorCategories (open PR #7192) excludes unitarity and
conformal nets. A later part on them would cite Layers 4–5. No roadmap earlier in the merge order may
cite this one; RelativisticQuantumFieldTheory and the other suppliers stay suppliers.

## Sources

All of the following are in `packages/MathematicalQuantumTheoryDictionary/sources.toml` with exact
locators. All are certified open-repository texts (arXiv) except Spohn 1987, which is uncertified
because it is paywalled.

- The six filed papers:
  - Sellke (Duke 2024; arXiv 2212.14023), §1 (1.1)–(1.3);
  - Brooks–Seiringer Part II (Publ. IHÉS 2024; arXiv 2211.03353), §1;
  - Brooks (Invent. 2026; arXiv 2409.08835), §1 (1.2), (1.5), (1.6);
  - Gui (Invent. 2026; arXiv 2001.03095), §§2.1, 3.1 and 3.3, in arXiv v5 numbering, to be checked
    against the published version;
  - Nicola–Riccardi–Tilli (Duke 2026; arXiv 2412.10940), §§1–2;
  - Bauerschmidt–Crawford–Helmuth (Invent. 2024; arXiv 2107.01878), §1.2 and §3.2.
- Definitions and conventions:
  - Brooks–Seiringer Part I (arXiv 2207.03156), §1;
  - Seiringer, *The polaron at strong coupling* (arXiv 1912.12509), §§1.1–1.4;
  - Dybalski–Spohn (arXiv 1908.03432), §§1–2;
  - Bley–Thomas (arXiv 1512.00356), Theorem 2.2;
  - Carpi–Kawahigashi–Longo–Weiner (Mem. AMS 2018; arXiv 1503.01260), §§3.1–3.3, 5.1 and 6;
  - Kawahigashi–Longo–Müger (CMP 2001; arXiv math/9903104), §§2–3;
  - Kawahigashi, *Conformal field theory, tensor categories and operator algebras* (arXiv
    1503.05675), §§3.1–3.4;
  - Lieb–Solovej (arXiv 1506.07633), §§1–2 and Appendix A;
  - Bauerschmidt–Brydges–Slade (LNM 2242; arXiv 1907.05474), §11.3;
  - Bauerschmidt–Crawford–Helmuth–Swan (arXiv 1912.04854), §2.
- Recorded only:
  - Lieb 1977 (Stud. Appl. Math.; Wiley returned 403) is cited through its restatement in Brooks–
    Seiringer Part I, §1 and Brooks §1. The design asks for the original only if it needs its
    theorem number.
  - Spohn 1987 is cited through Dybalski–Spohn (1.8).
  - The Lee–Low–Pines transformation and Gross's inequality are cited through Brooks–Seiringer
    Part II, §1, Dybalski–Spohn (1.3)–(1.6) and Sellke §1.

## Risks

- **Normalisations (D1–D4).** Coupling constants, kinetic energy (−Δ or −Δ/2), single or double
  time integral, and the (−Δ)^(−1/2) shorthand all differ between the sources. A design that copies
  one paper's normalisation into another's section produces false Checks. Each object gets one
  convention, and every conversion is a Check.
- **Analytic carriers far above the library.**
  - Neither pinned library has bosonic Fock space over L²(ℝ³), decomposable operators on
    L²(ℝ³; F), type I/III factors, operator-valued weights or the index. Layers 2 and 4–5 are
    therefore README targets.
  - The Fröhlich Hamiltonian must be a predicate (D6): its existence is the Lieb–Yamazaki bound.
  - Three-dimensional Wiener measure is StochasticCalculus §1.2, a roadmap. In Lean, §3.2 takes a
    measure with a Brownian predicate (Mathlib's `IsBrownianReal` is real-valued), never sorry'd
    data.
- **Theorem creep.** The braided C*-tensor structure on Rep(A), the index–statistics relation, the
  μ-index's independence of E, the multiplicativity of minimal index, the CKLW theorem and Lieb's
  uniqueness are recorded, never targets.
- **SegalBargmannSpaceAndCoherentStates is an open PR (#3282).**
  - Its review was accepted, but it is not on main and not in the merge order; its own supplier
    QuantumHarmonicOscillator (#3033) is also open.
  - §6.2 Check 4 depends on it. If #3282 has not merged when the design is written, that Check
    cites the open head or is dropped.
- **Irreducibility of Sym^M(ℂ^N) under SU(N).** It is recorded from Lieb–Solovej Appendix A. The
  design should look for an owner in RepresentationTheory (ClassicalGroups §2.2, SchurWeyl Layer 8)
  before restating it.
- **Diff₊(S¹) projective representations.** GeometricTopology §3.1 gives the topological group,
  and QuantumFoundations §7.2 with NoncompactQuantumSymmetry P.2 gives the projective topology. The
  positive-energy representation integrating the Virasoro algebra (§5.3) is recorded from CKLW §3.2.
- **Paywalled originals.** Lieb 1977 and Spohn 1987 are covered by open restatements. Nothing blocks
  the design.
