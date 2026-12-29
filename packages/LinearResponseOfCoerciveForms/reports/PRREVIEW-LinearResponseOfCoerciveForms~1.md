# Review of LinearResponseOfCoerciveForms (pull request #10045 at ae8100f)
**Verdict:** accepted

**Summary.** Accepted: every statement of both layers, every Check and every worked value was recomputed and none is false; `Suggested.lean` elaborates with seven `sorry` warnings and nothing else, and no sorried theorem closes in one tactic. There are two small corrections (a Tau Ceti declaration cited for a bound it does not state in that form, and a headline corollary that the Lean file neither states nor names as unstated) and three format notes, none blocking. Two of the three sources (Lifshitz–Pitaevskii and Fannjiang–Papanicolaou) could not be read legally, so their locators are unverified; that, and the author's own prior formalization, are left for the human reviewers.

## C01 — The norm bound of §1.1 is not the statement of the Tau Ceti declaration it is identified with

In the Bounds bullet of §1.1 (README line 65) the text says that `‖𝓡_B b‖ ≤ ‖b‖/c` "is Tau Ceti's `ContinuousLinearMap.norm_ringInverse_apply_le_of_coercive`", and the supplier contracts repeat it as "the bound of its norm". An implementer who opens the declaration finds a statement about an operator, not about a form or `IsCoercive.solutionOfInner`: in `TauCeti/Analysis/InnerProductSpace/Coercive.lean` it reads `(N : E →L[𝕜] E) … (hcoer : ∀ z, c * ‖z‖ ^ 2 ≤ RCLike.re ⟪N z, z⟫_𝕜) (f : E) : ‖Ring.inverse N f‖ ≤ ‖f‖ / c`. To reach the README's bound one must still identify `𝓡_B` with `Ring.inverse` of the operator of `B`; the `IsCoercive` section of `TauCeti/Analysis/InnerProductSpace/LaxMilgram.lean` has no norm bound for `solutionOfInner`.

The bound itself is true (`c‖x‖² ≤ B(x, x) = ⟨b, x⟩ ≤ ‖b‖‖x‖`). The smallest change: write "which follows from Tau Ceti's …, applied to the operator of `B`", or give the one-line direct argument, and word the supplier contract and the `#check` comment in `Suggested.lean` (line 72) the same way.

## C02 — The five-coefficient form of the transport tensor is a headline of the Summary that the Lean file neither states nor names

The last item of the Summary says that a response with axial symmetry "has three coefficients for sources that are vectors and five for sources that are trace-free matrices, with signs, bounds and parities". The vector half is `exists_transport_coefficients`; the matrix half (the bullet "Trace-free matrices" of §2.3) has no Lean statement, and the module docstring only says that unnamed targets have "the same standing". A reader of the acceptance test cannot tell whether it was left out on purpose.

It is not statable with `transportTensor` as it stands: that definition asks `[InnerProductSpace ℝ S]` of the source space, and at the pinned Mathlib instance search finds no inner product on `Matrix (Fin 3) (Fin 3) ℝ` (I tried it; synthesis fails), hence none on the submodule `S` of `commute_rotations_symm_iff`. Would you either say so in the module docstring (which statement, and that the trace inner product on the trace-free matrices is the missing carrier), or state it through the pairing, `⟪s W, 𝓡 (s W')⟫ = tr(W · (η₀W'₀ + … + η₄KW'₂))` for `W, W'` symmetric and trace-free, which needs no instance.

## N01 — Several targets carry no source locator

The dependence on the form (§1.1), monotonicity (§1.3), the relaxation estimate (§1.5), the higher-dimensional axis statements (§§2.1, 2.2) and the coefficients along the axis (§2.3) cite nothing. They are short and their routes are given, but a locator (for §1.5, any text on singular perturbation or Grönwall-type relaxation estimates) would let a reader check the statement against the literature.

## N02 — `exists_transport_coefficients` asks the caller for a hypothesis that follows from another

`hM' : ∀ x, (-M) x x = 0` follows from `hM`, as its docstring says. Writing the proof term in place (`isCoercive_add hA (fun x => by simp [hM x])`) would remove the binder; the statement is otherwise unchanged.

## N03 — Nine of the sixteen theorems of `Suggested.lean` are already proved

The module docstring says so, and `isCoercive_flip` and `isCoercive_add` are needed to state the others. `inner_transportTensor` closes by `simp` from the definition; if it is kept as a sanity check of `transportTensor`, its docstring could say that.

## Questions for the author

- Armstrong–Kuusi–Mourrat is cited in §1.3 as "Proposition 10.3, p. 396, with (10.7), p. 394". The proposition and the equation are where you say and state what you say; the arXiv version (v2) prints pages 362 and 361. Are 396 and 394 the pages of the Springer edition? I could not read that edition.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 response, Check 1 | `ℝ²`, `A = λ`, `M = Ω⟨J·,·⟩` | `(λ + ΩJ)x = b`, `J² = −1` gives `x = (λ − ΩJ)b/(λ² + Ω²)` | agrees | none |
| §1.1 bounds | general; `λ = 0` | `c‖x‖² ≤ B(x,x) = ⟨b,x⟩ ≤ ‖b‖‖x‖`; `λ = 0`: `B(x,x) = 0`, operator `ΩJ` invertible | true; library citation inexact | C01 |
| §1.1 dependence on the form | `V = ℝ`, `B_i = c_i`, `b = 1` | lhs `|1/c₁ − 1/c₂|`, rhs `|c₁ − c₂|/(c₁c₂)`: equal | true, sharp | none |
| §1.2 reciprocity (`inner_response_flip`) | plane example, `b₁ = e₁`, `b₂ = e₂` | `T₁₂(Ω) = Ω/(λ²+Ω²)`, `T₂₁(Ω) = −Ω/(λ²+Ω²)`, so `T₁₂(Ω) = T₂₁(−Ω)` | true; proof elaborates | none |
| §1.2 Casimir (`inner_response_comm_of_parity`) | `R = diag(1, −1)` | `RJR = −J`, `ε₁ε₂ = −1`, `T₁₂ = −T₂₁` as computed above; general: `R𝓡_{A+M}b = ε𝓡_{A−M}b` | true | none |
| §1.3 monotonicity, equality | plane; general | `λ/(λ²+Ω²) ≤ 1/λ`; gap `= A(x − y, x − y)`, zero iff `M(𝓡_A b, ·) = 0` | true; proof elaborates | none |
| §1.3 variational principle (`isGreatest_inner_response`) | plane; operator identity | `(A−M)A⁻¹(A+M) = A − MA⁻¹M`; plane: form `(λ + Ω²/λ)‖x‖²`, maximum `λ/(λ²+Ω²)‖b‖²` | true | none |
| §1.3 no skew part (consumed) | definition at the pin | `quadraticEnergy = re a(u,u) − 2 re ℓ(u)`, minimum value `−⟪F, u⟫`: the negative of `2⟨b,x⟩ − A(x,x)` | agrees | none |
| §1.4 degenerate forms | `y = n ∈ ker A` | `A(x,n) = 0`, `M(x,n) = −M(n,x) = 0`, so `⟨b,n⟩ = 0` is forced; `b ∉ N^⊥` has no solution | true | none |
| §1.4 nested subspaces, Check | `A = I`, `M = 2⟨J·,·⟩`, `b = e₁` | `ℝe₁`: coefficient `1`; `ℝ²`: `1/(1+4) = 1/5`; not monotone | true; proof elaborates | none |
| §1.4 elimination (`schur_le_schur_add`), Check | same, `U = ℝe₂`, `x = e₁` | `p = −2`, `(A+M)(x+p, x) = 1 + 4 = 5`; `q = 0`, `A(x+q, x) = 1` | true; proof elaborates | none |
| §1.5 relaxation (`norm_sub_solutionOfInner_le`) | `V = ℝ`, `B = c`, `b = ct`, `x(0) = 0` | `x = t − (ε/c)(1 − e^{−ct/ε})`, error tends to `ε/c = εK/c`; route: `v_δ′ ≤ −(c/ε)v_δ + cδ/ε + K` | true, sharp | none |
| §2.1 axis in `ℝ³` (`commute_rotations_iff`) | weights of `SO(2)` on `ℝ³` | `ℝe` trivial (1) plus plane of complex type (2): dimension 3; `d = 2`: stabiliser trivial | true | none |
| §2.1 plane, `O(d)`, axis in `d ≥ 4` | `d = 1, 2, 4` | `SO(2)`: `κ₁ + κ₂J`; `O(2)`: scalars; `d = 4`: `1 ⊕ ℝ³`, inequivalent, 2 coefficients | true | none |
| §2.2 decomposition | `e = e₃`; general | `W₀ = wP − (w/2)P′`, `W₀+W₁+W₂ = W`; traces `0`; `e₃`: `W₀ = W₃₃ diag(−½, −½, 1)`, `(W₂)₁₁ = (W₁₁ − W₂₂)/2` | true | none |
| §2.2 generator | `W₁ = e⊗a + a⊗e`; `2×2` block `[[a,b],[b,−a]]` | `[K, W₁] = e⊗Ka + Ka⊗e`; `JS − SJ = 2JS` | true | none |
| §2.2 five coefficients (`commute_rotations_symm_iff`) | weights `0, ±1, ±2` | commutant dimension `1 + 2 + 2 = 5`; `tr(W·[K,W₁]) = 0`, `tr(W₂KW₂) = 0` | true | none |
| §2.2 all rotations; axis in `d ≥ 4`; Check on `d` | `d = 2, 3, 4` | `d = 2`: weight 2, dimension 2, `O(2)`: 1; `d`-formula: `tr W₂ = −w + w = 0`; with `½`: `w(d−3)/2` | true | none |
| §2.3 transport tensor (`transportTensor`, `transportTensor_commute`) | `s = id`, `S = V = ℝ³` | `T = (λ + ΩK)⁻¹`: `κ₀ = 1/λ`, `κ₁ = λ/(λ²+Ω²)`, `κ₂ = −Ω/(λ²+Ω²)` | true; proof elaborates | none |
| §2.3 vectors (`exists_transport_coefficients`) | same; `M ↦ −M` | `T(−M) = T(M)ᵀ` flips `κ₂` only; `κ₀ = ⟨e, Te⟩`, `κ₁ = ⟨v, Tv⟩` between `0` and the values at `M = 0` | true | N02 |
| §2.3 trace-free matrices, Check 2 | `λ = 12`, `Ω = 5` | `λ²+Ω² = 169`, `λ²+4Ω² = 244`; `η₁ = 12/169`, `η₂ = 12/244`, `η₃ = −5/169`, `η₄ = −10/244` | true; not in Lean | C02 |
| §2.3 along the axis; Check 3 | `M = ⟨a×·,·⟩`, `a ∦ e` | `𝓡_A s(e)` fixed, `M` vanishes on it, so it solves with `M`; `T a = a`, `K_{Ra} = K_a` forces `a ∥ e` | true | none |

- Source locators checked against the text: 1 of 9 (Armstrong–Kuusi–Mourrat, Proposition 10.3 and (10.7), AKM19 lines 14744 and 14793); the proposition supports the README's sentence; its Exercise 10.1 states the abstract coercive form with symmetric and skew parts.
- Library declarations opened at the pin: `IsCoercive.solutionOfInner`, `solutionOfInner_def`, `apply_solutionOfInner_eq_inner`, `eq_solutionOfInner` (`TauCeti/Analysis/InnerProductSpace/LaxMilgram.lean`); `norm_ringInverse_apply_le_of_coercive` (`TauCeti/Analysis/InnerProductSpace/Coercive.lean`); `quadraticEnergy`, `quadraticEnergy_add_of_forall_apply_eq`, `isMinOn_quadraticEnergy_toDual_iff_eq_solutionOfInner`, `quadraticEnergy_toDual_solutionOfInner` (`TauCeti/Analysis/Variational/QuadraticEnergy.lean`); `mem_range_scalar_of_commute_specialOrthogonalGroup` (`TauCeti/LinearAlgebra/Matrix/SpecialOrthogonalGroup/Center.lean`); `le_gronwallBound_of_liminf_deriv_right_le` (`Mathlib/Analysis/ODE/Gronwall.lean`, any real `K`). The neighbouring files `Axis`, `Centralizer`, `Stabilizer`, `Pole`, `FinTwo` of the special orthogonal group state no commutant of an axis: no target is already proved.
- Cross-roadmap citations resolved on main: 7 (GalerkinMethodsAndLagrangeFiniteElements Layer 1, MixedAndNonconformingFiniteElements Layer 1, ParabolicAndSpectralGalerkinMethods, EllipticSystemsAndElasticity §4.1, QuasilinearHyperbolicSystems §9.1, RiemannianGeometry, FluidMechanicsAndKineticTheoryDictionary §6.5); all exist with the stated subject. No `*Needs:*` line cites another roadmap, so no supplier-citation table is owed.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The pull request changes nothing outside the folder; `metadata.toml` has `topic = "math.FA"` and `core = true`, which fits what the roadmap builds.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `simp_all`, `infer_instance`, `exact?`) on the 7 sorried theorems: none closes. Elaborated signatures compared with the README: 22, no lost binder, generality equal.
- Overlap check: read LinearizedCollisionOperatorsAndLinearTransport (#10046), FluidMechanicsAndKineticTheoryDictionary, StokesReciprocity, EllipticSystemsAndElasticity, GalerkinMethodsAndLagrangeFiniteElements, QuasilinearHyperbolicSystems; nothing shared. #10046 consumes §§1.1–1.4 and 2.1–2.3 and names this roadmap as their owner; QuasilinearHyperbolicSystems §9.1 uses the scalar commutant on trace-free matrices only as a step of its own route. CollisionInvariantsAndHTheorem (#9846) was not read beyond its title.
- Downstream use: reciprocity `⟨a, 𝓡_B b⟩ = ⟨b, 𝓡_{B†} a⟩`, 4 clauses: Hilbert space → Mathlib; coercive `B` → Mathlib `IsCoercive`; `𝓡_B` → Tau Ceti `IsCoercive.solutionOfInner`; `B†` coercive → `isCoercive_flip` (§1.1).
- Downstream use: transport tensor of vector sources under axial symmetry, 6 clauses: `A + M` coercive → `isCoercive_add`; `T` → `transportTensor` (§2.3); invariance → hypothesis `hsymm`; form → §2.1; bounds → §1.3; parity → §1.2. The matrix analogue: form → §2.2; carrier for `S` → none at the pin (C02).
- Filed text: none found.

Source independence: 3 passages compared with 1 source (AKM19), none shared; largest share Lifshitz–Pitaevskii, 6 of 9 locators; its text and table of contents could not be read, nor Fannjiang–Papanicolaou's. By the locators alone, §§1.2, 1.3 cite its §§9, 10 and §§2.1–2.3 all cite its §13, while §§1.1, 1.4, 1.5 cite nothing of it: no one-to-one run.

Research link: The variational principle and Schur-complement bound of §§1.3–1.4 are the abstract form of the symmetrized principles for nonsymmetric homogenization in Fannjiang–Papanicolaou (1994) and Armstrong–Kuusi–Mourrat (2019, Ch. 10, read); Layer 2 gives the tensor forms used for transport coefficients in Lifshitz–Pitaevskii §13 (README). Rests on both.

Scope: mainstream mathematics — functional analysis of coercive forms. Armstrong–Kuusi–Mourrat, Springer Grundlehren 352, 2019 (arXiv text read; publisher as the README gives it); Fannjiang–Papanicolaou, SIAM J. Appl. Math. 54, 1994 (DOI resolves to SIAM); Lifshitz–Pitaevskii, Pergamon, 1981 (not verified online). The author's repository carries no statement.

## Filed text

Filed text: none found.

## Not verifiable

- Lifshitz–Pitaevskii, *Physical Kinetics*, §9 pp. 27–28, §10 pp. 33–34, §13 (13.10)–(13.18) pp. 44–46: no legal copy found (the sources service found none); six locators unchecked.
- Fannjiang–Papanicolaou, §3.1, (3.11)–(3.22), pp. 340–341: the publisher's page refused the request and no author's copy was found at the addresses tried; two locators unchecked.
- Armstrong–Kuusi–Mourrat, the printed pages 396 and 394: only the arXiv version was readable, with other page numbers.
- The pull request description's statements about the repository's own scripts and about the author's numerical tests were not rerun.
- Ownership against open pull requests was checked by search over their heads, not by reading each folder.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names `github.com/bjbraams/lean-plasma` (B. Braams, Apache 2.0, commit `800389f`), a repository of the pull request's author; the proved theorems of `Suggested.lean` may derive from it. I did not open it.
- Not tested: Lifshitz–Pitaevskii carries 6 of the 9 locators and could not be read, nor could Fannjiang–Papanicolaou; wording and arrangement were compared with Armstrong–Kuusi–Mourrat only.
