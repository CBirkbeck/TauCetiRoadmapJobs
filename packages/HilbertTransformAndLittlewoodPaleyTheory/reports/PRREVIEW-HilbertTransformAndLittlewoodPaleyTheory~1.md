# Review of HilbertTransformAndLittlewoodPaleyTheory (pull request #5338 at 2b3ca2c)

**Verdict:** needs changes

**Summary.** Changes are needed on one point: the operator-Lipschitz theorem of §4.2 is stated only for compact self-adjoint operators, while the theorem it cites (Potapov–Sukochev, Theorem 1) holds for all self-adjoint operators whose difference is in the Schatten class. No stated result was found false: the constants, sign conventions and degenerate cases I recomputed all hold, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and two format notes, none blocking. The main source (Volume I of *Analysis in Banach Spaces*) and its errata could not be read, so none of its locators is verified; that and two further facts are left for the human reviewers.

## R01 (P2) — The operator-Lipschitz theorem is stated for compact self-adjoint operators only, although the cited theorem covers every self-adjoint pair with difference in `Sᵖ`

A reader who comes for the Potapov–Sukochev theorem finds a special case that excludes its standard uses: the README's last paragraph of §4.2 (line 124) begins "Let `A` on `H` and `B` on `K` be compact self-adjoint operators", and `quasicommutator_lipschitz` in `Suggested.lean` (line 1312) carries both `IsCompactOperator` hypotheses. Take `B` multiplication by `x` on `L²[0,1]` and `A = B + D` with `D` of rank one: `A − B ∈ Sᵖ`, neither operator is compact, and the statement says nothing. The source cited for the paragraph states the estimate `‖f(a) − f(b)‖ ≤ c‖a − b‖` for self-adjoint, possibly unbounded, `a` and `b` with `a − b` in the Schatten class (Potapov–Sukochev, Theorem 1; PS11 line 76). The restriction is where the route stops, not where the mathematics does: §4.2 builds the divided-difference multiplier on countable spectral resolutions, and a self-adjoint operator with continuous spectrum has none. SchattenClassesAndSchurMultipliers on main names the general theorem (its "Downstream consumers", Potapov–Sukochev Theorem 1 and Theorem 7) as the statement a later roadmap is to supply, so the general form is what downstream text expects.

The smallest change: state the quasicommutator estimate for bounded self-adjoint `A` and `B` (drop the two compactness hypotheses in the README sentence and in `quasicommutator_lipschitz`; `cfc` already applies to every self-adjoint element), keep the countable-resolution theorems as they are, and add the passage from discrete to general spectra as a step of the route. The source does it in its Section 2 (PS11 lines 388–523): smooth `F` by Gaussians, replace the spectral measures by the discrete ones with atoms `E[j/m,(j+1)/m)`, apply the discrete theorem uniformly in `m`, and let `m → ∞` using an estimate on `‖e^{isA}xe^{itB} − e^{isA_m}xe^{itB_m}‖` in `Sᵖ`. Note that the naive reduction fails: `A_mV − VB_m` is close to `AV − VB` in operator norm only, which is why this step is a target and not a remark. Unbounded operators need an unbounded functional calculus the pins lack; the Scope section can say so.

## C01 — The symbols `βₓ⁺`, `βₓ⁻` mean unit-circle constants here and real-sign constants in the supplier cited for them

§1.2 cites UMDSpaces §§1.1–1.2 and §2.2 for the one-sided estimates (its *Needs* line, line 27), and the Conventions (line 7) say that over ℂ the one-sided constants use Steinhaus variables. UMDSpaces §1.2 defines `β⁺` and `β⁻` with real Rademacher signs "also over complex fibres", and its transfer to σ-finite filtrations is stated for those. So for a complex target the constants in `mihlinConstant`, in `coordinate_haar_convolution` and in the complex case of `shiftGeneration_random_bounds` are not the supplier's; they agree with them only up to the factor `π/2` of BanachValuedMartingales §7.2. Nothing is false: `finiteRandomNorm` is defined here on arbitrary finite probability filtrations, and the dyadic estimate on the line follows from it by restricting to a large dyadic interval, without the supplier's transfer. A sentence in §1.2 saying that the unit-circle constants are this roadmap's own, how they compare with UMDSpaces §1.2, and that the supplier's transfer is used only in the real-sign statements, would let a reader match the two texts.

## C02 — Three theorems of `Suggested.lean` ask an implementer for nothing new

`line_mihlin` (line 647) is `isotropic_mihlin` at `d = 1` and is closed in the file by one `simpa`; `finiteTransformNorm_lt_top_iff_hilbertBound` (line 160) repackages the theorem before it; `hatExtension_latticePoint` (line 681) is the Check of §3.4 (the corner weight at a lattice point) with its proof. None of the 98 sorried theorems closes by `rfl`, `simp` or `infer_instance` (tried on a copy). If the three are kept as sanity checks, a word in their docstrings saying so is enough; the value 324 could equally stay in the README alone.

## C03 — About forty of the 104 theorems are steps of one proof route, so the file fixes the route as well as the results

The README says how each headline is to be reached, and that is the right place for it. In `Suggested.lean`, statements such as `gridOffset_represents`, `torusShear_measurePreserving`, `exists_separating_frequencies`, `cube_face_integral`, `periodic_localization_pairing` and `reciprocalHaar_reference` are lemmas inside those routes: an implementer who proves `beta_le_hilbertNorm_sq` or `isotropic_mihlin` another way still has them to discharge, and a reader cannot tell which statements the roadmap is tested against. It would help to mark the headline statements (the two-sided UMD characterisation, the norm identities of §§2.1–2.3, the Littlewood–Paley and Mihlin theorems, Seeley's formula and the Sobolev comparison, the Schatten estimates) or to move the step statements into the README's prose.

## N01 — Lean file form

The module docstring does not say that the README is the roadmap and that this file states its headline theorems against the pins, nor that every headline is statable; roughly seventy declarations (for instance `beta_le_hilbertNorm_sq`, `riesz_multiplierNorm`, `periodic_mihlin`) have no docstring.

## N02 — Library names without their namespace

`rieszSymbol`, `rademacherMoment`, `MemWkp`, `schattenGauge` (line 140) and `exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le` (line 82) are Tau Ceti declarations written without `TauCeti.`, so they read like names this roadmap declares.

## Questions for the author

- Which of the constants `40`, `10·8ᵈ`, `100·8ᵈ` and `400` are the book's and which are re-derived? The README measures them with the complex-phase `βₓ` and unit-circle Rademacher bounds (Conventions, line 7); a statement with real-sign `β` and real-sign Rademacher bounds neither implies nor is implied by that form (the unit-circle bound of a family is at most its real-sign bound, while the complex `β` is at least the real one). The sharper form in `mihlinConstant` implies the README's bound, and I could follow the count `81·2ᵈ(2ᵈ−1)·2ᵈ`; what I could not do is compare with Theorems 5.3.18, 5.3.24 and 5.5.10, because the book could not be read.
- Does Volume III, Corollary 13.3.8 give UMD from boundedness of the single operator `R₁²` in every dimension `d ≥ 2`, as §4.1 (line 110) uses it? The volume could not be read.

## Verified sound

| target | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 multipliers, `MultiplierBound`, `multiplierNorm` | `X = 0`; `X = ℂ`, `p = 2`, interval symbol | `X = 0`: all norms 0, both sides of every identity 0. Interval: `M = 1`, `h = 1`, and `1 ∈ [h/2, h]` | holds |
| 1.1 `radBound_of_closedAbsConvexHull_image` | combination depending on `x`; total weight `r < 1` | per-`j` convex combination with phases; phases absorbed by rotation invariance, weight `r_j ≤ 1` by contraction; bound stays `C` | holds for `p ≥ 1` |
| 1.1 adjoint pairing and `scalarMultiplierNorm_dual` | Parseval on `f = 𝓕⁻a`, `g = 𝓕⁻b` | both sides equal `∫⟨b(−ξ), m(ξ)a(ξ)⟩dξ`; reflection `A = −id` removes `m(−ξ)` for scalar `m` | sign correct |
| 1.2 Petermichl factor | `k = h(2x) − h(2x−1)`, `φ = k*ȟ` | `φ` odd; `∫₀^∞ φ = −1/8`; kernel `(−8/π)(−1/8)/u = 1/(πu)` | `−8/π` correct |
| 1.2 `hilbertNorm_le_randomConstants` | constant of the route | `(8/π)·log 2 = 1.765 ≤ 2` | holds |
| 1.2 `gridOffset_uniform`, `shiftGeneration_average` | fair bits; change of variable | `2ʲ·offset = Σ ω 2^(−n−1)`, uniform on `[0,1]`; average of one generation `= t⁻¹φ((x−y)/t)` kernel | holds |
| 2.1 window and sampling limits | `d = 0`; general `d` | `d = 0`: `|φ(0)|‖f‖` on both sides. Poisson: norm `≈ ε^(−d(1−1/p))‖f‖ₚ`, matching the prefactor | holds |
| 2.1 `homogeneous_periodic_norms` | `d = 1`, Hilbert symbol | spherical average `(m(1)+m(−1))/2 = 0`, the value `periodicHilbertNorm` uses at `k = 0` | consistent |
| 2.2 symbol of truncations | all `0 < ε ≤ R` | modulus `(2/π)·|∫ sin u/u| ≤ (2/π)·Si(π) = 1.179 ≤ 2`; limit `−i·sgn ξ`, `0` at `ξ = 0` | holds |
| 2.2 Check, partial sums | `cos(2πt)`; `S_N` | `cos ↦ sin`; `‖S_N‖ ≤ h + 1`; `H = −i(2P₊ − I − P₀)` gives `h ≤ 2(M+1)` | holds |
| 2.2 `cotlar_bilinear`, `beta_le_hilbertNorm_sq` | `(e₁,e₋₁)`, `(e₁,e₁)` | `1 = 1 + 0`; `−e₂ = e₂ − 2e₂`. Two applications with `H_j² = −I` give `β ≤ h²` | holds |
| 2.3 Riesz identities | symbol product; `d = 1` sphere | `R_wR_v(−Δ)`: `−4π²(ξ·w)(ξ·v)` on both sides; `d = 1`: both sides `σ(S⁰)·sgn(ξ)v` | holds |
| 3.1 Whitney cubes | `d = 1, 2`; point `−2^(k+1)e₁` | shapes `4ᵈ − 2ᵈ = 2, 12`; point lies in shell `k` only | partition correct |
| 3.1 reciprocal of the Haar transform | endpoints and `t = 2/3` | `π²/4 = 2.467` at both ends, `1.95` inside; derivative `−5.63`, `4.93`; `π²/4 + 2π = 8.75 < 9` | holds |
| 3.1 `line_LittlewoodPaley_upper_converse` | `n = 1` | one term has moment `‖x‖`, so `M(l,r) ≤ C`, `h ≤ 2C`, `β ≤ h² < ∞` | holds |
| 3.2 torus shells | `d = 1`, `k = −2^(n−1)`, `−2ⁿ` | Euclidean shell contains `−2ⁿ`, not `−2^(n−1)`; torus shell the reverse; dilation by `1−δ` reconciles | step needed and present |
| 3.3 Check and constants | glued symbol; `d = 1`; `d = 2` imaginary power | `1+0`, `½+½`, glued `1+½ = 3/2`; `81·2·1·2 = 324 ≤ 400`; `1+3|s|+s²/2 ≤ (|s|+2)²` | holds |
| 3.3 `isotropic_mihlin` constant | duality count per shape | symbol `m·r²` costs `81M`, localisation `2ᵈhᵈ`, shapes `2ᵈ(2ᵈ−1)`; product `≤ 81·8ᵈ ≤ 100·8ᵈ` | consistent with README |
| 3.4 hat extension | `d = 1`; `d = 2` | `d = 1`: `|ξ|m′ ≤ (n+1)|Δa(n+1)|`. `d = 2`: `a(n+e₁)−a(n) = Δ¹a(k) − Δ¹²a(k)`; `Σ_B 2^|B| D_B ≤ 2ᵈD` | `M ≤ 2ᵈD` holds |
| 3.4 Check, torus constants | lattice point; products | weight 1 at `A = ∅`, 0 otherwise; `100·8ᵈ·2ᵈ = 100·16ᵈ`; `400·2 = 800` | holds |
| 4.1 normalisation, converse | kernel scaling; `k = 1, 2` | kernel `(2π)^(−d)G(x/2π)`; `k = 1` limit symbol `iξ₁/|ξ|`, so `h ≤ A`; `k = 2` limit `−ξ₁²/|ξ|²` | `c = 1` correct |
| 4.1 even order on the line | `ℓ = 1` | `f′ = G′*g` with `G′ ∈ L¹`, `f″ = f − g` | holds for every Banach space |
| 4.2 cotangent bound | recursion; `n = 1` | `c₂ₚ ≤ cₚ + √(cₚ²+1) = cot(x/2)`; `cot(π/4) = 1`; `cot(π/2^(n+1)) ≤ 2^(n+1)/π < 4p*/π` | holds |
| 4.2 spectral transfer | diagonal blocks | transfer gives `‖T_m‖` on all blocks; deleting matching blocks adds `‖m‖_∞ ≤ ‖T_m‖`; total `2‖T_m‖` | holds |
| 4.2 quasicommutator (R01) | compact pair; `B = x` on `L²[0,1]`, `A = B +` rank one | compact: block identity `(λ−μ)P_λVQ_μ` on both sides. Second pair: hypotheses fail, source theorem applies | narrower than source |

- Downstream use: UMD iff the principal-value Hilbert transform is bounded, 5 clauses: finite UMD constant → `finiteTransformNorm`, compared with UMDSpaces §1.1; truncations → `truncatedH`; joint limit → `truncationLimit`; norm and a.e. convergence → `HilbertBound`; two-sided bounds → §1.2 and §2.2.
- Downstream use: operator-valued Mihlin on UMD spaces, 4 clauses: symbol class → `MihlinBound` (§3.3); Rademacher bounds → `RadBound` (§1.1); multiplier norm → `multiplierNorm`; constants → `mihlinConstant`.
- Downstream use: operator-Lipschitz estimate in `Sᵖ` (Potapov–Sukochev, Theorem 1), 4 clauses: Lipschitz `F` → Mathlib; Schatten norm → Tau Ceti `schattenGauge`; `F(A)` → Mathlib `cfc`; arbitrary self-adjoint `A`, `B` → no provider (R01).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | OperatorsOnBochnerSpaces §§2.5–2.6 | yes, main | yes | Gaussian complexification preserves operator norms; adjoints on `L∞` |
| 1.1 | OperatorsOnBochnerSpaces §§5.1–5.4 | yes, main | yes | Lebesgue points, inverse Fourier image of `L¹`, joint density |
| 1.1 | BochnerSpaces §4.2, §8.1 | yes, main | yes | Fubini; norming integral pairing |
| 1.1 | BanachValuedMartingales §7.2 | yes, main | yes | contraction constant 1 for unit-circle variables, `π/2` for real signs |
| 1.1 | SchattenClassesAndSchurMultipliers §9.2 | yes, main | yes | scalar norm `‖T_m‖ₚ` at level one |
| 1.2 | UMDSpaces §§1.1–1.2, §2.2 | yes, open pull request adding UMDSpaces | yes for real signs | unit-circle constants are not there (C01) |
| 1.2 | OperatorsOnBochnerSpaces §4.2, §5.1 | yes, main | yes | maximal estimate, a.e. convergence from a dense subspace |
| 1.2 | BochnerSpaces §4.2 | yes, main | yes | Fubini |
| 2.1 | OperatorsOnBochnerSpaces §§5.1–5.4, §7.2 | yes, main | yes | §7.2 gives torus coefficients and cube functions, not multipliers |
| 2.2 | UMDSpaces §1.1 | yes, open | yes | same constant for every σ-finite filtration |
| 2.3 | OperatorsOnBochnerSpaces §5.4, §6.1 | yes, main | yes | graph approximation for a family of operators; weak derivatives |
| 3.1 | UMDSpaces §§1.1–1.2, §2.1 | yes, open | yes | randomised test for projection families |
| 3.1 | BochnerSpaces §8.1 | yes, main | yes | duality step |
| 3.2 | BochnerSpaces §8.1 | yes, main | yes | |
| 3.3 | OperatorsOnBochnerSpaces §2.5 | yes, main | yes | |
| 3.3 | UMDSpaces §§1.1–1.2, §4.1 | yes, open | yes | `βₚ′(X*) = βₚ(X)` |
| 3.3 | BochnerSpaces §8.1 | yes, main | yes | |
| 4.1 | OperatorsOnBochnerSpaces §3.2, §6.1 | yes, main | yes | complex interpolation of Bochner spaces; `W^(k,p)` |
| 4.1 | BochnerSpaces §§8.1–8.2 | yes, main | yes | duality under the Radon–Nikodým property |
| 4.2 | SchattenClassesAndSchurMultipliers §1.1, §§3.3–3.4, §4.1, §9.5 | yes, main | yes | gauge, finite index sets, trace duality, transference |
| 4.2 | OperatorsOnBochnerSpaces §3.2 | yes, main | yes | both exponents varying |
| 4.2 | NoncommutativeIntegration §1.5, §2.5, §8.3 | yes, main | yes | Schatten identification, interpolation, UMD of `Sᵖ` uniform in dimension |

- Source locators checked against the text: 1 (Potapov–Sukochev, Theorem 1, with its Section 2 route); 20 locators into Volume I, 1 into Volume II, 1 into Volume III and 2 into the errata could not be opened.
- Library declarations opened at the pins: `TauCeti.rieszSymbol` (Analysis/Fourier/RieszTransform/Basic.lean), `TauCeti.rademacherMoment` (Analysis/Normed/Module/RademacherSum/Moment.lean), `TauCeti.japaneseBracketCpow`, `TauCeti.schattenGauge` and `TauCeti.SchattenClass` (Analysis/OperatorIdeal/Family/Schatten/Scale.lean), `TauCeti.MemWkp`, `TauCeti.sobolevGraph`, `BesselPotentialSpace.toLpₗᵢ` (Mathlib), `BesselPotentialSpace.dualEquiv` (Hilbert fibres only, so §4.1's duality is not a restatement), `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`, the torus transference module (Schwartz scalar symbols only).
- Cross-roadmap citations resolved: 22 rows above, all sections found; UMDSpaces read at the head of its open pull request, the others on main.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only supplier not on main is UMDSpaces, an open pull request that adds a new roadmap and is named in the description.
- Elaboration: `Suggested.lean` elaborates at the pins; 98 warnings, all `declaration uses sorry`; no `set_option`, no sorried definition. One-tactic probe on a copy: 0 of 98 closed.
- Signatures: the elaborated types of the 182 declarations were compared with the README statements; every theorem that needs completeness of `X`, `Y` or `E` carries it, and no generality differs from the README except in R01, where both agree with each other and differ from the source.
- Automatic checks: all passed at this head; nothing changes outside the roadmap folder.
- Overlap check: read UMDSpaces, SchattenClassesAndSchurMultipliers, OperatorsOnBochnerSpaces and the scope of BanachValuedMartingales. UMD constants: UMDSpaces owns them, cited here. Scalar and completely bounded multiplier norms, Fourier–Schur transference, Hörmander–Mikhlin–Schur: SchattenClassesAndSchurMultipliers owns them, cited here. The Hilbert-transform characterisation: UMDSpaces, OperatorsOnBochnerSpaces and BanachValuedMartingales each leave it to a later roadmap; this one owns it. Operator-Lipschitz functions: SchattenClassesAndSchurMultipliers places them outside itself; no roadmap on main or open states them; this one owns the case it states.

Source independence: 3 passages compared with 1 source (Potapov–Sukochev: Theorem 1, the set-up of Theorem 2, the approximation of Section 2, against the four paragraphs of §4.2), none shared; largest share Volume I, Chapter 5, 20 of 25 locators; its text and its table of contents could not be read, so wording was not compared with it. By the README's own locators the layers draw on its sections in the order 5.2–5.3, 5.1, 5.2 with 5.7, 5.2–5.4 with 5.7, 5.5, 5.3 with 5.5, 5.5 with 5.7, 5.5 with 5.3, 5.7, 5.6, 5.4 with 5.7: not a one-to-one map in the source's order.

Research link: The headline targets are the Burkholder–Bourgain characterisation of UMD spaces by the Hilbert transform and the Littlewood–Paley and Mihlin theory on UMD spaces as presented by Hytönen, van Neerven, Veraar and Weis (2016), and they are used for the operator-Lipschitz theorem of Potapov and Sukochev (2011); README references, and the second source as read.

## Not verifiable

- Every locator into *Analysis in Banach Spaces*, Volume I (20 in the layers, including Theorems 5.1.13, 5.3.15, 5.3.18, 5.3.24, 5.5.10, 5.7.9–5.7.12 and the page ranges): the chapter is behind the publisher's paywall, and the sources service records it as uncertified.
- The locators into Volume II (§§8.1 and 8.3, pp. 196–199 and 209) and Volume III (Corollary 13.3.8): same reason.
- The two errata locators (to p. 408 and to Lemma 5.5.5): the authors' errata page did not answer on four attempts.
- The table of contents of Volume I: the publisher's book page and front matter redirect to a login.
- Whether the constants 40, `10·8ᵈ`, `100·8ᵈ`, 400 and `2βₓ⁻βₓ⁺` are those of the cited theorems: follows from the first item.

## Source issues

- none

## For the human reviewers

- **Not tested.** Volume I, Chapter 5 carries 20 of the README's 25 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it (arrangement only through the README's own locators).
- **Scope.** The pull request's description says the authors plan to formalize all three volumes of the book and that this roadmap covers Chapter 5 of Volume I; the references list that book and one research article.
- **Licence.** `Suggested.lean` opens with "Copyright (c) 2026 Emiel Lorist … Apache 2.0", and the README (line 160) links a public Lean development by Lorist and van Neerven on the same subject; I did not compare the declarations with that repository.
