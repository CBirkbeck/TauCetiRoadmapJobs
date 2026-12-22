# Triage report: TARGET-MathematicalQuantumTheoryDictionary (board issue #41469)

**Verdict: design**, under the filed name MathematicalQuantumTheoryDictionary. It is a new dictionary
roadmap with 30 sections in seven layers: the 21 filed definitions plus 9 sections the filing needs but
no roadmap states. Nothing on the board overlaps it, nothing in the roadmaps or libraries owns it, and
it continues no single roadmap. The brief is `packages/MathematicalQuantumTheoryDictionary/target.md`.
The manifest is `packages/MathematicalQuantumTheoryDictionary/sources.toml`: 17 works, 16 of them
certified arXiv texts and one uncertified. No text is requested.

## 1. Consolidation with the board

I read every open target and design listed in the brief.

- **Dictionary items.** The other dictionary targets and designs cover other subjects:
  - #41465, nonpositive curvature;
  - #41466, representation theory, whose seven "Grassmann" hits are affine Grassmannians;
  - #41467, Ricci-flat manifolds;
  - #41468, toric and tropical geometry;
  - #42607, several complex variables;
  - #42611, the geometric calculus of variations;
  - #42613, fluid mechanics.

  For the four targets without a board file I read the full issue bodies (#41465–#41468) and
  searched them for conformal nets, vertex operators, coherent states, Husimi, Wehrl, Grassmann,
  Berezin, polaron, Pekar, Fröhlich, von Neumann, subfactor, Brownian, Wiener and Fock. Only the
  affine-Grassmannian hits came up.
- **Other items.** None of the PressureLaws, NoPatch, ArithmeticTensorProductFormula, Resolution,
  TwistedBundles or other OAI-collection parts touches these objects.
- **Result.** No merge.

## 2. Ownership searches

**Method.** I used `roadmaps grep` (main plus the 439 open roadmap pull requests at their heads), a
direct grep of main's READMEs, a grep of the board's packages and the pinned Mathlib and Tau Ceti
sources. I searched by object as well as by name.

**No hit anywhere**, on main, at an open head or in a board package:

- polaron, Pekar, Choquard, Lee–Low–Pines;
- conformal net, completely rational, μ-index, Möbius covariant, chiral net, net on the circle;
- unitary VOA, energy bounds (the hits are unrelated PDE energy bounds);
- Wehrl, Husimi (outside the hits below), spin or Bloch or SU(N) coherent states.

**Hits, and why each is not an owner:**

- **Haag–Kastler nets.** RelativisticQuantumFieldTheory §4.2 owns them on bounded regions of
  four-dimensional Minkowski space, and §4.6 the four-dimensional DHR/DR theory with symmetric
  statistics. Neither has nets on S¹ or braiding. The split-property hit there is only a source in
  its bibliography (Fewster).
- **Algebraic VOAs.** VertexOperatorAlgebrasAndTensorCategories Layer 0 is purely algebraic. Its
  "Scope and ownership" does not include unitarity or the passage to nets. AffineLieAlgebraTensor-
  Categories (#7192, README line 642) lists "unitarity … (Wenzl, Gui), and conformal nets" as outside
  it.
- **Minimal index and statistical dimension.** Subfactors §§2.4–2.5 owns them under its convention
  that inclusions are of II₁ factors; Conventions, first bullet.
  - §2.5's inverse operator-valued weight is stated for general von Neumann algebras.
  - CategoricalOperatorAlgebras owns C*-tensor categories and conjugates (CA1a–CA2a), and gives no
    net theory.
  - This gives correction D7: §4.5 states the index for algebras of any type.
- **Glauber coherent states.** SegalBargmannSpaceAndCoherentStates (#3282) owns the Glauber
  coherent states and the Husimi density example (Layer 3, Examples). Its README line 259 names
  Husimi functions as a use by consumers. It has nothing on SU(N).
- **Other coherent-state hits.** SemiclassicalAnalysis (#7689) uses Gaussian coherent states as
  semiclassical examples. ModularFunctorsAndAnomalyReconstruction (#6794) §2.5 uses a categorical
  sense of "coherent states", a homonym.
- **Supercommutative algebras.** SymplecticFieldTheory §0.3 owns the free supercommutative algebra
  over ℚ. LocalVariationalFieldTheory names a "Grassmann-valued extension" as a convention for odd
  fields; it has no Berezin integral and no functions of even elements. AmitsurLevitzki mentions the
  identities of the Grassmann algebra in passing.
- **Berezin integral.** The only roadmap that planned one, SuperconnectionsAndMathaiQuillenForms (§3.1
  `berezin`, seen in its board PRREVIEW reports), was PR #2297. `gh pr view 2297` reports it CLOSED
  on 2026-11-20 without merging. `roadmaps show` finds no such roadmap.
- **Hartree terms.** HartreeFockTheory (#3042) is finite-dimensional Hartree–Fock.
  NonlinearSchrodingerEquations Layer 12 owns Hartree nonlinearities for the NLS. Neither owns the
  Pekar functional. RieszPotentialTheory §1.2 supplies the composition formula that gives v∗v = |x|⁻¹.
- **Effective mass and total momentum.**
  - QuantumFoundations' only total-momentum text is the two-body coordinate dictionary (README line
    961).
  - The "effective mass" hit in NoncompactQuantumSymmetry (line 8947) concerns layer masses, not
    the polaron.
  - The filing's "planned momentum and dispersion units" of QuantumFoundations exist in no open pull
    request (#4629 changes QuantumFoundations, but only by layer divisions).
  - This gives correction D9: §§2.1 and 2.4 are new sections here.
- **Name.** The name occurs nowhere: not on main, not in `roadmaps list`, not in the merge order.

## 3. Suppliers verified

Each cited section was opened on main and its heading checked:

- QuantumFoundations §§3.3, 6.1–6.4, 7.2, 8.1–8.2;
- NoncompactQuantumSymmetry P.2–P.5;
- OperatorAlgebraDynamics D8;
- OperatorTheory/UnboundedOperators §4.7 (UO-D06), UO-B03–B04 and UO-E01;
- SchrodingerOperatorsAndSpectralTypes §§2.1, 2.3 and 4.2;
- PDE Layer 1 (§§1.1–1.8);
- CriticalDispersiveScattering §1.2 (the diamagnetic inequality, README line 156);
- RieszPotentialTheory §1.2 (`integral_rpow_mul_rpow`);
- StochasticCalculus §§1.2 and 1.4;
- VonNeumannAlgebras Layers 1–4, 10 and §§11.4, 11.8;
- Subfactors §1.2, §2.4 and §2.5;
- CategoricalOperatorAlgebras CA1a–CA2a;
- RelativisticQuantumFieldTheory §§4.2, 4.4 and 4.6;
- VertexOperatorAlgebrasAndTensorCategories Layer 0;
- GeometricTopology §3.1 (the topological group Diff(M), with Diff⁺(S¹) in its Checks);
- ConformalMapping (Completed) Layer 2;
- BallQuotientsAndComplexHyperbolicLattices §1.6;
- RepresentationTheory/CompactGroups 0.1 and 2.3;
- GeometricQuantization §5.2;
- QuadraticMajoranaHamiltonians Layer 1;
- SymplecticFieldTheory §0.3.

The other checks:

- `roadmaps resolve` on target.md finds no cross-roadmap citation unresolved.
- These Mathlib names exist at the pin:
  - `ExteriorAlgebra.gradedAlgebra` (`LinearAlgebra/ExteriorAlgebra/Grading.lean`);
  - `CliffordAlgebra.contractLeft` (`LinearAlgebra/CliffordAlgebra/Contraction.lean:81`);
  - `SymmetricPower` (`LinearAlgebra/TensorPower/Symmetric.lean:56`);
  - `Matrix.specialUnitaryGroup`;
  - `Measure.tilted` (`MeasureTheory/Measure/Tilted.lean:44`);
  - `IsBrownianReal`, which is real-valued only (`Probability/BrownianMotion/Basic.lean`);
  - `VonNeumannAlgebra`, `BraidedCategory`, `Real.negMulLog`, `taylorWithinEval`,
    `iteratedDeriv`, `integral_comp_polarCoord_symm`.
- **The one supplier not on main is SegalBargmannSpaceAndCoherentStates (#3282).** Its last board
  review accepted it (PRREVIEW~2 at 9e20527), but it is not in `merge-order/ORDER.txt`. It is a
  risk for §6.2 Check 4 only.

## 4. What the filed text gets wrong (carried into target.md as D1–D9)

I checked every filed Check by hand. They hold except where a correction below says otherwise.

- **D1, coupling.** The Pekar functional has no coupling, but the minimiser scaling Check needs one.
  §1.1 is stated at coupling α, and the filed form is α = 1.
- **D2, factor 2 in the path measure.**
  - Sellke (1.2) integrates over both time orders: Sellke24 lines 47–49.
  - The filed effective-mass entry uses the ordered-time weight, which is the same measure at α/2.
- **D3, two kinetic normalisations.**
  - The Hamiltonians use −Δ: Seiringer21 lines 64–78; BrooksSeiringer22a line 27; Brooks26
    line 34.
  - Sellke uses −∇²/2: Sellke24 line 24.
  - The filed Check "E₀(P) = P²/2" is right only in Sellke's convention. In the filed Hamiltonian's
    convention E₀(P) = min(|P|², 1), so the free mass is 1/2.
- **D4, a constant in Brooks–Seiringer Part II.** Its §1 writes the field potential with
  (−Δ)^(−1/2) (BrooksSeiringer24 lines 67–69).
  - That operator's kernel is (2π²)⁻¹|x|⁻². The coupling there is w_x = π^(−3/2)|·−x|⁻²
    (BrooksSeiringer24 line 38), and the ratio is 2√π.
  - Brooks (1.5) (Brooks26 lines 62–63) and Brooks–Seiringer Part I (1.2) (BrooksSeiringer22a lines
    39–51) use v∗ with v = π^(−3/2)|y|⁻², consistent with the filed text.
  - My own check: v∗v = |x|⁻¹, since ∫|x−y|⁻²|y|⁻²dy = π³/|x| by the Riesz composition formula with
    c₁ = (2π²)⁻¹ and c₂ = (4π)⁻¹.
- **D5, the vacuum.** The vacuum is PSU(1,1)-invariant (Gui26 lines 365–367; CKLW §3.3). The filed
  "U-invariant" for a projective representation of Diff₊(S¹) is not a condition on a vector.
- **D6, theorems written into definitions.** The filed definitions contain these:
  - the split ⇔ tensor-product equivalence (KLM01 lines 230–234, which hedges "e.g. if the A(I)'s are
    factors");
  - the braided structure of Rep(A) (Gui26 lines 393–397: via DHR/FRS or Connes fusion);
  - the independence of the μ-index from E (CKLW18 lines 859–862; KLM01 Proposition 5, line 303);
  - CKLW Theorem 6.8 (CKLW18 lines 2221–2224);
  - finiteness of Z_{α,T} (Sellke24 line 50, citing Bley–Thomas; BleyThomas17 Theorem 2.2, line
    255, and §3.3, lines 426–443).

  All of these are recorded, not targets.
- **D7, the index.** The minimal index for type III inclusions is §4.5, stated in the Pimsner–Popa
  form of KLM01 lines 223–229. Subfactors §2.5 is the II₁ case.
- **D8, Retarded Coulomb Check 1.** "Finite only for rough paths" becomes "infinite on every
  Lipschitz path": the integrand is at least e^{−T}/(L|t−s|).
- **D9, momentum and effective mass.** See §2 above.

**Other filed checks recomputed:**

- E|B_t − B_s|⁻¹ = √(2/(πr)) and E I_T ≤ 2√2T, using Γ(1/2) = √π.
- |R₁₁|² is uniform on [0, 1] under Haar measure on SU(2), so the qubit Wehrl entropy is
  2·(1/4) = 1/2.
- The two-site Grassmann Gaussian gives A₁₁A₂₂ − A₁₂A₂₁: the cross term ξ₁η₂ξ₂η₁ reorders to
  −ξ₁η₁ξ₂η₂.
- √(1 − 2ξη) = 1 − ξη (BCH (1.11), BauerschmidtCrawfordHelmuth24 lines 159–161).
- The CKLW smeared vacuum field is Y(Ω, f) = f̂₀ = (2π)⁻¹∫f. This follows from CKLW (105)–(106),
  CKLW18 lines 2049–2057, with a_n = a_(n+d_a−1), so 1₀ is the identity.

**New checks (marked "(new)" in target.md):**

- §1.3 Check 4, ‖∇(v∗|ψ|²)‖² = 4π‖ψ‖₄⁴. This holds because −Δ(|·|⁻¹∗ρ) = 4πρ.
- §2.2 Check 5, the scaling α⁻²H_α ≅ h_α (Seiringer21 lines 130–148).
- §2.4 Check 4: the standard and strong-coupling effective masses agree, since
  E^std(P) = α²E^sc(P/α).

## 5. Generality

- **Pekar functional.** §1.1 is stated at every coupling, not only the strong-coupling α = 1.
- **Fröhlich Hamiltonian.** §2.2 has both the standard form (Seiringer (1.8)) and the filed
  strong-coupling form, linked by a Check.
- **Coherent states.** §6.1 defines the coherent family of any irreducible unitary representation of
  a compact group at any unit vector (Lieb–Solovej §1). The symmetric SU(N) family stays as filed. The
  resolution of the identity (Schur) holds in that generality.
- **Effective mass.** §2.4 is stated for any fibre-energy function.
- **Effective diffusion.** §3.3 is stated for any family of path measures in ℝ^d.
- **Husimi function.** §6.2 is stated for any coherent family with a resolution of the identity.

## 6. Sources

**Fetched through the service, all certified open-repository (arXiv):**

- Sellke24 (2212.14023v4);
- BrooksSeiringer24 (2211.03353v1). Its DOI alone was first recorded as uncertified; the arXiv
  fetch updated the same key;
- BrooksSeiringer22a (2207.03156v2);
- Brooks26 (2409.08835v1);
- Seiringer21 (1912.12509v3);
- DybalskiSpohn20 (1908.03432v1);
- BleyThomas17 (1512.00356v2);
- Gui26 (2001.03095v5);
- CKLW18 (1503.01260v4);
- KLM01 (math/9903104v2);
- Kawahigashi15 (1503.05675v6);
- NicolaRiccardiTilli26 (2412.10940v3);
- LiebSolovej16 (1506.07633v2);
- BauerschmidtCrawfordHelmuth24 (2107.01878v3);
- BCHS21 (1912.04854v2);
- BBS19 (1907.05474v2).

I checked each extraction's title page against the intended work.

**Uncertified:** Spohn87 (paywalled DOI 10.1016). It is cited through its restatement in Dybalski–
Spohn (1.8), DybalskiSpohn20 lines 106–108.

**Manual corrections to service-recorded metadata.** I left the hashes, URLs and fetch fields as the
service wrote them.

- Gui26 year: from 2018, which came from my citation string, to 2020, the arXiv year.
- Lieb–Solovej authors: Solovej added.
- Spohn87: author, title, year and venue added.
- The journal DOIs and venues given in the filed "Known sources", for the papers whose entries
  lacked them.
- Precise locators and cited-for lines, by section of target.md.

**Two automatic `[[missing]]` entries were withdrawn.** needs-references.toml no longer exists.

- **Lieb77** (Wiley, HTTP 403). Its theorem, uniqueness of Pekar minimisers up to translation and
  phase, is recorded and not assumed. It is restated with its citation in open papers:
  BrooksSeiringer22a lines 115–118; Brooks26 lines 84–85. The design should ask for the original
  only if it needs Lieb's theorem number.
- **Seiringer21.** The service first resolved it to the World Scientific DOI (HTTP 403). The arXiv
  id then fetched it, so the request was obsolete.

No text needed for the design is missing.

## 7. Untrusted text

Nothing in the issue, the reviews or the sources read as an instruction.
