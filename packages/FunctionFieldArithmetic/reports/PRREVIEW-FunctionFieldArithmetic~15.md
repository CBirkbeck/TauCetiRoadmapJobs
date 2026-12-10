# Review of FunctionFieldArithmetic (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 241 changed lines since `b1afaa5`. I recomputed the four new sections (the rational theta characteristic of §0.4, the unipotent factorization of `SL₂(𝔸)` in §6.8, the determinant fibres and pushforward of §6.9, the automorphy of Eisenstein constituents of §7.7), resolved every section they cite on `main`, read Dor23 at its locator, and checked the added dependency, consumer, supplier-contract and reference sentences and the pull request's text. No finding: every statement and Check holds. There are two small corrections (one in untouched text), three format notes, one question for the author and one fact for the human reviewers; none blocks.

## C01 — The hypothesis "`p` odd" in §0.4 is not needed: in characteristic 2 the divisor of an exact differential is already twice a divisor

A reader takes the restriction (line 219) for a limit of the theorem, and an implementer who needs every finite constant field finds no statement. For `p = 2` take a separating `f ∈ F`. At a place `P` with uniformizer `t`, `F_P = κ(P)((t))` with `κ(P)/k` separable, so `d/dt` kills `κ(P)`; writing `f = Σ a_i t^i` gives `df/dt = Σ_{i odd} a_i t^(i−1)`, a series in even powers of `t`. Hence `ord_P(df)` is even at every place and `(df) = 2D`. The restriction follows Dor23, whose standing hypothesis is characteristic `≠ 2`. Either drop "let `p` be odd" and add this sentence for `p = 2`, or say in one clause that the statement is restricted to the case its consumer uses.

## C02 — Untouched text: §5.1 names a Tau Ceti declaration that the pin does not have

In §5.1 (lines 1618 and 1650) the finiteness of the effective divisors of bounded degree is attributed to `TauCeti.Divisor.finite_setOf_isEffective_degree_le`. No declaration of that name exists in the pinned Tau Ceti. The pin states the fact (over a finite constant field, `{D | 0 ≤ D ∧ degree D ≤ n}` is finite) as `TauCeti.Divisor.finite_setOf_nonneg_degree_le`, in `FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`. Use that name, in a separate pull request: this one does not touch §5.1.

## N01 — The Arm67 reference ends with the state of a manifest

In the References (lines 3966–3967), "the text is uncertified and cited by locator alone" describes bookkeeping, not the source. "Cited through Dor23, Remark A.2, p. 50, for the existence statement of §0.4" says what a reader needs.

## N02 — §6.9(1) attributes to §6.1 a continuity that §6.1 does not state

The inverse `g ↦ (g·diag(det g, 1)⁻¹, det g)` is not a homomorphism, and §6.1 states continuity only for morphisms of Hopf algebras. The pinned Tau Ceti has the statement used, continuity of precomposition with any algebra map (`continuous_comap` in `Topology/Algebra/PointTopology/Functoriality.lean`); naming it in the sketch or the *Needs* line would close the step.

## N03 — In §6.8 the letter `c` stands for two things

In the statement `c` is the adele of the factorization; in the sketch it is the lower left entry of `g_v`, and the adele's component is `c′ = c + s_v a`. Another letter for one of them would spare the reader the identification.

## Questions for the author

- Which numbered result of Arm67 gives a divisor `D` with `2D − K` principal for a function field over a finite field? The README cites the article's whole page range (pp. 238–246). I could not read the article: the publisher's copy is paywalled and no legal copy was found.

## Verified sound

| Statement | Instances | Values computed (both sides) | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 existence and `deg D = g − 1` | `𝔽_q(t)`; `y² = x³+x+1` over `𝔽₅`; pointless real conic | `K = −2∞`, `D = −∞`, `2D − K = 0`, `−1 = g−1`; cubic values `1,3,1,1,4` at `x = 0..4` give `8+1 = 9` points, `ℓ(K) = 1`, `D = 0`; conic: degrees even, `−1` impossible | Pass | None |
| §0.4 coset of `Cl(F)[2] = Cl⁰(F)[2]` | `2D ~ K ~ 2D′` | `2(D − D′) ~ 0`, so `2 deg(D − D′) = 0`; `h = 9` odd gives `Cl⁰[2] = 0` | Pass | None |
| §0.4 hypothesis `p` odd | `p = 2`, separating `f` | `df/dt = Σ_{i odd} a_i t^(i−1)`: only even exponents, so `(df) = 2D` | Holds without it | C01 |
| §6.8 identity `w u(b) w⁻¹ = u⁻(−b)` | general `b` | `w u(b) = (0 1; −1 −b)`; times `w⁻¹ = (0 −1; 1 0)` gives `(1 0; −b 1)` | Pass | None |
| §6.8 factorization | `(a′ b′; c′ d′)`, `c′` invertible | `u(x)u⁻(c′)u(y) = (1+xc′, y(1+xc′)+x; c′, c′y+1)`; with `x = (a′−1)/c′`, `y = (d′−1)/c′` upper right is `(a′d′−1)/c′ = b′` | Pass | None |
| §6.8 shift and integrality | `g_v ∈ SL₂(O_v)`, `c` non-unit; residue field `𝔽₂`; `c = 0` at a non-integral place | `ad ≡ 1` so `a` unit, `c + a` unit; all four parameters in `O_v`; `c + a = a ≠ 0` | Pass | None |
| §6.8 generated subgroup and Checks | `g = 1`; `diag(π_v, 1)` | `u⁻(1)·1` has `a′ = c′ = d′ = 1`, `x = y = 0`; `deg det = d_v ≠ 0`, not in `Kˣ` | Pass | None |
| §6.9(1) fibres | `g′` with `det g′ = c·det g` | fibre `= Γ∖ΓG¹(𝔸)g`; `Γhg = Γh′g` forces `h′h⁻¹ ∈ Γ¹`; `G¹(𝔸) = det⁻¹(Kˣ) ∩ det⁻¹(V)` open | Pass | None |
| §6.9(2) conjugation modulus | `G(𝔸) → ℝ_{>0}` | trivial on `G¹(𝔸)` and `Z(𝔸)`; factors through `𝔸ˣ/(𝔸ˣ)²` (`det z = b²`), exponent 2; `ℝ_{>0}` torsion-free | Pass | None |
| §6.9(3) independence of `g`, equivariance | `g′ = h₁·diag(c,1)·g`; `x ∈ G(𝔸)`; `u ∈ U` | `f(hg′) = f((γ⁻¹hγ)(γ⁻¹h₁γ)g)`; `p(f(·x))(a) = ∫f(hgx) = p(f)(a·det x)`; `gu` represents `a·det u` | Pass | None |
| §6.9(4) disintegration | `Γ = ⊔_c diag(c,1)Γ¹` | `Σ_c Σ_{γ¹} F(diag(c,1)γ¹h·diag(a,1)) = f(h·diag(a,1))`; both sides `∫ φ·p(f) d^×ȧ` | Pass | None |
| §6.9 Checks | `z = b·1₂`; `dh ↦ c·dh` | `det z = b²`, shift of degree by `2`; `d^×a ↦ c⁻¹d^×a`, `p ↦ c·p`, product unchanged; `∫_{G¹(𝔸)} = #Γ¹ · ∫ dḣ ∈ {0, ∞}` | Pass | None |
| §7.7 reduction | `μ₁ = μ₂ = \|·\|^σ`; general `μ` | `r = q^(−2σ)`, `ν = \|·\|^σ`, `μ′ = (1,1)`; `ζ₀^(deg t₂ − deg t₁) = s^(deg t₁ − deg t₂) = \|μ₁\|(t₁)\|μ₂\|(t₂)` for `ζ₀ = s⁻¹` | Pass | None |
| §7.7 kernel of `Ψ` | `a + b`, `αζa + βζ⁻¹b` both `O((ζ−ζ₀)²)` | `βζ⁻¹(a+b) − (αζa + βζ⁻¹b) = (βζ⁻¹ − αζ)a`; derivative `−βζ⁻² − α = −2α ≠ 0` at a zero; `a = O(ζ−ζ₀)` | Pass | None |
| §7.7 filtration step | `A ⊆ X^(m+2)` onto irreducible `π` | least `j`: image of `A ∩ X^(j−1)` is a proper submodule, so `0`; `π` is a quotient of a submodule of `X^j/X^(j−1)` | Pass | None |
| §7.7 Checks | `μ = (\|·\|^(−1/2), \|·\|^(1/2))`; `μ⁰ = 1` | `μδ_B^(1/2) = 1`; `ζ⁻¹ − ζ` zero at `±1`, derivative `−ζ⁻² − 1 = −2`; exponents agree iff `ζ² = 1` | Pass | None |
| §7.2 as imported by §7.7 | `P = B`, datum `μ⁰`, level `U` | unitary character of a torus is cuspidal; `V_K^U` finite-dimensional; fixed-centre group `{z₁z₂ = 1} ≅ ℂˣ` connected | Hypotheses met | None |
| New supplier sentences | AnalyticNumberTheoryPartII §5.3k; AdelicAlgebraicGroups §1.5; ReductiveGroupsPartII §RG2.4.4 | §5.3k: unique right quotient measure, scaling `c ↦ c⁻¹`, stages, fibre averages onto `C_c`; §1.5: `Δ = 1` on compact subgroups, any locally compact group; RG2.4.4: `G(E)` unimodular | Agree | None |
| Downstream-consumers sentence | ExoticMonoidalStructuresAndAbstractAutomorphicity at this head | §8.5 *Needs* §§6.8–6.9; §10.5 route cites §7.7; §11.1 defines the spin structure of §0.4 | Agree | None |
| §5.1 Tau Ceti name (untouched) | pinned Tau Ceti | cited name absent; `Divisor.finite_setOf_nonneg_degree_le` present | Wrong name | C02 |

- Downstream use: `SL₂(𝔸) ⊆ ⟨N(𝔸), GL₂(F)⟩` (consumer §8.5), 1 clause: → §6.8.
- Downstream use: determinant pushforward (consumer §8.5), 3 clauses: map `C_c^∞(Γ∖GL₂(𝔸)) → C_c^∞(C_K)` → §6.9(3); compatible measures → §6.9(2), (4); quotient measures → AnalyticNumberTheoryPartII §5.3k.
- Downstream use: Eisenstein constituents (consumer §10.5), 3 clauses: character of `T(F)∖T(𝔸)` → §7.7; smooth function module without growth condition → §7.7; odd characteristic → §7.7's `p ≠ 2`.
- Downstream use: spin structure (consumer §11.1), 2 clauses: `L ⊗ L ≅ Ω` → §0.4 with JacobianChallenge §§A.2, B.2; finite field of odd characteristic → §0.4.

Counts:

- Previous review: accepted with no finding, at this same head; nothing to repair. The change is the README alone (237 insertions, 4 deletions); no layer or item of the merge-base README is removed or retitled, and each of the four edits to existing lines appends a sentence.
- Source locators checked against the text: 3 (Dor23 Definition A.1 and Remark A.2 on printed p. 50, Dor23 line 2507–2512; its reference [1], line 2574; its standing hypothesis of characteristic `≠ 2`, line 1907). Arm67 was not readable.
- Library declarations opened at the pins: `TauCeti.degree_weilDifferentialDivisor` (`FieldTheory/FunctionField/Differential/CanonicalDivisor.lean`); `TauCeti.Divisor.degree_principal` (`FieldTheory/FunctionField/Divisor/ProductFormula.lean`); `BialgHom.continuous_mapDomain` (`Topology/Algebra/PointTopology/Group.lean`); `continuous_comap` and `topology_eq_induced` (`Topology/Algebra/PointTopology/Functoriality.lean`, `Basic.lean`); `relativeDifferentialsIsoDivisorSheaf` (used in `AlgebraicGeometry/Modules/Differentials/SerreDuality/Basic.lean`); `Divisor.finite_setOf_nonneg_degree_le` (`FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`).
- Cross-roadmap citations resolved on `main`: AlgebraicCurves §4.3; JacobianChallenge §§A.2 and B.2; AnalyticNumberTheoryPartII §5.3k; AdelicAlgebraicGroups §1.5; ReductiveGroupsPartII §RG2.4.4; ArithmeticGaloisDuality §R02.3.2 (compact degree-zero idele classes). AnalyticNumberTheoryPartII and AdelicAlgebraicGroups do not cite this roadmap.
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The other automatic checks pass except ten TeX-syntax hits in §6.9, set aside below.
- Elaboration of `Suggested.lean` (unchanged by this pull request): `declaration uses sorry` warnings only, no error. The file adds no declaration, so the one-tactic probe and the signature comparison had nothing new to test; the four new statements have no Lean counterpart and none is claimed.
- Ownership: searched `main` and the open heads for rational theta characteristics of curves, unipotent generation of adelic `SL₂`, determinant pushforward on `Γ∖GL₂(𝔸)` and automorphy of Eisenstein constituents; the only other occurrences are the consumer's citations.

Overlap check: read AlgebraicCurves, GlobalFields, AutomorphicLFunctionsAndLocalFactors (closest by vocabulary; the list by results is empty), and AnalyticNumberTheoryPartII, AdelicAlgebraicGroups, GL2AutomorphicRepresentationsAndTransfer; nothing shared. The open pull requests that touch this pull request conflict only in other folders.

Source independence: changed passages only; 2 passages compared with 1 source (the statement and source note of §0.4 against Dor23 Definition A.1 and Remark A.2; the References entry against Dor23's item [1]), none shared beyond the forced formula `L ⊗ L ≅ Ω`; largest share of the added locators Dor23, 2 of 4 (Arm67 the other 2, unread); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 6 supplies the automorphic functions used by Böckle–Harris–Khare–Thorne (2016) and Yu (2018), Layer 7 the coefficient formula of Feng–Yun–Zhang (2021); the new §§0.4, 6.8, 6.9 and 7.7 are inputs to Dor's abstract automorphy for `GL(2)` (Forum Math. Pi, 2023). Rests on the README's layers and references and on Dor23 Appendix A.

## Not verifiable

- Arm67 (J. V. Armitage, Invent. Math. 2 (1967), 238–246): paywalled; no legal copy found. The existence statement of §0.4 rests on it through Dor23 Remark A.2, which I read.
- The sources settled as uncertified or waived (Rosen, Goss, Stichtenoth, Hess, SGA 4½, Harder, SGA 3, Roquette): no changed passage cites them.
- The seeded sample of sections lies wholly in untouched text that the change does not alter; of it, only §6.1 is relied on by the change, and I read it for what §§6.8–6.9 use.

Automatic checks set aside as false positives: the ten TeX-syntax hits in §6.9 are subscripts inside inline code spans that run over a line break; the span is one code span and renders as code. The changes outside this folder are the pull request's own other roadmap folders.

## Source issues

- none

## For the human reviewers

- Licence: Dor23 and Arm67, newly cited in §0.4 and the References (lines 3961–3967), are not in this roadmap's source manifest. Dor23 was read in the publisher's open-access version of record; Arm67 is paywalled and was not read.
