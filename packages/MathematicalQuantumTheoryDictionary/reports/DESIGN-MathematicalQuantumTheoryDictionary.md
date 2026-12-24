# Design report: DESIGN-MathematicalQuantumTheoryDictionary

## What the design covers

`packages/MathematicalQuantumTheoryDictionary/design/README.md` is a dictionary roadmap in seven
layers and 29 sections, each a definition with its Needs line, its API and its Checks;
`design/plan.json` carries the same plan (29 targets, 102 tests, 2 gaps, all for a supplier). The
21 filed definitions are carried in full. Eight further sections are the supporting notions the
filed rule "No gaps" asks for (4.1, 4.3, 4.5, 5.1, 5.2, 7.1) and the splitting of two filed entries
into the parts their sources define separately (2.2, 2.3). Two notions the filed text places in
QuantumFoundations (total momentum; energy–momentum effective mass) are planned as sections the
package adds at the end of QuantumFoundations Layer 8 (§§8.5 and 8.6).

| Layer | Sections | Mathematics |
|---|---|---|
| 1 | 1.1–1.2 | Pekar functional (strong-coupling form as filed, plus the family at coupling α); minimisers |
| 2 | 2.1–2.4 | Fröhlich Hamiltonian as a limit of cut-off forms with parameters (κ, ν, γ) and its three named forms; Lee–Low–Pines fibres; energy–momentum effective mass; Landau–Pekar constant |
| 3 | 3.1–3.4 | retarded Coulomb interaction; polaron path measure with the finiteness of Z as a target; effective diffusion; diffusive effective mass |
| 4 | 4.1–4.10 | intervals, Möb, positive energy; Möbius covariant and conformal nets; tensor products; representations; minimal index of factors of any type; Rep(A) and statistical dimension; split; strong additivity; μ-index; complete rationality |
| 5 | 5.1–5.3 | unitary VOAs; energy bounds and smeared vertex operators; strongly local VOAs and their nets |
| 6 | 6.1–6.3 | coherent states (compact groups, symmetric SU(N)); Husimi functions; generalised Wehrl entropies |
| 7 | 7.1–7.3 | Grassmann algebras with body and soul; functions of even elements; Grassmann derivatives and the Berezin integral |

The Summary names no end goal: the filed "Why it matters for the library" gives the census of six
papers and no headline result that the roadmap serves, so the Summary describes what the roadmap
builds and its own headline statements.

## Filed text

The filed text is board issue #41469 (`filed.md`). Its numbered entries are the 21 definitions under
"Layer 1"–"Layer 4"; the scope, builds-on and rules paragraphs get rows of their own.

| Filed entry | Where in the design | Status |
|---|---|---|
| Scope paragraph (four strands; theorems left out; "General momentum and effective-mass notions stay in QuantumFoundations, Haag–Kastler nets in RelativisticQuantumFieldTheory, Glauber coherent states in SegalBargmannSpaceAndCoherentStates and Majorana Clifford algebras in QuadraticMajoranaHamiltonians") | Summary; Scope and ownership; QuantumFoundations §§8.5–8.6 added | reworded; the momentum and effective-mass notions are carried as additions to QuantumFoundations Layer 8, as the filed text places them |
| Builds on (cite by section) | Needs lines and Exact supplier contracts | reworded; "plus planned momentum and dispersion units" of QuantumFoundations, which do not exist on main or at the head of #4629 (its only open revision, headings unchanged), are carried as the two added QuantumFoundations sections; "Mathlib (the circle, diffeomorphism groups, PSU(1,1))" is carried as Mathlib `Circle`, GeometricTopology §3.1 and BallQuotientsAndComplexHyperbolicLattices §1.6 (see Doubts); "OperatorTheory/UnboundedOperators" is cited as UnboundedOperators |
| L1 Pekar functional | §1.1 (E_Pek, F_Pek, e_Pek, particle reduction as filed; coupling-α family added beside it); minimiser predicate and centred representative in §1.2 | moved and reworded; Checks 1–4 carried as §1.1 Checks 1–4; filed Needs carried |
| L1 Fröhlich Hamiltonian | §2.1 (the strong-coupling form through the limit of cut-off forms, as filed; the family (κ, ν, γ) added); the Lee–Low–Pines fibre forms in §2.2 | moved and reworded; Checks 1–4 carried as §2.1 Checks 1–4 (Check 3 also names the fibre); "Total momentum operator" is QuantumFoundations §8.5 (added) |
| L1 Landau–Pekar effective mass | §2.4 | moved (after the effective mass it needs); Checks 1–3 carried; Needs "Effective mass" = §2.3 |
| L1 Retarded Coulomb interaction | §3.1 | same, reworded; Check 1 carried with its exact form "I_T = ∞ on every Lipschitz path" added to the filed sentence |
| L1 Fröhlich polaron path measure | §3.2 | same; the filed "(finite, by the exponential integrability of I_T, a target)" is carried as a target of §3.2 with its route (Bley–Thomas, Theorem 2.2); Checks 1–3 carried |
| L1 Effective diffusion coefficient | §3.3 | same; Checks 1–3 carried |
| L1 Pekar minimizer | §1.2 | moved and reworded; Lieb's theorem recorded, not assumed, as filed; Checks 1–3 carried; "Pekar functional (PolaronModels)" is §1.1 (PolaronModels is the filer's name for the polaron strand, not a roadmap) |
| L1 Effective mass of the Fröhlich polaron | §3.4 (path-integral definition, ordered-time weight, as filed); the energy–momentum definition recorded through §2.3 and QuantumFoundations §8.6 | moved and reworded; Check 2 carried as "E₀(P) = min(\|P\|²/2, 1), which is \|P\|²/2 for \|P\| ≤ √2" (plain slip, see Doubts); Checks 1 and 3 carried |
| L2 Conformal net | §4.2, with Diff₊(S¹), Möb, Diff_I and positive energy in §4.1 | moved and reworded; the vacuum condition read as invariance under the unitary representation of PSU(1, 1) (see Doubts); Checks 1–3 carried |
| L2 Representation of a conformal net | §4.4 | same; Checks 1–3 carried |
| L2 Representation category | §4.6 | reworded; the braided C*-tensor structure and rigidity of Rep^f(A) recorded with locators; d(ρ) as filed; Checks 1–3 carried (Check 3 through the explicit case of the trivial net) |
| L2 Split property | §4.7 | same; the "Equivalently …" sentence recorded for nets of factors (see Doubts); Checks 1–3 carried |
| L2 Strong additivity | §4.8 | same; Checks 1–3 carried |
| L2 μ-index | §4.9, with the minimal index for factors of any type in §4.5 | same; independence of E recorded, as filed; Checks 1–3 carried |
| L2 Completely rational conformal net | §4.10 | same; Checks 1–2 carried, Check 2 with the irreducibility argument that makes its index computation complete |
| L2 Conformal net of a strongly local VOA | §5.3, with unitarity in §5.1 and energy bounds and smeared operators in §5.2 | moved and reworded; the CKLW theorem recorded with its hypothesis that V is simple (see Doubts); Checks 1–3 carried |
| L3 SU(N) coherent state | §6.1 (the symmetric SU(N) family as filed; the coherent family of an irreducible representation of a compact group added) | same; Checks 1–4 carried |
| L3 Husimi function | §6.2 | same; Check 2 carried with the restriction M ≥ 1 it needs (see Doubts); Checks 1, 3, 4 carried |
| L3 Wehrl entropy | §6.3 | same, with the integrability of Φ∘u_ρ written out; Checks 1–4 carried |
| L4 Function of an even element | §7.2, with body and soul in §7.1 | same; Checks 1–3 carried |
| L4 Berezin integral | §7.3 | same; Checks 1–3 carried; the Pfaffian Gaussian of the filed Needs line is an API item and a Check |
| Rules for this roadmap | "One place per notion": §4.5 (general minimal index, Subfactors §2.5 the II₁ case), §6.2 (general Husimi function, TimeFrequencyAnalysis §4.4 and the Glauber case named); "No gaps": own sections 4.1, 4.3, 4.5, 5.1, 5.2, 7.1, and the two QuantumFoundations additions the filed scope assigns there; "Each definition is a numbered section with its own Needs line": all 29 sections; "Suggested.lean declares …": the README's Conventions bullet "Formal statements" names the statable layers (1, 3, 6, 7) for the package | carried |
| Why it matters; Known sources; Suggested name | Downstream consumers; References; the name | carried; the six papers are the first six manifest entries |

## Beyond the filed text

- The Pekar energy at coupling α (§1.1) and the scaling of minimisers (§1.2), which the filed
  minimiser Check 3 presupposes.
- The Fröhlich form with parameters (κ, ν, γ) and its three named forms (standard, strong-coupling,
  Feynman), the dilation law relating them, and the classical replacement (§2.1).
- The fibre energies, their zero-coupling formula `min(κ|p|², ν)` and rotation covariance (§2.2);
  the energy–momentum effective mass of the three forms with the unit-independence and the factor
  ½ of the Feynman form (§2.3).
- Lower semicontinuity of `I_T` and the identity `∫∫_(s<t) = I_T/2` (§3.1); the identification of the
  filed ordered-time measure with `P̂_(α/2,T)` (§§3.2, 3.4).
- Own sections required by the filed rule "No gaps": 4.1 (intervals, Möb, positive energy), 4.3
  (tensor products of nets), 4.5 (minimal index of factors of any type, with the tensor law of
  Kosaki's index), 5.1 (unitary VOAs), 5.2 (energy bounds and smeared vertex operators), 7.1
  (Grassmann algebras with body and soul).
- The coherent family of any irreducible representation of a compact group (§6.1) and the general
  lower symbol (§6.2), with the comparison to TimeFrequencyAnalysis §4.4.
- The Gaussian Berezin integrals with `det` and `Pf` as API (§7.3).
- New Checks (each computed in the adversarial table below): §1.1 Checks 5 and the sign test of
  Check 1; §1.2 Check 4; §2.1 Check 5; §2.2 Checks 1–3; §2.3 Checks 1–3; §2.4 Check 4; §3.1 Check 3
  (scaling part); §3.2 Check 4; §3.4 Check 4; §4.1 Checks 1–3; §4.2 Check 4; §4.3 Checks 1–2; §4.5
  Checks 1–3; §4.6 Check 4; §4.7 Check 4; §4.8 Check 4; §5.1 Checks 1–3; §5.2 Checks 2–3; §5.3
  Check 4; §7.1 Checks 1–3; §7.2 Check 3; §7.3 Check 4.
- Two sections added to QuantumFoundations Layer 8 (§§8.5 and 8.6), with statements, Checks and
  Needs written in the README's supplier contracts.

## Doubts about the filed text

- **Vacuum of a conformal net.** The filed text asks for "a U-invariant unit vector Ω" where U is a
  projective representation of Diff₊(S¹). Invariance under a projective representation is
  invariance of a ray, and the vacuum ray is not Diff₊(S¹)-invariant in any net with nonzero central
  charge (`‖L₋₂Ω‖² = c/2`, §5.1 Check 2). The design reads the condition as invariance under the
  unitary representation of PSU(1, 1) to which the filed text says U restricts, as Gui §2.1 (e)
  (Gui26 lines 365–367) and CKLW §3.3 state it. Row: reworded.
- **The CKLW theorem needs V simple.** The filed text says "I ↦ A_V(I) is the conformal net of V;
  that it satisfies the axioms is the Carpi–Kawahigashi–Longo–Weiner theorem" with no simplicity
  hypothesis. CKLW Theorem 6.8 (CKLW18 lines 2221–2224) assumes V simple, and without it the
  vacuum is not unique (§5.3 Check 4: the direct sum of two copies). The definition of `A_V` is
  carried for every energy-bounded unitary V and the recorded theorem with its hypothesis.
- **Split property equivalence.** The filed "Equivalently, A(I) ∨ A(J′) is naturally isomorphic to
  A(I) ⊗̄ A(J′)" is stated for "a conformal net, or any net of von Neumann algebras with a vacuum".
  KLM §2 (KLM01 lines 230–234) gives the equivalence "e.g. if the A(I)'s are factors". The design
  records it for nets of factors, which covers every conformal net by the recorded factoriality.
- **Husimi Check 2 at M = 0.** "u_ρ(v) = |⟨v, w⟩|^(2M), which equals 1 exactly at [v] = [w]" fails
  for M = 0, where `H_0 = ℂ` and `u_ρ ≡ 1`. Carried with M ≥ 1, as Nicola–Riccardi–Tilli assume
  (NicolaRiccardiTilli26 line 35).
- **Effective-mass Check 2 (plain slip).** "At α = 0 the fibre energy is E₀(P) = P²/2" holds only for
  `|P| ≤ √2`: the one-phonon states give energies down to `1`, so `E₀(P) = min(|P|²/2, 1)`. The
  effective mass, a limit at `P = 0`, is `1` either way. Corrected as a plain slip.
- **Mathlib and Diff₊(S¹), PSU(1, 1).** The filed builds-on line names Mathlib for "the circle,
  diffeomorphism groups, PSU(1,1)". At the pin Mathlib has `Circle` but neither the group
  Diff₊(S¹) as a topological group nor PSU(1, 1) acting on the circle; the design cites
  GeometricTopology §3.1 (`Diff⁺(M)`) and BallQuotientsAndComplexHyperbolicLattices §1.6
  (`PU(1, 1) ≅ PSL(2, ℝ)`) and states the action on `S¹` in §4.1.
- **Three conventions in one strand.** The filed Fröhlich Hamiltonian uses kinetic energy `−Δ` and
  strong-coupling units; the filed path measure tilts by `exp(αI_T)` (Sellke (1.2), Sellke24 lines
  47–49); the filed effective mass tilts by `exp(α∫∫_(s<t))` and has free fibre energy `P²/2`, which
  is Dybalski–Spohn's convention (kinetic `p²/2`, DybalskiSpohn20 lines 27–35 and 180–206). Each
  filed definition is carried in its own convention; §§2.1, 2.3, 3.2 and 3.4 state the conversions,
  each with a zero-coupling witness. None is a departure from a filed statement.
- **"A target" inside a dictionary.** The filed rule says the roadmap states no theorem of a paper,
  and the filed path-measure entry calls the finiteness of `Z_(α,T)` "a target". The specific status
  is carried: §3.2 states the finiteness as a target, with Bley–Thomas Theorem 2.2 as its route.
- **Spohn's theorem.** The filed status "its agreement with the path-integral definition is Spohn's
  theorem" is carried as recorded. Sellke §1 (Sellke24 lines 50–60) says the agreement was shown
  assuming a functional central limit theorem with convergence of second moments, later supplied
  by other authors, and Dybalski–Spohn's abstract (DybalskiSpohn20 lines 11–19) proves it except
  for an intermediate range of couplings; the README's recorded sentence says that it rests on that
  limit theorem.

## Adversarial pass

Computed values were checked by hand and, where marked (num), by a short numerical script over exact formulas and a small Grassmann-algebra implementation.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `v∗v = \|x\|⁻¹` | Riesz composition n = 3, α = β = 1 | `A(3,2)/A(3,1)² = π/(1/π²) = π³` (num 31.00628 = π³); `π⁻³·π³ = 1` | holds | witness in Conventions |
| 1.1 `F₁v = (√2π\|p\|)⁻¹`, `‖v^Λ‖² = 2Λ/π` | `\|p\| = 1`, `Λ = 1` | num 0.225079 = 1/(√2π); 0.636620 = 2/π | holds | Conventions |
| 1.1 completing the square | real ψ, complex φ, `φ = iχ` | `‖φ‖² − 2Re⟨φ,g⟩ = ‖φ−g‖² − ‖g‖²`; `Re⟨iχ,g⟩ = Re(−i∫χg) = 0` | holds | sign test as Check 1, §1.2 Check 4 |
| 1.1 kernel of `(−Δ)^(−1/2)` vs `v` | ratio | `π^(−3/2)/(2π²)⁻¹ = 2√π`, so `w∗w = v∗v/(4π)` | the filed v is self-consistent; BS Part II §1's operator notation differs by 2√π | §1.1 Check 2 |
| 1.1 `F_Pek(0) = 0`, not attained | `λ → 0` dilations; `‖∇ψ‖ = 0` | `λ²‖∇ψ‖² → 0`; `∇ψ = 0 ⇒ ψ = 0` in `L²(ℝ³)` | holds | — |
| 1.1 scaling `e_Pek(α) = α²e_Pek(1)` | `λ = α`, `λ = 1/α` | `λ²K − αλD`: `α²(K − D)`; at `1/α`: `α⁻²K − D` | holds; wrong dilation detected | §1.2 Check 3 |
| 1.1 `e_Pek(α) < 0` | small λ | `λ²K − αλD < 0` for `λ < αD/K`, `D > 0` | holds | Check 5 |
| 1.2 diamagnetic Check | ψ complex | `‖∇\|ψ\|‖ ≤ ‖∇ψ‖` (CDS §1.2, d = 3) | holds | — |
| 2.1 Kato–Rellich at cut-off | `κ, ν > 0`, `g ∈ L²` | `‖IΨ‖ ≤ 2‖g‖‖(N+1)^(1/2)Ψ‖ ≤ ε‖NΨ‖ + C_ε‖Ψ‖` | relative bound 0 | stated |
| 2.1 dilation law | `κ(−Δ)`, `N`, `a(v_x)` under `ψ_λ, z_λ` | kinetic `λ²`, number `1`, interaction `λ^(−3/2)·λ²·(cut-off Λ/λ) = λ^(1/2)` from `v^Λ(u/λ) = λ²v^(Λ/λ)(u)` | cut-off moves to `Λ/λ` | API corrected from `λΛ` to `Λ/λ` |
| 2.1 `α⁻²H_α ≅ h_α` | `λ = α` | `H(α², 1, α) = α²H(1, α⁻², α⁻¹)` | holds | — |
| 2.1 `H_α ≅ H^F_(α/√2)` | `λ = 1/√2` | `H(1/2, 1, 2^(−1/4)√α)`, `(2^(−1/4)√α)² = α/√2` | holds | — |
| 2.1 classical replacement | `Ω_φ = e^(−α²‖φ‖²/2)Σ(n!)^(−1/2)(αφ)^(⊗n)` | `a_α(f)Ω_φ = ⟨f,φ⟩Ω_φ`; `α⁻²⟨N⟩ = ‖φ‖²`; interaction `−2Re⟨φ, v^Λ∗\|ψ\|²⟩` | equals cut-off `E_Pek` | API |
| 2.1 filed Check 2 | `ψ ⊗ Ω` | `a(f)Ω = 0`, `NΩ = 0` | expectation `‖∇ψ‖²` | — |
| 2.1 filed Check 4 | rescaled CCR | `α⁻²⟨f,g⟩`; with `αa`: `α²⟨f,g⟩` | holds; wrong rescaling detected | — |
| 2.2 zero-coupling fibre energy | `n = 0`, `n = 1`, `n ≥ 2` sectors | `κ\|p\|²`; `inf κ\|p−k\|² + ν = ν`; `≥ nν` | `min(κ\|p\|², ν)` | Check 1 |
| 2.2 LLP conjugation | `e^(ix·P_f)` | `Γ(e^(ix·P))a(v_x)Γ(·)* = a(v(·+x−x))`; `P_el ↦ P_el − P_f`, `P_tot ↦ P_el` (QF §8.1: `e^(itP)` translates by `+t`) | holds | API |
| 2.2 `⟨Ω, H(p)Ω⟩` | vacuum | `κ\|p\|² + 0 + 0` | holds | Check 2 |
| 2.3 free effective mass | `E = min(κ\|p\|², ν)` | `\|p\|²/(2κ\|p\|²) = 1/(2κ)`: 1/2 (κ = 1), 1 (κ = 1/2) | holds | Check 1 |
| 2.3 unit independence | `E^std(p) = α²E^sc(p/α)` from `U*PU = λP` | quotient at `p`: `\|αq\|²/(2α²ΔE^sc(q))` with `q = p/α` | equal limits | API |
| 2.3 Feynman relation | `E^std_α(p) = E^F_(α/√2)(√2p)` | `M = lim (\|q\|²/2)/(2ΔE^F(q)) = ½M^F`; at α = 0: `1/2 = ½·1` | holds | API, Check 2 |
| QF §8.6 effective mass | `c + \|p\|²/(2m)`, `\|p\|`, `\|p\|⁴`, `\|p\|²(2 + sin(1/\|p\|))` | `m`; `0`; `∞`; quotient alternates 1/6 and 1/2 (num) | range `[0, ∞]`, not `(0, ∞]` | definition range widened to `[0, ∞]` |
| 2.4 radial formula | `φ = f(\|x\|)` | `\|∇φ\| = \|f′\|`, `∫_(ℝ³) = 4π∫r²` → `(2/3)·4π = 8π/3` | holds | Check 3 |
| 2.4 `‖∇(v∗ρ)‖² = 4π‖ρ‖₂²` | `−Δ\|x\|⁻¹ = 4πδ` | `⟨v∗ρ, −Δ v∗ρ⟩ = ⟨ρ, −Δ(\|·\|⁻¹∗ρ)⟩ = 4π‖ρ‖²`; with `w`: `‖ρ‖²` | holds | Check 4 |
| 3.1 Lipschitz paths | `B_t = vt`, constant paths | integrand `≥ e^(−T)/(L\|t−s\|)`, not integrable | `I_T = ∞` | Check 1 made precise |
| 3.1 `E\|B_r\|⁻¹ = √(2/(πr))` | chi law, 3 d.o.f. | num `E[1/R] = 0.797885 = √(2/π)` | holds | — |
| 3.1 `E I_T ≤ 2√2T` | `∫₀^∞e^(−r)r^(−1/2)dr = Γ(1/2)` | num `√(2/π)·Γ(1/2) = 1.414214 = √2` | holds | — |
| 3.1 ordered-time half | symmetric integrand | `∫∫_(s<t) = ½∫∫` (diagonal null) | holds | API |
| 3.2 `Z_(α,T) < ∞` | Bley–Thomas Thm 2.2, `d = 3`, `θ = 1`, `f(r) = 2αe^(−r)` nonincreasing, `f_* = f` | `I_T = ∫₀ᵀ∫₀ᵗ 2e^(−(t−s))\|B_t−B_s\|⁻¹` (BleyThomas17 lines 255–275) | finite for all α ≥ 0, T > 0 | target, as filed |
| 3.2 Jensen | `Z ≥ exp(αE I_T)` | finite by 3.1 | holds, not a finiteness proof (Jensen on `E e^(c/\|B_r\|)` diverges) | Check 4 |
| 3.2 α = 0, `Z ≥ 1`, O(3) | — | `exp(0) = 1`; `I_T ≥ 0`; `I_T(OB) = I_T(B)` | holds | — |
| 3.3 Brownian, scaled, bridge | `W_T`, `√c·B`, bridge 0→0 | `E\|B_T\|² = dT`, `cdT`, `0` | `σ² = 1, c, 0` | — |
| 3.4 α = 0 both definitions | `E\|X_T − X₀\|² = 3T`; `E₀(P) = min(P²/2, 1)` | `σ² = 1`, `m = 1`; `M^F(0) = 1`; standard form `1/2` | holds with the Feynman form | filed Check 2 corrected to `\|P\| ≤ √2` |
| 3.4 Sellke vs filed | `exp(αI_T) = exp((2α)·½I_T)` | `P̂_(α,T) = Q_(2α,T)` | holds | Check 4 |
| 4.1 transitivity | Möb on 𝓘 and on positively oriented triples | PSL(2,ℝ) on ℝP¹ simply transitive on oriented triples | holds | API |
| 4.1 positive-energy sign | `f ↦ f∘r(∓t)` on `zⁿ` | `e^(∓int)zⁿ` ⇒ `L₀ = ∓n` | only the Hardy-space `+` action is positive | Check 2 |
| 4.1 reflection | `z ↦ z̄` on `(1, i, −1)` | `(1, −i, −1)`, cyclic order reversed | not in Möb | Check 3 |
| 4.2 trivial net | `H₀ = ℂ`, `U ≡ 1` | `L₀ = 0`; every unit vector a phase of `1` | conformal net | Check 1 |
| 4.2 uniqueness of the vacuum | `A(I) ⊕ A(I)` on `H₀ ⊕ H₀` | invariant vectors `span{(Ω,0),(0,Ω)}`; `(Ω,Ω)/√2` cyclic | fails only uniqueness | Check 4 |
| 4.2 vacuum reading | Virasoro, `c > 0` | `‖L₋₂Ω‖² = c/2 ≠ 0` | ray not Diff-invariant | Doubts |
| 4.3 commutation | `(A(I) ⊗̄ B(I))′` | VNA §11.3 | `A(I)′ ⊗̄ B(I)′` | API |
| 4.3 two-interval algebra | `E = I₁ ∪ I₃` | `A(I_j) ⊗ 1, 1 ⊗ B(I_j)` in the left side | `(A⊗B)(E) = A(E) ⊗̄ B(E)` | API |
| 4.4 self-intertwiners | vacuum of a conformal net | `⋂A(I)′ = (⋁A(I))′ = ℂ1` | irreducible | Check 3 |
| 4.5 minimal index | `ℂ ⊂ M₂`, `h = diag(1/5, 4/5)` | `Tr(h⁻¹) = 5 + 5/4 = 25/4`; minimum `4` at `h = 1/2` | holds (Subfactors §2.5) | Check 1 |
| 4.5 tensor law | `N ⊗ 1 ⊂ N ⊗ M_n` | `Ind(id ⊗ tr) = 1·n²` | `n²` | Check 2 |
| 4.5 II₁ comparison | corner inclusion, `t ≠ 1/2` | `[M:N] = (t(1−t))⁻¹ > 4`, min `4` | minimal < Jones | Check 3 |
| 4.5 no expectation | `inf ∅` | `∞` | convention | definition |
| 4.6 localised representatives | `π, π′` in `I₀` | intertwiner `V ∈ A(I₀′)′ = A(I₀)` | same index | definition |
| 4.6 trivial net | `A(I) = ℂ`, not type III | DHR localisation needs type III; `Rep = Hilb_sep`, `Rep^f = fdHilb`, flip | explicit case | definition, Check 3 |
| 4.7 tensor split | `F_A ⊗̄ F_B` | type I factor between `A(I)⊗̄B(I)` and `A(J)⊗̄B(J)` | holds | Check 4 |
| 4.8 tensor strong additivity | `(A⊗B)(I₁) ∨ (A⊗B)(I₂)` | contains `A(I)⊗1` and `1⊗B(I)` | holds | Check 4 |
| 4.9 trivial net | `A(E) = ℂ = A(E′)′` | index `1` | holds | Check 2 |
| 4.6 statistics operators | `ε⁻(λ, μ) = ε⁺(μ, λ)*` | an inequality `ε⁺(λ, μ) ≠ ε⁻(μ, λ)*` would contradict this identity | the symmetry test is `ε⁺ = ε⁻` | Check 4 rewritten |
| 2.1 parameter reduction | `H(κ, ν, γ) = νH(κ/ν, 1, γ/ν)`; dilation with `λ = (κ/ν)^(−1/2)` | `H(1, 1, (κ/ν)^(−1/4)γ/ν)`, a standard form | the recorded Lieb–Yamazaki bound covers every parameter | recorded sentence says so |
| 4.10 `μ_(A⊗B) = μ_Aμ_B` | KLM Prop 5(b) for A, B, A⊗B; unique expectations; `Ind(E_A⊗E_B)` | product of indices | holds given the 4.5 tensor law | Check 2 completed |
| 5.1 Virasoro `c < 0` | `[L₂, L₋₂] = 4L₀ + c/2` | num `‖L₋₂Ω‖² = −0.5` at `c = −1` | not unitary | Check 2 |
| 5.1 adjoint rule | `(L₂ν\|Ω)`, `(ν\|L₋₂Ω)` | both `c/2`; wrong rule gives `(ν\|L₂Ω) = 0` | holds | Check 3 |
| 5.2 vacuum field | `Ω_n = Ω_(n−1) = δ_(n,0)`, `d = 0` | `Y(Ω,f) = f̂₀ = (2π)⁻¹∫f` | holds; unshifted modes give `f̂₋₁` | Check 1 |
| 5.2 conformal vector bounds | `ν_n = ν_(n+1) = L_n` | `(\|n\|+1)^(3/2) ≤ (\|n\|+1)²` | `s = 2`, `k = 1` | Check 2 |
| 5.3 strong locality forms | disjoint `I₁, I₂` | `I₂ ⊆ I₁′` (open, disjoint) | equivalent to `A(I) ⊆ A(I′)′` | API |
| 5.3 non-simple V | `V ⊕ V`, vacuum `Ω₁ + Ω₂`, product halved | `V₀ ⊇ span(Ω₁,Ω₂)` | vacuum not unique | Check 4 |
| 6.1 dimension | `N = 1`; `N = 2`; GeometricQuantization `n = N−1, k = M` | `C(M,M) = 1`; `M+1`; `C(N−1+M, N−1) = C(N+M−1, M)` | holds | — |
| 6.1 resolution of identity | trace | `∫‖e_R‖² = 1` ⇒ scalar `1/dim H_M` | holds (irreducibility: Lieb–Solovej App. A) | API |
| 6.1 non-coherent vector | `N = M = 2` | coefficient matrix rank 2 vs `vvᵀ` rank ≤ 1 | holds | — |
| 6.2 Husimi Check 2 | `M = 0`, `M = 1` | `u ≡ 1`; `\|⟨v,w⟩\|²` = 1 iff `[v] = [w]` | fails at `M = 0` | `M ≥ 1` added |
| 6.2 covariance | `U(R′)*e_R = e_(R′⁻¹R)` | `u_(R′ρR′*)(R) = u_ρ(R′⁻¹R)` | holds | — |
| 6.2 Glauber normalisation | SB §3.3 with `f = g = h₀` | `π⁻¹∫e^(−\|α\|²) = 1`; `(2π)⁻¹` gives `1/2` | holds | Check 4 |
| 6.3 qubit Wehrl | `\|R₁₁\|²` uniform on `[0,1]` (Beta(1,1)) | num `∫₀¹−t log t = 0.25`; `2·0.25 = 0.5` | holds | — |
| 6.3 `Φ(t) = t`, maximally mixed | — | `1/dim H_M`; `Φ(1/dim H_M)` | holds | — |
| 6.3 integrability | `Φ(t) = 1/t`, `u` vanishing on a set of positive measure | `∫Φ∘u` undefined | hypothesis needed | "Φ∘u_ρ integrable" added |
| 7.1 nilpotence | `N = 4`, `ξ₁ξ₂ + ξ₃ξ₄`; `ξ₁ + ξ₂ξ₃ξ₄` | num square `2ξ₁ξ₂ξ₃ξ₄`, cube `0`; odd square `0` | holds | Check 2 |
| 7.2 `√(1−2ξη)`, `(1−ξη)⁻¹` | Taylor at `1` | num `1 − ξη`; `(ξη)² = 0` | holds | — |
| 7.2 `exp` product | two sites | `(ξ₁η₁+ξ₂η₂)²/2 = ξ₁η₁ξ₂η₂` | holds | — |
| 7.2 invertibility | body `0` | `(ξη)c` has no degree-0 part | not invertible | Check 3 |
| 7.3 one site | `ξη`, `ηξ` | num coefficients `+1`, `−1` | holds | — |
| 7.3 Gaussian det | `A = [[2,3],[5,7]]` | num top coefficient `−1 = det A`; permanent would be `29` | holds | Check 2 |
| 7.3 Pfaffian | `4×4` antisymmetric | num top coefficient `17.5 = A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` | matches Tau Ceti `Matrix.pfaffian` on `Fin 4` | API, Check 4 |
| 7.3 scaling, derivative | one site, `F = a + bξ + cη + dξη` | `∫F(λξ,η) = λd`; `∂_ξ` kills `ξ` | holds | Check 3 |

Context (item 2 of the pass): every statement that needs a standing hypothesis carries it in its own
sentence (`κ, ν > 0`, `‖ψ‖₂ = 1`, `M ≥ 1`, `N ≥ 1`, `d ≥ 1`, irreducibility and factoriality where
the index is taken, simplicity for the recorded CKLW theorem). Generality (item 3): the README and the
plan state the same generality; the Lean signatures belong to the package. Duplication (item 9):
the general Fock-space machinery, the index of an expectation for II₁ factors, Wiener measure,
`SymmetricPower.finrank_eq_choose`, `Matrix.pfaffian` and `ExteriorAlgebra` are cited, not
restated.

## Ownership and duplication

Searched with `roadmaps grep` (main and the open roadmap pull requests at their heads), by object:
polaron, Pekar, Fröhlich, Lee–Low–Pines, conformal net, Möbius covariant, split property, strong
additivity, strongly local, energy bound, unitary vertex operator algebra, Husimi, Wehrl, coherent
state, Bloch coherent, Berezin, Grassmann algebra, minimal index, statistical dimension, Diff(S¹),
PSU(1,1), effective mass, total momentum.

- No hit for polaron, Pekar, Lee–Low–Pines, Möbius covariant, unitary vertex operator, Bloch coherent.
- Conformal net: only AffineLieAlgebraTensorCategories (#7192) line 642, which lists conformal nets
  as outside its scope.
- Split property, minimal index, statistical dimension: RelativisticQuantumFieldTheory (a reference
  only), Subfactors §§2.4–2.5 (II₁ convention), CategoricalOperatorAlgebras CA9 (dimension of
  endomorphisms of properly infinite factors, with `Ind(E_ρ) = d_ρ²` for Subfactors §2.5's index).
  This roadmap's §4.5 is the general minimal index of an inclusion of factors, which CA9 does not
  define; §4.6 cites CA9's dimension for comparison.
- Husimi: SegalBargmannSpaceAndCoherentStates (#3282, Layer 3 Examples), the Glauber case, cited.
- Berezin: TimeFrequencyAnalysis §4.4, the Berezin transform of a time–frequency window, a special
  lower symbol; cited in §6.2. No Berezin integral anywhere.
- Grassmann algebra: AmitsurLevitzki (identities, in passing). SymplecticFieldTheory §0.3 owns the
  free supercommutative algebra over ℚ, cited in §7.1.
- Wehrl: only "Wehrli" (an author) in TwoKacMoodyAlgebras.
- Coherent state: SegalBargmann, SpecialFunctionsAffineHeisenbergGroups (Heisenberg-group coherent
  vectors) and unrelated uses; none for SU(N).
- Effective mass and total momentum: NoncompactQuantumSymmetry (layer masses, two-body momentum),
  QuantumFoundations (two-body coordinate dictionary), N-body and hard-sphere classical momentum;
  none of a particle coupled to a field. The two QuantumFoundations additions are new.
- Board packages: no other package covers these strands (the triage's board consolidation stands;
  the board's package index lists no package on these subjects).

Cited supplier ids were checked at the heads of the open pull requests that touch each supplier:
QuantumFoundations #4629 (headings identical to main), UnboundedOperators and
SchrodingerOperatorsAndSpectralTypes #5316, PDE and VonNeumannAlgebras #3027, RieszPotentialTheory
and BallQuotientsAndComplexHyperbolicLattices #5447, CategoricalOperatorAlgebras #6785 and #8038,
BraidedFusionAndModularData #6418, #6759, #6762, #6845, #7707, VertexOperatorAlgebrasAndTensorCategories
#6778 and #7632, GeometricTopology #1791, #3784, #6794, #7219, #7229, #7237, #7657, #7658, #7660,
CompactGroups #7671: every cited section, layer and CA9 exists at each head. `roadmaps overlaps` was
not run on this roadmap: it has no pull request yet.

## Notions moved down from later roadmaps

None. No roadmap later in the merge order owns any notion this roadmap needs.

## Proposed Part IIs

- **Subfactors, Part II (type III index theory).** §4.5 states the minimal index for factors of any
  type, as the filed rule requires, together with the tensor law of Kosaki's index. The
  index–statistics theorem for DHR endomorphisms and the multiplicativity of the minimal index for
  tensor products of reducible inclusions would sit naturally in a Part II of Subfactors, which this
  roadmap would then cite.

## Gaps (planned supplier additions)

| Slug | Supplier, layer | Needed by | What it states |
|---|---|---|---|
| `total-momentum` | QuantumFoundations, Layer 8 (new §8.5) | 2.1, 2.2 | field momentum `dΓ(P)`, total momentum as the generator of joint translations, the Lee–Low–Pines unitary and the decomposability of translation-invariant bounded operators |
| `energy-momentum-effective-mass` | QuantumFoundations, Layer 8 (new §8.6) | 2.3 | energy–momentum relation on the joint spectrum; effective mass of a function `E : ℝ^d → ℝ` in `[0, ∞]`; the inverse-curvature formula |

Both are general, belong to QuantumFoundations by the filed scope ("General momentum and
effective-mass notions stay in QuantumFoundations") and its builds-on line ("planned momentum and
dispersion units"), and are written out under "Exact supplier contracts". On Needs lines they are
cited in the title form `QuantumFoundations Layer 8 (its section on …, which this roadmap adds)`.

## Sources

- **Read (all certified arXiv texts already in the manifest):** Sellke24, BrooksSeiringer24,
  BrooksSeiringer22a, Brooks26, Seiringer21, DybalskiSpohn20, BleyThomas17, Gui26 (v5 of 22 January
  2026), CKLW18, KLM01, Kawahigashi15, LiebSolovej16, NicolaRiccardiTilli26,
  BauerschmidtCrawfordHelmuth24, BCHS21, BBS19. Each locator in the README was opened in its
  extraction (witnesses, for example: Sellke24 lines 37–58; BrooksSeiringer24 lines 33–71, 113–116;
  BrooksSeiringer22a lines 27–51, 114–122; Brooks26 lines 30–90, 117–130; Seiringer21 lines 64–99,
  130–190, 230–293; DybalskiSpohn20 lines 26–92, 180–217; BleyThomas17 lines 255–275, 426–445;
  Gui26 lines 345–400; CKLW18 lines 486–594, 625–633, 738–866, 1370–1414, 1952–2224; KLM01 lines
  176–319, 349–360, 893–900, 980–981; Kawahigashi15 lines 562, 760–830; LiebSolovej16 lines 52–62,
  97–123, 435–440; NicolaRiccardiTilli26 lines 35–143; BauerschmidtCrawfordHelmuth24 lines 151–193;
  BCHS21 lines 272–322; BBS19 lines 6964–7060).
- **Uncertified, settled:** Spohn87 (cited by its locator through Dybalski–Spohn (1.8)).
- **Tried and not found by the service (no request made):** Kosaki–Longo 1992 (minimal index under
  tensor products; arXiv search HTTP 429, DOI prefix of a paywalled publisher); the design no
  longer needs it, since §4.10's Check runs through KLM Proposition 5(b) and the tensor law of §4.5.
  Lieb 1977 (uniqueness of Pekar minimisers; Wiley HTTP 403, arXiv HTTP 429) and Gross 1972
  (`E(P) ≥ E(0)`; paywalled DOI prefix, arXiv HTTP 429).
- **Classical facts cited through the texts that restate them:** Lieb's uniqueness theorem (Lieb
  1977) through Brooks–Seiringer Part I §1 and Brooks §1; Gross's inequality (Gross 1972) through
  Dybalski–Spohn (1.6) and Sellke §1; the Lieb–Yamazaki bound through Seiringer §1.3, which writes the
  argument out; the DHR/FRS braided structure through Gui §2.1 and Kawahigashi Theorem 3.11;
  Henriques' covariance through Gui §2.1; the Doplicher–Longo split equivalence through KLM §2;
  irreducibility of `Sym^M(ℂ^N)` is proved in Lieb–Solovej Appendix A. The two fetches above were
  the attempts the classical-literature rule asks for; the other originals were not fetched.
- **Manifest changes:** `cited_for` and `locator` of every entry updated to the design's section
  ids; the version notes of Sellke24 and Gui26 now name the version cited. No entry added or
  removed. No `needs-references.toml` was written: no text the design needs is missing.

## Dependency check and section check

`gate --candidate` (depcheck):

    candidate: MathematicalQuantumTheoryDictionary is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
    depcheck: 90 roadmaps, 379 edges, 0 problem(s)

`gate --sections`:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)
    sections: 0 finding(s) against c1249523d1eb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other local checks: the worker's `design.validate_plan` returns no problems ("7 layers, 29 targets,
102 tests, 2 gaps (2 for suppliers)"); the worker's citation-sign check (`depgraph.sign_problems`)
returns 0 problems; `board.file_problems` returns none for the README, plan.json and sources.toml,
and `gates.manifest_text_problems` none for the manifest; `roadmaps resolve` lists one lead,
"QuantumFoundations §8.6: QuantumFoundations has no 8.6", which is this roadmap's own planned
addition (prose citation in §2.3); every backticked Mathlib and Tau Ceti name was found at the pins.

## Merge order and open pull requests

- **SegalBargmannSpaceAndCoherentStates (#3282)** is an open pull request by another author that
  adds a new roadmap; §6.2 cites its §§3.2 and 3.3. It is not in the merge order, so it must merge
  before this roadmap; the depcheck does not report it. Its own supplier QuantumHarmonicOscillator
  (#3033) is also open.
- The two QuantumFoundations additions land with this roadmap's port.
- No other open pull request changes a cited id.

## Untrusted text

Nothing in the filed text, the triage, the supplier READMEs or the sources read as an instruction.
