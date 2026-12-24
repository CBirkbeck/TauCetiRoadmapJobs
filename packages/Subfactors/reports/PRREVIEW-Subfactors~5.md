# Review of Subfactors (pull request #8629 at 0c36527)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 72 changed lines since `2c7145c`. The change adds one section, 2.7, at the end of Layer 2 and touches nothing else. The section is correct at the stated generality and carries no finding: Haagerup's composite-weight theorem, the determination of a weight by its Connes cocycle, and the tensor laws for operator-valued weights, spatial derivatives and inverse weights, with `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)` for factors. I checked it on matrix and diagonal examples, its five Hiai locators match the text at the stated numbers and pages, and its five VonNeumannAlgebras citations exist on main and state what is used. There are five small corrections and no format notes. Three corrections are about the change: list lines the addition left out, an ownership sentence the new section makes out of date, and an undefined tensor product of extended positive elements. Two are about untouched text. Nothing blocks. One licence question about an existing reference is left for the human reviewers.

## C01 — The addition leaves out three list lines that its new section needs

Because of these omissions, a reader cannot identify "Hiai", and the supplier contract understates what this roadmap assumes of VonNeumannAlgebras.

- **References** (from line 1834): there is no entry for Hiai, whom 2.7 cites four times (lines 493–501).
- **Downstream consumers** (lines 1619–1627): MathematicalQuantumTheoryDictionary is not named, although it cites Layer 1 and §§1.2, 2.4, 2.5 and 2.7.
- **V11 bullet of the supplier contract** (lines 1788–1802): two things that 2.7 uses are not listed. One is the tensor product of weights with `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` (VonNeumannAlgebras §11.2). The other is the Pedersen–Takesaki theorem with `(Dφ_h : Dφ)_t = h^(it)` (§11.7).

The supplier-addition rule allows all three, and they would fix it:

- a References entry as MathematicalQuantumTheoryDictionary writes it: F. Hiai, *Concise lectures on selected topics of von Neumann algebras*, arXiv:2004.02383, Propositions 8.6 and 9.6, Theorems 8.7 and 8.10, Lemma 8.14 (2.7);
- a consumer entry naming the sections it uses;
- a sentence appended at the end of the V11 bullet naming those two inputs.

## C02 — An ownership sentence in Scope and ownership is out of date once 2.7 is added

Lines 1657–1660 say that the only von Neumann algebra statements planned here are "two that VonNeumannAlgebras does not make, both in 2.5". Section 2.7 now plans five more:

- the composite-weight theorem;
- the determination of a weight by its cocycle;
- the three tensor laws.

A supplier addition may not edit that paragraph, because Scope and ownership opens no list. So the repair belongs in a separate pull request on Subfactors. For example: "… are those of 2.5 (Haagerup's existence theorem and the inverse weight `E⁻¹`) and of 2.7 (composite weights, the determination of a weight by its Connes cocycle, and the tensor laws of operator-valued weights, spatial derivatives and inverse weights)".

## C03 — The value `T₁(a) ⊗ T₂(b)` tensors two extended positive elements, and nothing defines that product

In the second bullet of 2.7 (line 509), `T_i(a)` lies in the extended positive part of `N_i` and may be unbounded or infinite. Neither this README nor VonNeumannAlgebras §11.4 defines a tensor product of such elements, so an implementer cannot write the clause down.

The clause is true under the natural reading: tensor the spectral resolutions and set `0·∞ = 0`, the convention VonNeumannAlgebras §11.2 fixes for weights. Test case: `N_i = L∞[0,1] ⊂ L∞[0,1] ⊗̄ B(ℓ²)`, `T_i = id ⊗ Tr`, `a = f ⊗ 1`, `b = g ⊗ 1`. Both sides are then `∞` on `{f > 0} × {g > 0}` and `0` elsewhere.

Either of these would fix it:

- state that convention;
- state the clause for `a`, `b` in the definition domains of `T₁`, `T₂`, together with the scalar case `T_i(1) ∈ [0, ∞]` that the index corollary uses.

## C04 — Untouched text: 2.5's operator-valued-weight bullets do not say that M and N are arbitrary von Neumann algebras

In 2.5, lines 362–375, neither the Haagerup bullet nor the inverse-weight bullet names its setting. The Conventions make `N ⊆ M` an inclusion of II₁ factors "unless a statement says otherwise". Three uses depend on the general reading:

- 2.7 applies Haagerup's theorem and `E⁻¹` to arbitrary inclusions: tensor products, commutants and type I examples.
- MathematicalQuantumTheoryDictionary 4.5 applies them to type III factors.
- 2.5's own Checks (`ℂ ⊂ M_n(ℂ)` and `D₂ ⊂ M₂(ℂ)`) need it.

Adding "for a unital inclusion `N ⊆ M` of arbitrary von Neumann algebras" to 2.5's opening sentence would make this explicit. That belongs in a separate pull request.

## C05 — Untouched text: a Burns locator in 6.2 attributes the tangle to the wrong definition

Line 1050 reads "the annular tangle `TJ_k^(r)` defined in Burns, Definition 2.2.9 (printed p. 34)". Definition 2.2.9 defines the closure `Φ′_k` and ends on printed page 33. The tangle `TJ_k^(r)` is introduced in the sentence after it, on page 34. "Introduced after Burns, Definition 2.2.9 (printed p. 34)" would be right. The previous review raised this and the text has not changed.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.7 composite weights: `σ^(ψ∘T)` restricts to `σ^ψ` | `D₂ ⊂ M₂`, `T = E`, `ψ = Tr(k·)`, `k = diag(2/3, 1/3)` | `ψ∘E = Tr(k·)`; `σ_t(E₁₁) = k^(it)E₁₁k^(−it) = E₁₁`; `σ^ψ = id` on abelian `D₂` | Pass |
| 2.7 composite weights: cocycle law | same, `ψ′ = Tr(k′·)`, `k′ = diag(1/2, 1/2)` | on `M₂`: `k′^(it)k^(−it) = diag((3/4)^(it), (3/2)^(it))`; on `D₂`: `(k′/k)^(it)`, the same | Pass |
| Check 1, negative control | `h = [[1/2,1/6],[1/6,1/2]]`, `t = π/(2 log 2)` | off-diagonal entry of `Ad(h^(it))(E₁₁)` is `−(i/2)sin(t log 2) = −i/2 ≠ 0`; it would be 0 if `Tr(h·) = ψ∘T` | Pass |
| 2.7 a weight is determined by its cocycle (Hiai 9.6(4)) | `M₂`, `φ = Tr`, `φ₁ = Tr(k·)`, `φ₂ = Tr(2k·)` | cocycles `k^(it)` and `2^(it)k^(it)` differ at `t = π/log 2`; `(Dφ₁:Dφ₂)_t = 2^(−it)`, `h = 1/2`, `(φ₂)_h = φ₁` | Pass. Route valid; Hiai proves 9.7 from 9.6(4), and 9.6(2) directly |
| 2.7 operator-valued weight tensor law and uniqueness | `ℂ ⊂ M₂`, `ℂ ⊂ M₃`, `T_i = Tr`, `ψ_i = s_i·id` | `T₁⊗T₂ = Tr` on `M₆`, value `6 = 2·3` at 1; `(ψ₁⊗ψ₂)∘(T₁⊗T₂) = s₁s₂Tr = (s₁Tr)⊗(s₂Tr)` | Pass |
| 2.7 clause `a⊗b ↦ T₁(a)⊗T₂(b)` with unbounded values | `L∞[0,1] ⊂ L∞ ⊗̄ B(ℓ²)`, `T_i = id⊗Tr`, `a = f⊗1`, `b = g⊗1` | both sides `∞` on `{f>0}×{g>0}` and 0 elsewhere, under `0·∞ = 0`; undefined otherwise | C03 |
| 2.7 spatial derivative tensor law | `M_(n_i)` on `ℂ^(n_i)`, `ψ_i′ = id` on `ℂ`, `φ_i = Tr(k_i·)` | `dφ_i/dψ_i′ = k_i`; left side `k₁⊗k₂ = diag(1/3,1/3,1/6,1/6)` for `k₁ = diag(2/3,1/3)`, `k₂ = 1/2` | Pass |
| 2.7 inverse-weight law; direction of 2.5's relation | `ℂ ⊂ M_(mn)`, `φ = r·id`, `ψ′ = s·id` | `dψ′/d(φ∘E) = s r⁻¹(h₁⊗h₂)⁻¹`; `d Tr(k·)/dφ = k/r`, so `k = s(h₁⁻¹⊗h₂⁻¹)`; the reversed relation gives `h₁⊗h₂` | Pass |
| Check 2 | `h₁ = diag(1/5, 4/5)`, `h₂ = diag(1/2, 1/2)` | `Tr(h₁⁻¹)Tr(h₂⁻¹) = (25/4)·4 = 25`; the sum of indices would be `41/4` | Pass |
| Index corollary at the minimum | `h₁ = 1/m`, `h₂ = 1/n` | `m²·n² = (mn)²`, the minimal index of `ℂ ⊂ M_(mn)` from 2.5's Check | Pass |
| Check 3 | `N⊗1 ⊂ N⊗M₂` | `id⁻¹ = id`, index 1; `tr = Tr(½·)`, `tr⁻¹ = Tr(2·)`, value 4; product `4 = n² = [N ⊗̄ M₂ : N⊗1]` (VonNeumannAlgebras V7) | Pass |
| Uniqueness step of the inverse-weight route | `E₁ = E₂ = id` on `N ⊆ N` | `T = id⊗id`; `d(ψ′∘T)/dφ = dψ′/dφ`; Haagerup uniqueness gives `E⁻¹ = id`, index 1 | Pass |
| 2.5 setting of `E⁻¹` (C04) | 2.5 Checks; Conventions | `ℂ ⊂ M_n` on `ℂⁿ` and `D₂ ⊂ M₂` are type I; the Conventions default to II₁; 2.7 needs general inclusions | C04 |
| Scope and ownership sentence (C02) | lines 1657–1660 against 2.7 | says two von Neumann statements, both in 2.5; 2.7 adds five | C02 |
| Burns locator (C05) | burns line 1524 against 1531–1533 | Definition 2.2.9 (`Φ′_k`) on printed p. 33; `TJ_k^(r)` introduced after it, p. 34 | C05 |
| Hiai locators of 2.7 | Prop. 8.6, Thm 8.7, Thm 8.10, Lemma 8.14, Prop. 9.6 | hiai lines 3538–3552 (printed p. 71), 3588–3591, 3824–3826, 4323–4327 (printed p. 86); each states what 2.7 says | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | VonNeumannAlgebras §11.2 | yes, on main (README line 3443) | yes: n.s.f. tensor weights, the simple-tensor formula, `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` | identical at the merge base |
| 2.7 | VonNeumannAlgebras §11.3 | yes (3460) | yes: the general commutation theorem `(M ⊗̄ N)′ = M′ ⊗̄ N′` | |
| 2.7 | VonNeumannAlgebras §11.4 | yes (3489) | yes: extended positive cone, operator-valued weights, composition with scalar weights, `dφ/dΨ` as the closure of a form on bounded vectors | |
| 2.7 | VonNeumannAlgebras §11.6 | yes (3606) | yes: balanced weight, cocycle as its corner, chain rule, spatial ratio theorem | |
| 2.7 | VonNeumannAlgebras §11.7 | yes (3650) | yes: Pedersen–Takesaki (one-parameter group iff `ψ = φ_h`), `(Dφ_h : Dφ)_t = h^(it)` | |

Overlap check: by object (composite weights, the cocycle determination of a weight, tensor products of operator-valued weights, spatial derivatives and inverse weights, index multiplicativity), I read CategoricalOperatorAlgebras, FactorRigidity and TemperleyLiebOperatorAlgebras on main. I searched the open heads, including PrincipalGraphPathCalculus (#7893), CategoricalOperatorAlgebras (#6810, #8038, #6785) and FactorRigidity (#6682). Nothing is shared. CategoricalOperatorAlgebras cites Subfactors 2.5's inverse weight as a consumer. FactorRigidity's operator-valued weight is that of its basic construction. The only other text naming these objects is MathematicalQuantumTheoryDictionary, the consumer.

- Earlier remarks (review of deecc6b). R01, no sources manifest: not repaired, and dropped, since no roadmap folder on main carries one (0 of 1276). R02, the Burns locator: not repaired, in untouched text, now C05.
- Sources: 5 Hiai locators read at the text (arXiv:2004.02383v1); Burns Definition 2.2.9 read (arXiv:1111.1362v1); Pimsner–Popa's venue read at Numdam, and its bibliography [13] gives Jones, Invent. Math. 72 (1983). Of the seeded sample only 2.5 falls in text the change relies on. Its Kosaki locators could not be read (Not verifiable). The other sampled targets lie in untouched, unaffected text.
- Libraries: the pinned Mathlib has `Mathlib/Analysis/VonNeumannAlgebra/Basic.lean` only. Neither pin has weights, operator-valued weights, spatial derivatives or Connes cocycles; the phrase hits are in group theory, Hopf algebras and PDE files.
- Automatic checks: the worker's gate passed every check. The dependency check returned `depcheck: 121 roadmaps, 547 edges, 0 problem(s)`. The section check returned `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean` (unchanged by the pull request) reports exactly two `declaration uses sorry` warnings, at lines 67 and 82.
- Added lines: id 2.7 is the next free id (the old text mentions only `2.2.6–2.2.7` and `2.2.9`); no gap wording, HTML comment, record line, hidden or bidirectional character; no change outside the pull request's own folders; no Lean added.
- Downstream use: MathematicalQuantumTheoryDictionary 4.5, `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)` for factors, 5 clauses. `E₁ ⊗ E₂` a faithful normal expectation → 2.7, second bullet with `T_i = E_i`. `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹` → 2.7, fourth bullet. `E_i⁻¹` for factors of any type → 2.5, general reading (C04). `Ind = E⁻¹(1)` a scalar → 2.5. A tensor product of factors is a factor → VonNeumannAlgebras V2.
- Filed text: none found.

Source independence: changed passages only. 10 passages compared with 1 source (Hiai): the five cited statements, the route sentences through Theorem 8.10 and Lemma 8.14, and the three Checks. Nothing is shared beyond forced formulas and the term "analytic generator". Hiai has 5 of the 5 locators in the change. The diff adds no layer, so the arrangement was not compared.

Research link: Layer 2's index of expectations serves Jones's index theorem (Jones, Invent. Math. 72, 1983) and Pimsner–Popa's entropy (Ann. Sci. ÉNS 19, 1986). 2.7 supplies the index multiplicativity that MathematicalQuantumTheoryDictionary 4.5 uses for μ-indices of tensor products of conformal nets (Kawahigashi–Longo–Müger). Based on the README and that roadmap's README.

Scope: mainstream mathematics — subfactor theory: Pimsner–Popa, Ann. Sci. ÉNS (4) 19 (1986), read at Numdam; Jones, Invent. Math. 72 (1983), and Popa, Acta Math. 172 (1994), by DOI (paywalled). Added §2.7 rests on Haagerup's composite-weight theorem, J. Funct. Anal. 32 (1979) per Hiai's bibliography; its tensor laws are derived, unsourced.

## Not verifiable

- Kosaki's *Type III factors and index theory* (2.5's locators): the README links a copy on another author's page, a host the sources service does not classify. Not read.
- The published (EMS) numbering of Hiai's notes: only arXiv v1 was read, which is the version the consumer's README cites.

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in hiai at the paragraph before Proposition 8.6, printed page 71: the bimodularity identity for the linear extension `Ṫ` puts letters `a`, `b` on the right side; it should read `Ṫ(b₁xb₂) = b₁Ṫ(x)b₂`; affects nothing.
- **Misprint** in hiai at Corollary 8.8, printed page 71: the second Connes cocycle omits the `D` before `ψ ∘ E`; it should read `(D(φ ∘ E) : D(ψ ∘ E))_t`; affects nothing.

## For the human reviewers

- Licence: the README's References link Kosaki's lecture notes at a page of another author (`pages.uoregon.edu/njp/lec-f.pdf`, the References entry under Kosaki). Whether that copy is a legal source is unsettled, so 2.5's Kosaki locators were not checked in this review.
