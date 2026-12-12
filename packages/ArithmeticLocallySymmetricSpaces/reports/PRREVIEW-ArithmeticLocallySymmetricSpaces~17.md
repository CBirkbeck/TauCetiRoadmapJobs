# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 213 changed lines since `c62fffa`. The three sections the pull request adds (ALS.4.14, Kostant's theorem for split reductive groups; ALS.4.15, the Bianchi boundary at levels with stabilizers; ALS.6.5, localized degrees zero and one), the *In Tau Ceti:* line of ALS.0.1 and the two theorems of `Suggested.lean` were recomputed on instances, their locators read in CG18, and their supplier citations resolved; nothing false was found, and the 152 lines changed since the previous review are `main`'s own reordering of ALS.2.4 into ALS.2.11, which the pull request does not write. Accepted with no finding and no small correction; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (README lines 5031–5032) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4819) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## Previous findings

The previous report (of `1aad0c0`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (line 5031). Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ALS.4.14, `H^q(𝔫, V_λ) ≅ ⊕ V^M_{w·λ}` | `SL₂`, `P = B`, `λ = 0`; `GL₂`, `λ = (k,0)`; `P = H` | `s·0 = s(ρ) − ρ = −α`, the weight of `𝔫^*`; `s(k+½, −½) − (½, −½) = (−1, k+1)`; `W^P = {1}`, `H⁰ = V_λ` | true; Checks agree with ALS.4.5's |
| ALS.4.14, `W^P` convention | `α` simple in `M`, `w ∈ W^P` | `⟨w(λ+ρ) − ρ, α^∨⟩ = ⟨λ+ρ, w⁻¹α^∨⟩ − 1 ≥ 0`: `w·λ` is `M`-dominant; `w⁻¹α < 0` would fail | the stated convention is the right one |
| ALS.4.14, descent | `E₀` finitely generated over `ℚ`; `E = ℚ(t_i)`, `I` large | `E₀ ↪ ℂ` exists; `E` need not embed, the route does not use it | route sound; not derived from itself (ALS.4.5 owns the case over `ℂ`) |
| ALS.4.15, cusp-stabilizer torsion | `ℚ(i)`, `ℚ(√−3)`, other `F`; `p = 3`, `p ≥ 5` | torsion embeds in `μ(F)`: orders 4, 6, 2; 3 divides only 6, where 3 ramifies | prime to `p` under the stated hypotheses |
| ALS.4.15, `T_λ ↦ Nλ[ϖ] + [ϖ]⁻¹`, eigenvalue 2 | cosets of `K diag(ϖ,1) K` in `PGL₂`; `π ≡ 1` mod `p^N` | `Nλ` cosets `(ϖ, b; 0, 1)` and one `diag(1, ϖ) ~ diag(ϖ⁻¹, 1)`; push-forward `∧^i(π) ≡ 1`, transfer `Nπ·∧^i(π)⁻¹ ≡ 1`; sum `≡ 2` | true in either normalisation; `F(ζ_p)` lies in the ray class field mod `p` |
| ALS.4.15, Check on trivial coefficients | level one, class number one | `H₀(∂)` one class, `T_λ = 1 + Nλ ≡ 2` for `Nλ ≡ 1`: the Eisenstein ideal is in the support | the hypothesis cannot be dropped |
| ALS.6.5, first item | `n = 2`, `χ = 1`; `n = 3`, `χ = 1`; general `χ` | `1 + q`, `(X−1)(X−q)`; `[3,1] = [3,2] = 1+q+q²`, `X³ − (1+q+q²)X² + q(1+q+q²)X − q³`; `Σ(−1)^i q^{i(i−1)/2}[n,i]χ^i X^{n−i} = ∏(X − χq^j)` | agrees with ALS.4.10's polynomial and its `H⁰` Check |
| ALS.6.5, components | `PGL₃/ℚ`; `PGL₂` over CM quartic | `PGL₃(ℝ)`, `PGL₂(ℂ)²` connected; kernel of `det` mod `n`-th powers is the image of `SL_n(𝔸_f)`; `−1 = (−1)³` | component set is a group of exponent dividing `n`; `p > n` makes its characters semisimple |
| ALS.6.5, second item | `K′` normal with zero restriction on `H¹` | five-term sequence: `H¹(X_K) = H¹(K/K′, H⁰(X_{K′}))`, support inside that of `H⁰(X_{K′})`; `ζ_p ∈ F` forces `p` ramified | vanishing follows; Eisenstein ideal of `χ = 1` gives `H⁰_𝔪 ≠ 0` (negative control) |
| *In Tau Ceti:* line of ALS.0.1, eight names | each opened at Tau Ceti `f98bd9c` | `twistedRealPoints θ = {p : p h = star (p (θ h))}`; eight theorems found under the namespaces written | names resolve; pin unchanged since the previous review |
| `IsCartanInvolution.exists`, `.conj` | `𝔾_m` with `θ = t⁻¹` and `θ = id`; `SO(2)` | `U(1)` compact; `ℝˣ` not compact; on `SO(2)` only `id` is Cartan, `g = 1` | consistent; elaborate on `TauCeti.IsCartanInvolution` |
| "Shared algebraic Cartan comparison" (seeded sample) | `GL_n`, `ρ` standard, `b = 1` | `ρ(θ(g)) = (gᵗ)⁻¹`, twisted points `U(n)` on both sides | unchanged statement on the library's predicate |
| Description, the ArithmeticLocallySymmetricSpaces paragraph | folder diff against the merge base | 1 Lean declaration removed, 2 kept on Tau Ceti's predicate; *In Tau Ceti:* line present; 3 headings added, 0 removed | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.0.1 | AdelicAlgebraicGroups AA.3.7 | yes, on `main` and at this head, `### 3.7 Subgroup containment and orbit maps` | yes: an algebraic Cartan datum (faithful rational `ρ`, positive form `b`, real involution `θ` with `ρ(θ(g)) = b⁻¹ρ(g⁻¹)ᵀb`) exists for every connected reductive `ℚ`-group, with compact subgroup `Fix(θ)` | covers the rational and restriction-of-scalars existence only; ALS.0.1 keeps existence over arbitrary real groups, and the supplier's consumer paragraph says the same |
| ALS.0.1 | LieGroups (RepresentationTheory/LieGroups), Layer 9 | yes, on `main`, `## Layer 9: the Cartan, Iwasawa, and KAK decompositions` (§§9.1–9.2) | yes: for a closed transpose-stable `H ≤ GL_N(ℝ)` the automorphism `h ↦ (hᵀ)⁻¹`, `K_H = H ∩ O(N)` compact and maximal, and the Lie-level involution with form `−B(X, θY)` | the smooth-manifold carrier `CartanInvolution`; ALS.0.1 uses it for the transpose-inverse and Killing-form items, the Needs line is unchanged by the pull request |
| ALS.6.5 | KTheoryLowDegrees §11.6 | yes, on `main`, `### 11.6 Characters of arithmetic lattices` | yes: for `n = 3`, `F = ℚ` and `n = 2`, `F` CM quartic, `p > n` unramified, each additive character has a congruence neighbourhood in its kernel, and so does a finite-dimensional space of them | the common `K′` the route needs is stated there |
| ALS.6.5 | AdelicAlgebraicGroups §4.2 | yes, on `main`, `### 4.2 Strong approximation and arithmetic closures` | yes: strong approximation for simply connected absolutely almost simple groups with `G_S` noncompact; `SL_n(F_∞)` is noncompact | its own Check shows `PGL₂` fails, as ALS.6.5 uses only `SL_n` |

- Downstream use: ALS.4.14, 5 clauses: split `H`, `T ⊂ B ⊂ P` → hypotheses; `V_λ`, `V^M_μ` → ALS.F.7; cochains and base change → ALS.F.5; Kostant over `ℂ` → ALS.4.5; `W^P`, `w·λ` → defined in the unit.
- Downstream use: ALS.4.15, 5 clauses: levels and `Δ` → ALS.0.10(iv); `𝔪`, Eisenstein → ALS.4.10; Satake image → ALS.4.2; boundary action → ALS.4.3, ALS.4.7; boundary sequence → ALS.4.1. ALS.6.5, 5 clauses: components → ALS.0.7 and AdelicAlgebraicGroups §4.2; `H⁰` formula → ALS.3.3; Galois type → ALS.4.10; congruence neighbourhood → KTheoryLowDegrees §11.6; five-term sequence → ALS.6.2.
- Source locators read in the text: 4 (CG18 Definition 5.5, printed p. 57, CG18 line 2641; §5.3.1, p. 58, line 2678; Lemma 5.9(3) and its proof, pp. 59–60, lines 2722–2748; Remark 9.3 in §9.1, p. 87, line 3981). The source's Remark 9.3 names CM fields of degree 2 or 4 and `GL(3)/ℚ`; the README takes the two cases its congruence-kernel route covers.
- Library declarations opened at the pin: 9 (the eight of the *In Tau Ceti:* line and `TauCeti.twistedRealPoints`, in `TauCeti/Algebra/AlgebraicGroup/CartanInvolution.lean` and the `GeneralLinear` and `SpecialLinear` files beside it); only low-degree Lie algebra cochains are present, so Kostant's theorem is not statable, as the module docstring says.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53); both elaborated types carry `H` and the reductivity hypothesis, no binder lost. No existence or conjugacy statement for the predicate is in the library, so neither theorem closes in one step.
- Dependency check: `depcheck: 37 roadmaps, 169 edges, 0 problem(s)`. The automatic checks all passed.
- Record kept: against the merge base, 0 headings removed, 3 added (123 to 126), 9 layers unchanged; the three new units stand at the end of Layers ALS.4 and ALS.6 with the next free ids and carry no record line.
- Seeded sample: only "Shared algebraic Cartan comparison" touches a changed passage; the other six targets lie in text the pull request does not change.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; nothing shared. No other roadmap states Kostant's theorem for split groups, the Bianchi boundary vanishing or the low-degree vanishing; LocallyAnalyticRepresentationsOfLocalGroups, GL2ModularityLiftingPartII and AutomorphyLiftingBeyondTaylorWiles cite ALS.4.14, ALS.4.15 and ALS.6.5. The other open revisions conflict with this pull request only in other folders; no id is dropped.

Source independence: changed passages only; 5 passages compared (statement and route of ALS.4.15, route of ALS.6.5, the Eisenstein Check, the *In Tau Ceti:* line) with 1 source (CG18) and the library file's docstring, none shared: the routes are not the source's; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.14 cites it without a locator, as ALS.4.5 does, and its statement was checked on instances only.
- The pull request's description was available only in part; the paragraph on this roadmap and the title were read, the table of new units was not.

## Source issues

- none

## For the human reviewers

- none
