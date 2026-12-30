# Review of QuantumHarmonicAnalysis (pull request #10570 at 42f1042)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, normalisation and Check recomputed (the multiplier and commutator of the `M × M̂` model, the transform laws of §3.1 with the factor `d(ξ)`, the Haar-scale argument of §3.2, the weights of the Young proof, both worked examples) agrees with the text, the cited supplier sections state what is used, and the sampled locators hold in the sources that could be read. There are three small corrections and four format notes, none blocking. Werner's 1984 paper could not be read (paywalled), so its four locators are unverified; nothing else is left for a human beyond the final approval.

## C01 — The supplier contracts name a Tau Ceti declaration that the pinned library does not have

In "From circle extensions and unitary representations" (README line 741) the one-coefficient step is to use `ContRepresentation.IsTopologicallyIrreducible.mem_squareIntegrableVectors_of_memLp`. At the pinned Tau Ceti (9843f4f) no declaration of that name exists: `TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean` has `squareIntegrableVectors_eq_top`, `exists_lintegral_enorm_inner_sq_eq` and `exists_hasFormalDegree`, and there is no `AdmissibleWindows` module. A reader who searches the pin finds nothing. The step itself is owned: DufloMoore Layer 1 states the criterion and §1.4 cites it.

Smallest change: drop the name and keep the citation of DufloMoore Layer 1 for this step, or say in prose that the declaration realising that layer is later than the pin.

## C02 — `hasProjectiveFormalDegree_iff` holds by unfolding the two definitions

`HasProjectiveFormalDegree D μ d` is, field for field, the pinned `ContRepresentation.HasFormalDegree π μ d` (`0 < d` and the same extended integral, `TauCeti/RepresentationTheory/Continuous/Unitary/FormalDegree.lean`) with `π x v` rewritten to `D.U x v`. On a copy of the file the statement closes with one anonymous-constructor term whose two integrals are discharged by `simpa [hπ]`. As a target it asks an implementer for nothing.

If it is kept as a sanity check that the projective predicate agrees with the library's, mark it as one in its docstring; otherwise the README sentence in §1.4 ("Prove its equivalence for a genuine lift to `ContRepresentation.HasFormalDegree`") already carries it.

## C03 — §5.1 states the scalar Wiener theorem for second-countable groups only, without saying that this is a restriction

§5.1 (line 552) proves the closed-span and no-common-zero criterion "on any second-countable LCA group", and the Conventions make every group second countable. The statement is general harmonic analysis rather than something special to this calculus, the route given (approximate units, local units, a maximal ideal of the unitization) uses no countability, its suppliers BanachAlgebras §7.2 and VonNeumannAlgebras §§11.11–11.12 are stated for arbitrary locally compact Hausdorff abelian groups, and [FG], Theorem 6.10 and Theorem 6.30, state both the scalar and the operator theorem for arbitrary LCA groups (their Remark 6.11 explains why the family version is the right one there). A reader of "Scope and ownership" cannot tell that the non-second-countable case of the cited theorems is left out.

Smallest change: one sentence in "Scope and ownership" saying that groups that are not second countable are outside this roadmap although [FG] covers them; and, would the author agree, state §5.1 for an arbitrary LCA group, since nothing in its route needs the restriction.

## N01 — The module docstring and declaration docstrings of `Suggested.lean`

The module docstring calls the statements "sample interfaces" and does not say which headline results are left unstated (for instance the function–operator half of Young's inequality of §2.3, the `B(H) → L∞` classification of §4.3 and the Tauberian equivalences of §5.4). Nineteen declarations (`translate`, `translate_mul`, `correlation`, `correlation_rankOne`, `hasProjectiveFormalDegree_iff`, `degree_smul_measure`, `projective_orthogonality`, `moyal_of_projectiveFormalDegree`, `compact_projectiveFormalDegree`, `Duality`, `Parity`, `reflect`, `starPair`, `symplectic`, `fw_rankOne`, `symplectic_starPair`, `exists_quantization`, `berezin`, `existsUnique_seed`) have no docstring, and only `correlation_integral` is named in the README, so the other statements cannot be matched to their sections by name.

## N02 — Two links to Mathlib pull requests in the supplier contracts

Lines 732–733 link "Related Mathlib designs" by pull-request URL. These age with the pull requests; the Mathlib declaration or file name, once it exists, is the stable reference.

## N03 — Two `*Needs:*` lines omit sections their routes use directly

§2.3 uses §1.3 ("where output membership follows from §1.3", "use §§1.3 and 2.2 directly") and lists only §§2.1–2.2; §5.3 applies §3.2 and the product formula of §3.1 and lists neither. Both are reached transitively (through §2.2 and §3.5), so no order changes; listing them makes the lines complete.

## N04 — A suggested extra statement: the model of §1.6

Every phase-space theorem of `Suggested.lean` assumes `Moyal D μ`, most also `Duality D` and a `Parity D`, and nothing in the file shows that the three can hold together. §1.6 proves that they do on `M × M̂`. An existence statement for that model (a `Lift` on `M × PontryaginDual M` acting on `L²(M)` with `Moyal`, `Duality` and a `Parity`) would make the file witness its own hypotheses.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 lift, conjugation, `Moyal` | projective law against pinned `IsProjectiveRep.mul_apply`; `α_{xy}` | pin: `ρ g₁ (ρ g₂ x) = α g₁ g₂ • ρ(g₁g₂) x`; phases `m·conj m = 1` cancel in `α` | agrees; [LS] Lemma 3.1 p. 9 read | none |
| 1.2 correlation | Check at identity; `v ↦ iv` | `tr((u⊗v)(a⊗b)) = ⟪v,a⟫⟪b,u⟫`; factor `conj(i) = −i` | Check true | none |
| 1.3 integrated action | four displayed laws; right-Haar comparison with [H] | `∫∫f(x)g(y)α_{xy}A = (f∗g)⋆A`; `β_xβ_y = β_{yx}`; [H] Def. 3.7 gives `C(T,S)(x⁻¹)` | agrees; [H] Defs 3.1, 3.3, Props 3.4–3.5 pp. 9–10 read | none |
| 1.4 formal degree | Pauli lift of `(ℤ/2)²` on `ℂ²`, counting probability; `cμ`; `ℝ` trivial rep | `¼Σ|⟪σv,u⟫|² = ‖u‖²‖v‖²/2`, so `d = 2 = dim H`; `d(cμ) = d/c`; constant coefficient not in `L²(ℝ)` | agrees; [A] (15)–(17), Thm 2 read, `m_A = conj m`, `τ = z⁻¹` confirmed | none |
| 1.5 Moyal, duality, parity | sesquilinearity of mixed identity; `α_x(U_ξ)`; `P U_xU_y P` | both sides linear in `u,b`, conjugate-linear in `v,a`; `χ = m(x,ξ)conj m(ξ,x)`; `m(−x,−y) = m(x,y)` | agrees; [FG] Thm 2.2 p. 6, Assumption 2 p. 9 read | none |
| 1.6 models | `U_zU_w` on `L²(M)`; parity; finite `M` of order `N`; centred real lift | `m = conj η(x)`, `χ = γ(y)conj η(x)`; `PU_{(x,γ)}P = U_{(−x,γ⁻¹)}`; mass `1/N`, `Σ_z|⟪U_zv,u⟫|² = N‖u‖²‖v‖²`; `m_D = e(σ/2)` | agrees with TimeFrequencyAnalysis §§1.1, 2.1 and HeisenbergImprimitivity §1.1 after `x ↦ −x` | none |
| 2.1 overlap, `correlation_integral` | rank ones; commutativity of `⋆` | `∫⟪v,U_xa⟫⟪U_xb,u⟫ = ⟪v,u⟫⟪b,a⟫ = tr(S)tr(T)`; `PU_x* TU_xP = α_x(Ť)` | agrees | none |
| 2.2 bounded endpoints | weak form bound; trace formula | `|⟪v,(f⋆T)u⟫| ≤ ‖f‖∞‖u‖‖v‖‖T‖₁`; `tr(S(f⋆T)) = ∫f·C(S,T)` | agrees (no source cited; follows from 2.1) | none |
| 2.3 Young, `young_pair` | AM–GM weights; exponents of `|f|`, `sᵢ`; `p=q=r=1` | weights sum `3−2 = 1`; exponent of `|f|` is `a(2−1/b−1/c) = 1`; three sums each `≤ 1` | agrees; [FG] (12) misprint as README says | none |
| 2.4 inclusions | four inclusions; orbit-continuous subspaces | each by density of `C_c` masks and finite ranks with product bounds | agrees; [LS] Prop. 4.6 read; [W] not read | none |
| 3.1 transform laws, `symplectic_starPair` | each law; `ℤ/2` example at `ξ=(1,γ)`; even rephasing | `d(−ξ) = d(ξ)` by cocycle at `(ξ,−ξ,ξ)`; `F(A⋆A)(ξ) = −2·2 = −4 = d·W(A)²` with `d = −1`, `W = 2` | agrees; [FG] 6.12, 6.14 pp. 32–33, 6.16 p. 34 read | none |
| 3.2 Haar scale, Plancherel, `exists_fourierWigner` | `ℤ/2` model, `u = 𝟙_{0}`; rank-one isometry | `κ = 1` on `x=0`; `Fκ(y,η) = ½Σ_γ γ(y) = κ`; `F²f = ¼·4·f`; `⟪W(u⊗v),W(a⊗b)⟫ = ⟪u,a⟫⟪b,v⟫ = tr((u⊗v)*(a⊗b))` | constant is 1; [FG] 6.7 p. 31, 6.23 p. 37 (integrable case) read | none |
| 3.3 inversion, `inversion` | adjoint and product of `I(a)`; rank one | `I(a)* = I(conj(d·a(−·)))`; `⟪φ,I(W(u⊗v))ψ⟫ = ⟪φ,u⟫⟪v,ψ⟫` | agrees with OperatorAlgebraDynamics D1.CentralTwists at `A = ℂ`; [FG] 6.19–6.20 p. 35, 6.26 p. 37 read | none |
| 3.4 algebra and module | triple operator product; involution; transpose formula | both bracketings `d·W(S)W(T)W(A)`; `((f⋆T)ˇ)* = conj(f̌)⋆(Ť)*`; `⟨S⋆f,T⟩ = ∫f·tr(α_x(S)T) = ⟨f,Š⋆T⟩` | agrees; [FG] 4.4 p. 18, [FHL] 2.1–2.2 pp. 5–6 read | none |
| 3.5 Weyl correspondence | `χ` for the centred lift against TimeFrequencyAnalysis §2.3 | `χ(x,ξ) = e(σ(x,ξ)) = e(−σ(ξ,x))`, so `F = Fσ`; `W(u⊗v) = ⟨D(z)v,u⟩ = A(u,v)` | agrees; [LS] 6.1 p. 17, 6.2 p. 18 read | none |
| 4.1 quantization, `exists_quantization` | `Q_T 1`; covariance; trace | `∫⟪v,α_xTu⟫ = tr(T)⟪v,u⟫`; `Q_T(τ_xf) = α_xQ_Tf`; `‖Q‖ ≤ ‖T‖₁` | agrees; [FG] 5.7 pp. 25–26 read; [W] not read | none |
| 4.2 Berezin, `berezin_quantization` | kernel identity; exchange of states | `tr(α_yS·α_xT) = C(S,T)(x−y)`, so `B_T(Q_Sf) = f∗C(S,T)`; `C(T,S)(x) = C(S,T)(−x)` | agrees; [FG] 5.1 p. 20, [H] 5.6 p. 23 read | none |
| 4.3 classification, `existsUnique_seed` | trivial group; bound on `Q(eₙ)` | `X = 1`: `H = ℂ`, `Q = id`, `T = 1`; `tr Q(eₙ) = ∫eₙ = 1` gives `‖Q(eₙ)‖ ≤ 1` | agrees; normality is in the hypotheses | none |
| 4.4 Euclidean windows | `Q_{h⊗g}`, `B_{h⊗g}`, kernel; `h = ig` | `⟨k,Q_{h⊗g}fφ⟩ = ∫f·V_gφ·conj V_hk`; kernel `V_gu(−v)conj V_hu(−v)`; factor `i` | agrees with TimeFrequencyAnalysis §§4.1, 4.3, 4.4 | none |
| 5.1 scalar Wiener, `wiener_scalar`, `exists_fourier_localUnit` | local unit; empty family; maximal-ideal step | `(𝟙_{K+V}∗𝟙_{−V})(γ) = |(K+V)∩(γ+V)| = |V|` on `K`, support in `K+V−V`; `F = ∅`: both sides false | agrees; [FG] 6.10 p. 32 read | C03 |
| 5.2 quantum Wiener, `wiener_traceClass` | zeros of `F(T⋆T)`; common zero; empty family | `F(T⋆T) = d·W(T)²` vanishes exactly where `W(T)` does; `S ↦ tr(SU_{ξ₀}*)` annihilates the span | agrees; [FG] 6.30 pp. 41–42, 6.31 pp. 42–43 read; [W] not read | none |
| 5.3 regularity, `regular_two_iff`, `berezin_injective_iff` | annihilator; trivial group | `F(C(A,T)) = d·W(A)(ξ)W(T)(−ξ)`; `X = 1`: injective iff `T ≠ 0` iff `{W ≠ 0}` dense | agrees; [KLSW] Props 1–4 pp. 4–6 read | none |
| 5.4 Tauberian, `compact_iff_berezin` | compact `X`; constant subtraction | cocompact filter `⊥`, Moyal forces `dim H < ∞`, both sides true; `f⋆T − c·tr(T)I = (f−c)⋆T` | agrees; [WT] 4.1, 5.1 pp. 3–4, 5.2 p. 6 read | none |
| worked examples | four translates on `ℤ/2`; Gaussian | `½·2(P₀+P₁) = I`; ambiguity of unit Gaussian `exp(−π|z|²/2)`, matching TimeFrequencyAnalysis §5.1 | true | none |
| `hasProjectiveFormalDegree_iff` | one-term probe | closes by constructor with `simpa [hπ]` on each field | holds by unfolding | C02 |
| contract line 741 | search of the pinned Tau Ceti | name absent at 9843f4f; DufloMoore Layer 1 states the criterion | pointer not at the pin | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SchattenClassesAndSchurMultipliers §1.1 | yes | yes | Schatten carriers, finite-rank density |
| 1.3 | BanachAlgebras §§7.2–7.3 | yes | yes | convolution, translation continuity, integrated action |
| 1.4 | OperatorAlgebraDynamics D1.BorelPrefix | yes | yes | `E_ω`, product Haar, product topology for continuous `ω`, lift `(z,s) ↦ zV_s` on separable `H` |
| 1.4 | DufloMoore Layer 1 | yes | yes | one-coefficient criterion, window in first slot |
| 1.6 | HeisenbergImprimitivity §1.1 | yes | yes | `π_(m,χ)ξ(t) = χ(t)ξ(t+m)`; sign fixed here |
| 1.6 | LocallyCompactAbelianGroups §§1.7–1.8, §4.2 | yes | yes | product duality, countability, dual of product measure |
| 1.6 | VonNeumannAlgebras §11.12 | yes | yes | Plancherel |
| 1.6 | TimeFrequencyAnalysis §§1.1–1.3, §2.1 | yes | yes | `e(−x·η)` cocycle, centred lift |
| 2.3 | SchattenClassesAndSchurMultipliers §§1.1–1.2 | yes | yes | finite-rank norming |
| 2.3 | NoncommutativeIntegration §§1.4–1.5, 2.1 | yes | yes | Hölder, Schatten identification, duality |
| 2.3 | BanachSpaceTheory §5.6 | yes | yes | `Lᵖ` dualities |
| 3.2 | VonNeumannAlgebras §§11.11–11.12 | yes | yes | uniqueness, inversion, Plancherel |
| 3.2 | SchattenClassesAndSchurMultipliers §§1.1–1.2 | yes | yes | |
| 3.3 | OperatorAlgebraDynamics D1.CentralTwists | yes | yes | twisted convolution, involution, integrated form |
| 3.4 | BanachAlgebras §7.2 | yes | yes | |
| 3.4 | BanachSpaceTheory §5.6 | yes | yes | `(L¹)* = L∞`, σ-finite |
| 3.4 | VonNeumannAlgebras V4.Core | yes | yes | `B(H) = (S¹)*` |
| 3.5 | TimeFrequencyAnalysis §§2.1–2.3, §§3.2–3.3 | yes | yes | ambiguity, `Fσ`, `Op(W(u,v)) = R(u,v)`, `K ≃ S²` |
| 4.2 | VonNeumannAlgebras V4.Core | yes | yes | |
| 4.2 | BanachSpaceTheory §5.6 | yes | yes | |
| 4.3 | VonNeumannAlgebras V4.Core | yes | yes | |
| 4.4 | TimeFrequencyAnalysis §§4.1, 4.3–4.4 | yes | yes | `L_m^{g,h}`, trace-norm integral, kernel `κ` |
| 5.1 | BanachAlgebras §§1.1, 3.1, 7.2, 7.5 | yes | yes | unitization, characters, `L¹` characters are the dual |
| 5.1 | VonNeumannAlgebras §11.12 | yes | yes | |
| 5.2 | VonNeumannAlgebras V4.Core | yes | yes | |
| 5.2 | BanachSpaceTheory §5.6 | yes | yes | |
| 5.3 | NoncommutativeIntegration §§1.5, 2.1 | yes | yes | |
| 5.3 | VonNeumannAlgebras V4.Core | yes | yes | |
| 5.3 | TimeFrequencyAnalysis §5.1 | yes | yes | unit Gaussian and `|V_γγ|` |

Downstream use: classification of normal covariant quantizations (§4.3, `existsUnique_seed`), 8 clauses: phase group and Haar measure → Mathlib; lift → §1.1 with Tau Ceti `IsProjectiveRep`, `StrongUnitary`; Moyal → §§1.1, 1.4, 1.6; `L∞ → B(H)` map → Mathlib `Lp`; normality → §4.3 with BanachSpaceTheory §5.6 and VonNeumannAlgebras V4.Core; positivity, unitality → §4.1; covariance → §§1.1, 2.2; density matrix and `Q_T` → §§2.2, 4.1, Tau Ceti `traceClassTraceCLM`.

Downstream use: quantum Wiener theorem (§5.2, `wiener_traceClass`), 6 clauses: Moyal, duality, parity → §1.5; family in `S¹` and its translates → §1.2; trace-norm density → Tau Ceti trace-class carrier; Fourier–Wigner transform → §3.1; scalar Wiener theorem → §5.1.

Downstream use: informational completeness (§5.3, `berezin_injective_iff`), 5 clauses: Moyal, duality → §1.5; Berezin transform → §4.2; injectivity on `S¹` → §§2.3, 3.1; zero set → §3.1; local units → §5.1.

- Source locators checked against the text: 31 of 41 (all of [FG], [LS], [H], [WT], [KLSW], [FHL], [A]); 6 of [W] and the printed page of [RV] not checked.
- Library declarations opened at the pin: `IsProjectiveRep` (ProjectiveRepresentation/Basic.lean), `ContRepresentation.HasFormalDegree` and `.smul_measure` (Continuous/Unitary/FormalDegree.lean), `exists_hasFormalDegree`, `lintegral_enorm_inner_sq_comm`, `squareIntegrableVectors` (SquareIntegrable.lean), `integral_conj_inner_mul_inner` (Schur/Orthogonality.lean), `ContinuousLinearMap.trace`, `trace_comp_comm`, `trace_rankOne`, `traceClassTraceCLM` (TraceClass/Trace.lean), `StrongUnitary.continuous_iff_forall_continuous` (StrongUnitary/Basic.lean).
- Cross-roadmap citations resolved on main: 29 of 29 (table above).
- Automatic checks: the dependency check (0 problems, no UPWARD or CYCLE line) and the section check (0 findings) rerun at this head; `Suggested.lean` elaborates with 25 `sorry` warnings and nothing else; no `set_option`, no sorried data; elaborated types of all 41 declarations compared with the README (the section binders dropped are on definitions whose bodies do not need them; every theorem keeps its Haar, Borel and countability instances). One-tactic probe on five small declarations: only `hasProjectiveFormalDegree_iff` closes.
- Headline theorems (Summary): formal degree from one coefficient, Young inequalities, classification of covariant maps, Fourier–Wigner Plancherel and inversion, the Wiener criterion for families, the dense-set criterion for one state, the compactness test; each has a statement in `Suggested.lean` (Young in its operator–operator finite-exponent form).
- Filed text: none found.

Overlap check: read TimeFrequencyAnalysis (main and its open revision), DufloMoore, HeisenbergImprimitivity, OperatorAlgebraDynamics, MathematicalQuantumTheoryDictionary; nothing shared (TimeFrequencyAnalysis keeps mixed-state localization and operator convolutions outside its scope; LocallyCompactAbelianGroups leaves spectral synthesis out, and no roadmap states the scalar Wiener theorem).

Source independence: 12 passages compared with 7 sources, none shared (the seven conditions of §5.2 are in the order of [FG] Theorem 6.30 and restated); largest share FG, 18 of 41 locators; contents compared with FG (its §§2–7): independent, Layer 3 precedes Layer 4 where FG has §5 before §6, and Layer 5 draws on [WT] and [KLSW].

Research link: The layers state Werner's quantum harmonic analysis (1984) in the LCA generality of Fulsche–Galke, with the localization-operator reading of Luef–Skrettingland (2018), the regularity criteria of Kiukas–Lahti–Schultz–Werner (2012) and the Tauberian theorems of Luef–Skrettingland (2021); README references and the texts read.

Scope: mainstream mathematics — Werner, J. Math. Phys. 25 (1984); Luef–Skrettingland, J. Math. Pures Appl. 118 (2018); Kiukas–Lahti–Schultz–Werner, J. Math. Phys. 53 (2012); Halvdansson, J. Funct. Anal. (2023, the pull request's author); venues verified from Crossref and arXiv records.

## Filed text

Filed text: none found.

## Not verifiable

- [W] (Werner 1984), Lemma 3.1 and Propositions 3.2, 3.3, 3.5, pp. 1405–1407, cited in §§2.1, 2.4, 3.4, 4.1, 4.3, 5.2: the publisher's page is paywalled and no open copy was found; each statement cited to it is also covered by a locator in [FG] or [LS] that was read.
- [RV], the printed page 269 for §2.2 and (2.3): only the arXiv version was read, where §2.2 starts on its page 5 and (2.3) is on its page 6; the equation and section numbers agree.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree`, which is a declaration of the pinned Tau Ceti (RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean) cited as a supplier, not a proposed name. (Its second hit is real and is C01.)

## Source issues

- **Misprint** in FG at Theorem 4.8, equation (12), p. 20: the source bounds the Schatten norm of the convolution of `f` with `B` by a norm of `A`; it should be the norm of `B`; affects nothing.
- **Misprint** in FG at Example 2.3, p. 6 (repeated in Example 2.9, p. 9): the source gives the multiplier of the shifts `U_(x,ξ)f(y) = ⟨y,ξ⟩f(y−x)` as `⟨x,η⟩`; it should be its complex conjugate under the paper's law `U_xU_y = m(x,y)U_(x+y)`; affects nothing.
- **Misprint** in LS at Example 6.1, p. 18: the source gives the Fourier–Wigner transform of the Gaussian projector with an extra phase `e^(2πix·ω)`; it should be `exp(−π z·z/2)` alone, by its own Lemma 6.1; affects nothing.

## For the human reviewers

- none
