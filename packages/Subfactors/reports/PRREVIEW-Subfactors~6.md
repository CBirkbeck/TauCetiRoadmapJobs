# Review of Subfactors (pull request #8629 at f80640e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 72 changed lines since `2c7145c`. The change is the one new section 2.7 at the end of Layer 2; the folder is identical to the head the previous review read, and I checked the section again from the sources and the supplier. It carries no finding: Haagerup's composite-weight theorem, the determination of a weight by its Connes cocycle, and the tensor laws for operator-valued weights, spatial derivatives and inverse weights hold at the stated generality, the five Hiai locators match the text, the five VonNeumannAlgebras citations state what is used, and the three Checks compute as written. There are five small corrections and no format notes, none blocking: three about the change (missing list lines, an ownership sentence the new section makes out of date, an undefined tensor product of extended positive elements) and two about untouched text. One licence question about an existing reference is left for the human reviewers.

## C01 — The addition leaves out three list lines that its new section needs

A reader cannot identify "Hiai" from this README, and the supplier contract understates what the roadmap assumes of VonNeumannAlgebras.

- The References have no entry for Hiai, whom 2.7 cites four times (lines 493–501).
- The Downstream consumers (lines 1619–1627) do not name MathematicalQuantumTheoryDictionary, which cites Layer 1 and §§1.2, 2.4, 2.5 and 2.7.
- The V11 bullet of the supplier contract (lines 1788–1802) does not list two inputs of 2.7: the tensor product of weights with `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` (VonNeumannAlgebras §11.2), and the Pedersen–Takesaki theorem with `(Dφ_h : Dφ)_t = h^(it)` (§11.7).

Each is a line the rule on supplier additions allows: a References entry (F. Hiai, *Concise lectures on selected topics of von Neumann algebras*, arXiv:2004.02383, Propositions 8.6 and 9.6, Theorems 8.7 and 8.10, Lemma 8.14, used for 2.7); a consumer entry naming the sections used; a sentence at the end of the V11 bullet naming the two inputs.

## C02 — An ownership sentence in Scope and ownership is out of date once 2.7 is added

Lines 1657–1660 say the only von Neumann algebra statements planned here are "two that VonNeumannAlgebras does not make, both in 2.5". Section 2.7 now plans five more: the composite-weight theorem, the determination of a weight by its cocycle, and the three tensor laws. A supplier addition may not edit that paragraph, so the repair belongs in a separate pull request on Subfactors, for example: "… are those of 2.5 (Haagerup's existence theorem and the inverse weight `E⁻¹`) and of 2.7 (composite weights, the determination of a weight by its Connes cocycle, and the tensor laws of operator-valued weights, spatial derivatives and inverse weights)".

## C03 — The value `T₁(a) ⊗ T₂(b)` tensors two extended positive elements, and nothing defines that product

In the second bullet of 2.7 (line 509), `T_i(a)` lies in the extended positive part of `N_i` and may be unbounded or infinite. Neither this README nor VonNeumannAlgebras §11.4 defines a tensor product of such elements, so an implementer cannot write the clause down. It is true under the natural reading (tensor the spectral resolutions, with `0·∞ = 0` as VonNeumannAlgebras §11.2 fixes for weights): for `N_i = L∞[0,1] ⊂ L∞[0,1] ⊗̄ B(ℓ²)`, `T_i = id ⊗ Tr`, `a = f ⊗ 1`, `b = g ⊗ 1`, both sides are `∞` on `{f > 0} × {g > 0}` and `0` elsewhere.

Either state that convention, or state the clause for `a`, `b` in the definition domains of `T₁`, `T₂`, together with the scalar case `T_i(1) ∈ [0, ∞]` that the index corollary uses.

## C04 — Untouched text: README, 2.5: the operator-valued-weight bullets do not say that M and N are arbitrary von Neumann algebras

In 2.5 (lines 362–375) neither the Haagerup bullet nor the inverse-weight bullet names its setting, and the Conventions make `N ⊆ M` an inclusion of II₁ factors "unless a statement says otherwise". Section 2.7 applies both to arbitrary inclusions (tensor products, commutants, type I examples), MathematicalQuantumTheoryDictionary 4.5 applies them to type III factors, and 2.5's own Checks (`ℂ ⊂ M_n(ℂ)`, `D₂ ⊂ M₂(ℂ)`) need the general reading. Adding "for a unital inclusion `N ⊆ M` of arbitrary von Neumann algebras" to 2.5's opening sentence, in a separate pull request, would make it explicit.

## C05 — Untouched text: README, 6.2: a Burns locator attributes the tangle to the wrong definition

Line 1050 reads "the annular tangle `TJ_k^(r)` defined in Burns, Definition 2.2.9 (printed p. 34)". Definition 2.2.9 defines the closure `Φ′_k` and ends on printed page 33; the tangle is introduced in the sentence after it, on page 34. "Introduced after Burns, Definition 2.2.9 (printed p. 34)" would be right.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.7 composite weights: `σ^(ψ∘T)` restricts to `σ^ψ` | `D₂ ⊂ M₂`, `T = E`, `ψ = Tr(k·)`, `k = diag(2/3, 1/3)` | `ψ∘E = Tr(k·)`; `k^(it)E₁₁k^(−it) = E₁₁`; `σ^ψ = id` on abelian `D₂` | Pass |
| 2.7 composite weights: cocycle law | same, `k′ = diag(1/2, 1/2)` | on `M₂`: `k′^(it)k^(−it) = diag((3/4)^(it), (3/2)^(it))`; on `D₂`: `(k′/k)^(it)`, equal | Pass |
| Check 1, negative control | `h = [[1/2,1/6],[1/6,1/2]]`, eigenvalues `2/3, 1/3`; `t = π/(2 log 2)` | off-diagonal entry of `Ad(h^(it))(E₁₁)` is `αβ̄ = −i/2 ≠ 0`; would be 0 if `Tr(h·) = ψ∘T` | Pass |
| 2.7 weight determined by its cocycle | `M₂`, `φ = Tr`, `φ₁ = Tr(k·)`, `φ₂ = Tr(2k·)` | cocycles `k^(it)`, `2^(it)k^(it)` differ; `(Dφ₁:Dφ₂)_t = 2^(−it)`, `h = 1/2 ≠ 1`, `(φ₂)_h = φ₁` | Pass; Hiai 9.6(4) states it |
| 2.7 operator-valued weight tensor law | `ℂ ⊂ M₂`, `ℂ ⊂ M₃`, `T_i = Tr`, `ψ_i = s_i·id` | `T₁⊗T₂ = Tr` on `M₆`, value `6 = 2·3` at 1; both composites `s₁s₂Tr` | Pass |
| Independence of `ψ_i` in that route | cocycles w.r.t. `(ψ₁∘T₁)⊗(ψ₂∘T₂)` | both `(Dψ₁′:Dψ₁)_t ⊗ (Dψ₂′:Dψ₂)_t`; uses the spatial law, which does not use the first: no circle | Pass |
| Clause `a⊗b ↦ T₁(a)⊗T₂(b)`, unbounded values | `L∞[0,1] ⊂ L∞ ⊗̄ B(ℓ²)`, `T_i = id⊗Tr` | both sides `∞` on `{f>0}×{g>0}`, 0 elsewhere under `0·∞ = 0`; product undefined in the text | C03 |
| 2.7 spatial derivative tensor law | `M_(n_i)` on `ℂ^(n_i)`, `ψ_i′ = id` on `ℂ`, `φ_i = Tr(k_i·)` | `dφ_i/dψ_i′ = k_i`; `k₁⊗k₂ = diag(1/3,1/3,1/6,1/6)` for `k₁ = diag(2/3,1/3)`, `k₂ = 1/2` on both sides | Pass |
| 2.7 inverse-weight law | `ℂ ⊂ M_(mn)`, `φ = r·id`, `ψ′ = s·id` | `dψ′/d(φ∘E) = (s/r)(h₁⊗h₂)⁻¹ = d(ψ′∘T)/dφ` for `T = Tr(h₁⁻¹·)⊗Tr(h₂⁻¹·)`; reversed relation gives `h₁⊗h₂` | Pass |
| Uniqueness step of that route | one product `ψ′`, one product `φ` | equal spatial derivatives ⇒ cocycle 1 ⇒ `ψ′∘T = ψ′∘E⁻¹`; Haagerup uniqueness (2.5) ⇒ `T = E⁻¹` | Pass |
| Check 2 | `h₁ = diag(1/5, 4/5)`, `h₂ = diag(1/2, 1/2)` | `Tr(h₁⁻¹) = 5 + 5/4 = 25/4`, `Tr(h₂⁻¹) = 4`, product 25; sum `41/4` | Pass |
| Check 3 | `N⊗1 ⊂ N⊗M_n` | `id⁻¹ = id`, index 1; `tr = Tr((1/n)·)`, `Tr(n·1) = n²`; product `n²` | Pass |
| Index corollary, degenerate values | factors, `Ind ∈ [1, ∞]` | no `0·∞` occurs; `1·1 = 1` for `E_i = id`; `∞` when either index is | Pass |
| Scope and ownership sentence | lines 1657–1660 against 2.7 | says two statements, both in 2.5; 2.7 adds five | C02 |
| 2.5 setting of Haagerup's theorem and `E⁻¹` | Conventions against 2.5 Checks and 2.7 | default II₁ factors; Checks and 2.7 use type I and arbitrary inclusions | C04 |
| Hiai locators of 2.7 | Prop. 8.6, Thm 8.7, Thm 8.10, Lemma 8.14, Prop. 9.6 | Hia20 lines 3538–3552 (printed p. 71), 3588–3591, 3824–3826, 4323–4327 (printed p. 86): each states what 2.7 says | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | VonNeumannAlgebras §11.2 | yes, on main | yes: n.s.f. tensor weights, `σ_t^(φ⊗ψ)=σ_t^φ⊗σ_t^ψ`, `0·∞=0` | |
| 2.7 | VonNeumannAlgebras §11.3 | yes | yes: `(M⊗̄N)′=M′⊗̄N′` for arbitrary von Neumann algebras | |
| 2.7 | VonNeumannAlgebras §11.4 | yes | yes: extended positive cone, operator-valued weights, composition with weights, `dφ/dΨ` as the closure of a form on bounded vectors | |
| 2.7 | VonNeumannAlgebras §11.6 | yes | yes: balanced weight, cocycle as its corner, chain rule, spatial ratio theorem | |
| 2.7 | VonNeumannAlgebras §11.7 | yes | yes: Pedersen–Takesaki with unique h, `(Dφ_h:Dφ)_t=h^(it)` | |

Overlap check: read CategoricalOperatorAlgebras, FactorRigidity and TemperleyLiebOperatorAlgebras on main and searched the open heads (PrincipalGraphPathCalculus, the open revisions of CategoricalOperatorAlgebras and FactorRigidity) by object (composite weights, tensor products of operator-valued weights, of spatial derivatives and of inverse weights, index multiplicativity); nothing shared. The only other text naming them is MathematicalQuantumTheoryDictionary, the consumer in this pull request. The other open pull request that changes this folder merges cleanly with this one.

- Earlier remarks (review of 0c36527): accepted with C01–C05; the folder has not changed since, so all five stand as written above, none blocking.
- Sources: 5 Hiai locators read at the text (arXiv:2004.02383v1). Of the seeded sample only 2.7 falls in the change; the other sampled targets lie in untouched, unaffected text.
- Libraries: neither pin has operator-valued weights, spatial derivatives of weights or Connes cocycles (the only name hits in Tau Ceti are PDE and variational files); nothing to cite instead of 2.7.
- Cross-roadmap citations resolved: 5 of 5 (table above), on main.
- Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 813 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` (unchanged by the pull request) elaborates with exactly two `declaration uses sorry` warnings, lines 67 and 82. No fingerprint of the folder changes; `metadata.toml` has `core = true`.
- Added lines: 2.7 is the next free id, placed after 2.6 and before the layer's Examples; no gap wording, HTML comment, record line or hidden character; no Lean added; the pull request changes nothing outside its own four folders. Its description states the addition of §2.7 and that nothing else in the folder changes, which the head bears out.
- Downstream use: MathematicalQuantumTheoryDictionary 4.5, `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)` for factors, 5 clauses: `E₁ ⊗ E₂` a faithful normal expectation → 2.7, second bullet; `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹` → 2.7, fourth bullet; `E_i⁻¹` for factors of any type → 2.5 (general reading, C04); `Ind = E⁻¹(1)` a scalar → 2.5; a tensor product of factors is a factor → VonNeumannAlgebras Layer 2.
- Filed text: none found.

Source independence: changed passages only. 10 passages compared with 1 source (Hiai): the five cited statements, the two route sentences through Theorem 8.10 and Lemma 8.14, and the three Checks; nothing shared beyond forced formulas and the term "analytic generator". Hiai has 5 of the 5 locators in the change. The diff adds no layer, so the arrangement was not compared.

Research link: Layer 2's index of expectations serves Jones's index theorem (Jones, Invent. Math. 72, 1983) and Pimsner–Popa's entropy (Ann. Sci. ÉNS 19, 1986). 2.7 supplies the index multiplicativity that MathematicalQuantumTheoryDictionary 4.5 uses for μ-indices of tensor products of conformal nets (Kawahigashi–Longo–Müger). Based on the README and that roadmap's README.

Scope: mainstream mathematics — subfactor theory: Pimsner–Popa, Ann. Sci. ÉNS (4) 19 (1986), read at Numdam; Jones, Invent. Math. 72 (1983), and Popa, Acta Math. 172 (1994), by DOI (paywalled). Added §2.7 rests on Haagerup's composite-weight theorem, J. Funct. Anal. 32 (1979) per Hiai's bibliography; its tensor laws are derived, unsourced.

## Not verifiable

- Kosaki's *Type III factors and index theory* (2.5's locators, on which 2.7's use of Haagerup's theorem and of `E⁻¹` rests): the README links a copy on another author's page, which is not a legal place to read it. Not read.
- The published (EMS) numbering of Hiai's notes: only arXiv v1 was read, the version the consumer's README cites.

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in Hia20 at the paragraph before Proposition 8.6, printed page 71: the bimodularity identity for the linear extension of T has letters `a`, `b` on its right side; it should be `b₁`, `b₂`, matching the left side; affects nothing.
- **Misprint** in Hia20 at Corollary 8.8, printed page 71: the second Connes cocycle omits the `D` before `ψ ∘ E`; it should be `(D(φ ∘ E) : D(ψ ∘ E))_t`; affects nothing.

## For the human reviewers

- Licence: the README's References link Kosaki's lecture notes at a page of another author (`pages.uoregon.edu/njp/lec-f.pdf`, the Kosaki entry). Whether that copy is a legal source is unsettled, so 2.5's Kosaki locators were not checked.
