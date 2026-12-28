# Review of Subfactors (pull request #8629 at 7f4d15a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `506f2c7`, all in section 2.7, and of the pull request's title and description: accepted, with no finding. The rewritten route of the spatial-derivative law is correct: I checked each step (agreement on the bounded vectors of finite form value, the form core of the right side, the two form inequalities and the order reversal under inversion) and recomputed the new Check; the weights the inverse-weight route now names are the ones the relation of 2.5 needs. There are two small corrections and no format notes, none blocking, both carried and about text this pull request does not change. One licence question about an existing reference is still left for the human reviewers.

## C01 — Untouched text: README, 2.5: the operator-valued-weight bullets do not say that M and N are arbitrary von Neumann algebras

In 2.5 (the Haagerup bullet and the inverse-weight bullet, lines 365 and 370) neither names its setting, and the Conventions make `N ⊆ M` an inclusion of II₁ factors "unless a statement says otherwise". Section 2.7 applies both to arbitrary inclusions, MathematicalQuantumTheoryDictionary 4.5 applies them to type III factors, and 2.5's own Checks (`ℂ ⊂ M_n(ℂ)`, `D₂ ⊂ M₂(ℂ)`) need the general reading. Adding "for a unital inclusion `N ⊆ M` of arbitrary von Neumann algebras" to 2.5's opening sentence, in a separate pull request, would make it explicit.

## C02 — Untouched text: README, 6.2: a Burns locator attributes the tangle to the wrong definition

Line 1066 reads "the annular tangle `TJ_k^(r)` defined in Burns, Definition 2.2.9 (printed p. 34)". Definition 2.2.9 defines the closure `Φ′_k` and ends on printed page 33; the tangle is introduced in the sentence after it, on page 34. "Introduced after Burns, Definition 2.2.9 (printed p. 34)" would be right, in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `506f2c7`) had no finding; its three small corrections are accounted for here.

- C01 (description, fingerprint record) — repaired: the Validation paragraph now ends "… and the fingerprint-change record `goals/fingerprint-changes/Subfactors-af818cc3.toml`, which classifies the change to the V11 supplier contract of Subfactors as strengthened".
- C02 (setting of 2.5) — not repaired: text this pull request does not change; C01 above.
- C03 (Burns locator) — not repaired: text this pull request does not change; C02 above.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.7 spatial-derivative route, agreement on finite-value bounded vectors | `ξ = Σ_k ξ₁^k ⊗ ξ₂^k`, each `φ_i(R R*) < ∞` | left: `Σ_(k,l) φ₁(R_k R_l*) φ₂(R_k R_l*)`, each factor in `m_φ = n_φ* n_φ`; right: `‖(D₁^(1/2) ⊗ D₂^(1/2)) ξ‖²`, the same sum | Pass |
| Route, left ≤ right | closed left form equal to the right one on a core D of the right | a right-Cauchy sequence in D is left-Cauchy; closedness gives `dom(right) ⊆ dom(left)` with equal values, so left ≤ right | Pass |
| Route, commutant step and inversion | `D = diag(1, 2)`, `D′ = diag(2, 2)` | `D ≤ D′`; `D′⁻¹ = diag(1/2, 1/2) ≤ diag(1, 1/2) = D⁻¹`; so left⁻¹ ≤ right⁻¹ gives right ≤ left, hence equality | Pass |
| Route, finite-dimensional witness | `M_i = M₂` on `ℂ² ⊗ ℂ²`, `φ_i = Tr(h_i ·)`, `ψ_i′ = Tr(k_i ·)` on the commutant | `dφ_i/dψ_i′ = h_i ⊗ k_i⁻¹`; tensor of the two equals `(h₁ ⊗ h₂) ⊗ (k₁ ⊗ k₂)⁻¹` after reordering legs | Pass |
| New Check, bounded vector of infinite form value | `B(ℓ²)`, `ψ′(z1) = z`, `h = diag(n)`, `ξ = (1/n)` | `‖ξ‖² = π²/6 < ∞`; `R_ξ R_ξ* = |ξ⟩⟨ξ|`; `Tr(h|ξ⟩⟨ξ|) = Σ n·n⁻² = Σ 1/n = ∞`; `dφ₁/dψ₁′ = h`, `ξ ∉ dom(h^(1/2))` | Pass |
| New Check, tensor with `ℂ` | `φ₂ = ψ₂′ = id` on `ℂ` | both sides of the law equal `h ⊗ 1`; `R_(ξ⊗1)` bounded; form value `∞` on each side | Pass |
| Old wording, negative control | same `ξ ⊗ 1` | the former claim that all bounded vectors form a core of both forms fails: `ξ ⊗ 1` is in neither form domain | Repaired |
| Inverse-weight route, the weights named | `φ_i` on `N_i`, `ψ_i′` on `M_i′` | relation of 2.5 has φ on N and ψ′ on `M′`: `ψ′ ∘ E⁻¹` on `N′`, `φ` on `N = (N′)′`; `φ ∘ E` on M, `ψ′` on `M′`; types match | Pass |

The rows for the untouched statements stand as in the previous review, of `506f2c7`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | VonNeumannAlgebras §11.2 | yes, on main | yes: the positive-simple-tensor formula at finite values with its extension, the GNS tensor identification, `σ_t^(φ⊗ψ)=σ_t^φ⊗σ_t^ψ` | read again this round |
| 2.7 | VonNeumannAlgebras §11.3 | yes | yes: `(M⊗̄N)′=M′⊗̄N′` | |
| 2.7 | VonNeumannAlgebras §11.4 | yes | yes: `dφ/dΨ` as the closure of `q(ξ)=φ(R_ξR_ξ*)` on Ψ-bounded vectors of finite form value; `dΨ/dφ=D⁻¹` | read again this round |
| 2.7 | VonNeumannAlgebras §11.6 | yes | yes: cocycles, chain rule, spatial ratio theorem | |
| 2.7 | VonNeumannAlgebras §11.7 | yes | yes: Pedersen–Takesaki | |

Overlap check: read CategoricalOperatorAlgebras, FactorRigidity and TemperleyLiebOperatorAlgebras; nothing shared, as in the previous review (the change adds no object). The other open pull request that changes this folder merges cleanly with this one.

- Changed passages: 3, all in 2.7 (the route of the spatial-derivative law, one clause of the inverse-weight route, one new Check); no section, target or source added.
- Cross-roadmap citations resolved: 5 of 5 on main (table above); MathematicalQuantumTheoryDictionary at this head still cites Subfactors Layer 1 and §§1.2, 2.4, 2.5 and 2.7, as the consumer entry says.
- Source locators: none new; of the seeded sample nothing falls in the change.
- Automatic checks: all passed. Dependency check `depcheck: 161 roadmaps, 1037 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD block)`; `Suggested.lean` (unchanged) elaborates with exactly two `declaration uses sorry` warnings, lines 67 and 82. No change outside the pull request's four folders and its fingerprint record.
- Fingerprints: one unit changes, the V11 supplier contract, recorded `strengthened`; right, as in the previous review. Section 2.7 is new, so its edit changes no unit of the base. `metadata.toml` has `core = true`.
- Pull request's text: the title names the new roadmap; the description's sentence on Subfactors (§2.7, the consumer entry, the V11 sentence, the reference) and its Validation paragraph match the head; the change of route inside §2.7 needs no mention.
- Filed text: none found.

Source independence: changed passages only. 3 passages compared (the route, the clause, the Check) with VonNeumannAlgebras §§11.2 and 11.4; they cite no source passage and share no wording. Hiai has 5 of the 5 locators of the pull request's change; the diff adds no layer, so the arrangement was not compared.

Research link: Layer 2's index of expectations serves Jones's index theorem (Jones, Invent. Math. 72, 1983) and Pimsner–Popa's entropy (Ann. Sci. ÉNS 19, 1986). 2.7 supplies the index multiplicativity that MathematicalQuantumTheoryDictionary 4.5 uses for μ-indices of tensor products of conformal nets (Kawahigashi–Longo–Müger). Based on the README and that roadmap's README.

Scope: mainstream mathematics — subfactor theory: Pimsner–Popa, Ann. Sci. ÉNS (4) 19 (1986), read at Numdam; Jones, Invent. Math. 72 (1983), and Popa, Acta Math. 172 (1994), by DOI (paywalled). Added §2.7 rests on Haagerup's composite-weight theorem, J. Funct. Anal. 32 (1979) per Hiai's bibliography; its tensor laws are derived, unsourced.

## Not verifiable

- Kosaki's *Type III factors and index theory* (2.5's locators): the README links a copy on another author's page, which is not a legal place to read it. Not read.
- The published (EMS) numbering of Hiai's notes: only arXiv v1 was read, in an earlier review.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Licence: the README's References link Kosaki's lecture notes at a page of another author (`pages.uoregon.edu/njp/lec-f.pdf`, the Kosaki entry). Whether that copy is a legal source is unsettled, so 2.5's Kosaki locators were not checked.
