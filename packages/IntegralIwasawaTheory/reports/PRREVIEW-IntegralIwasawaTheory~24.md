# Review of IntegralIwasawaTheory (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `9c39f15`. The change adds two units and three list lines and corrects one sentence: §4.6 (Leopoldt for finite abelian extensions of an imaginary quadratic field) and §12.7 (the order of `H²_et(ℤ[1/p],ℤ_p(n))` and the Bernoulli-numerator criterion). Both are mathematically correct. Every Check and both proofs were recomputed, every citation resolves, and no layer or item of `main` is lost. Accepted, with two small corrections and one format note, none blocking: a readable locator the README already has for each new unit, and a count in the description. One source could not be read, which the human reviewers should note.

## C01 — Neither new unit cites the readable source that states it, though the README already gives both locators

A reader checking §4.6 is sent only to the whole of Brumer's four-page Mathematika article, which is behind a paywall. §12.7 has no locator at all. Yet Sharifi, Proposition 1.5.20 (p. 35) states `imagQuadAbelian_unitRepresentation` for every abelian extension of an imaginary quadratic field. Sharifi, Theorem 1.5.21 with its proof (pp. 35–36) states `imagQuadAbelianLeopoldt` and contains the resolvent and matrix-rank argument of §4.6. Kolster 2009, Theorem 3.3 and Corollary 3.4 (p. 15), at F = ℚ, is the first display of `rational_specialValueEuler`. The README already cites all three locators, in §§4.3–4.4 and §12.3. Adding "(Sharifi, Proposition 1.5.20 and Theorem 1.5.21 with proof, pp. 35–36)" after the statements of §4.6 (line 789), and "(Kolster 2009, Theorem 3.3 and Corollary 3.4, p. 15)" to the paragraph after the first display of §12.7 (line 1980), would make both units checkable.

## C02 — The description says two existing sentences of suppliers are corrected, but it lists three, and the head changes three

The description says, under "What this does" and again under "Notes for review": "Two existing sentences of suppliers are corrected". The note then lists three corrections: the IntegralIwasawaTheory Layer 4 Dependencies, the Polylogarithms Scope, and KatoEulerSystems' sentence on EllipticCurveModularityPartII. The head changes all three. "Three existing sentences of suppliers are corrected" would be right in both places. What the description says about this folder (§§4.6 and 12.7, the corrected Layer 4 sentence, the added list entries) matches the head.

## N01 — The last Check of §12.7 does not test the hypothesis that p is odd

The fourth Check of §12.7 (line 1991) uses p = 2 and n = 2, a case the bound `2≤n≤p−1` already excludes, since for p = 2 that range of n is empty. Oddness matters in the second display of `rational_specialValueEuler`. A Check that would test it: at p = 2, `#H⁰(ℚ,ℚ₂/ℤ₂(n))=2^{2+v₂(n)}`, which is 8 for n = 2 because `w₂(ℚ)=24`, not the `2^{1+v₂(n)}` of the odd formula.

## Verified sound

The previous review (of another pull request at `9e9b31c`) had no finding, so there is nothing to account for.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 `imagQuadAbelianLeopoldt` | M = k; #G = 2; k = ℚ(√−23) with M its Hilbert class field | r = 0, a 2×0 matrix of rank 0 = r; `A=[[x,−x],[−x,x]]`, rank 1 iff x ≠ 0; [M:ℚ] = 6, r₂ = 3, r = 2 = #G−1, Gal(M/ℚ) ≅ S₃ | true for all p, p = 2 included | C01 locator |
| §4.6 unit representation `(O_M^×/μ)⊗ℚ≃ℚ[G]/ℚN_G` | M/k with G simply transitive on #G complex places; real quadratic base k′, M = k′ | dimensions #G−1 = #G−1; for k′: unit rank 1 against `ℚ[G]/ℚN_G=0`, as the Check says | true; Sharifi Prop. 1.5.20, p. 35 | none |
| §4.6 resolvent `Σχ(σ)⁻¹log_p(ισα)≠0` | substitution `L₁=−Σ_{σ≠1}L_σ`; #G = 2 with χ(σ) = −1 | sum = `Σ_{σ≠1}(χ(σ)⁻¹−1)L_σ`, coefficients algebraic and not all 0; value `x+x=2x` | true; Sharifi pp. 35–36 has the same reduction | none |
| §4.6 eigenvector of `A=(log_p(ιτσα))` | `(Av)_τ` with `v=(χ(σ))_σ`, G abelian | `Σ_σ L_{τσ}χ(σ)=χ(τ)⁻¹Σ_g χ(g)L_g`; nonzero exactly for χ ≠ 1, so rank #G−1 | true | none |
| §4.6 rank transfer to §4.1 | rows ιτ (τ ∈ G) among 2#G embeddings; columns from units σα | rank A ≤ rank of the row-restricted unit-basis matrix ≤ r; rank A = r = #G−1 | true; Sharifi Remark 1.5.16, p. 33 | none |
| §12.7 `rational_specialValueEuler` | (p,n) = (3,2), (3,6), (5,10), (5,20), (7,6), (691,12) | `v_p(ζ(1−n))+v_p(#H⁰)`: −1+1, −2+2, 0+0, −2+2, −1+1, 1+0 | all ≥ 0; 691 gives `#H²=691` | C01 locator |
| §12.7 `#H⁰(ℚ,ℚ_p/ℤ_p(n))` | p = 3, n = 2 at u = 4; p = 5, n = 10 at u = ζ₄; p = 5, n = 20 at u = 6 | `v₃(15)=1`; `ζ₄¹⁰=−1≠1`, so a = 0; `v₅(6²⁰−1)=1+v₅(20)=2` | `p^{1+v_p(n)}` iff (p−1)∣n | N01 |
| §12.7 restriction onto Δ-invariants | `cor∘res=(p−1)`, `res∘cor=N_Δ` | p−1 ∈ ℤ_p^×; `N_Δ` is p−1 on invariants (ProfiniteCohomology §§6.3–6.4) | isomorphism | none |
| §12.7 `bernoulliNumerator_iff_H2_ne_zero` | (691,12), (3,2), (7,6), (5,2), (37,32), (5,10) out of range | H²≠0 and 691∣691; 0 and num 1; 0 and num 1 of `B₆`; 0 and num 1 (K₂(ℤ)=ℤ/2); ≠0 and 37∣num `B₃₂`; 0 although 5∣num `B₁₀` | iff holds in range; bound needed | none |
| Mathlib inputs of §12.7 | `riemannZeta_neg_nat_eq_bernoulli` at k = 1, 11; `vonStaudt_clausen` at k = 3 | ζ(−1) = −B₂/2 = −1/12; ζ(−11) = 691/32760; `1/42+1/2+1/3+1/7=1` | statements as the README paraphrases them | none |
| §12.3 at F = ℚ, χ = 1 (used by §12.7) | `χ(c)=1=(−1)^n` | n must be even; ψ = ωⁿ; d_χ = 1; Euler factor `1−p^{n−1}` is a unit | hypotheses cover the use; Kolster 2009 Thm 3.3, p. 15 | none |
| Layer 4 Dependencies sentence | old "only for abelian extensions of ℚ" against §4.6 | the old sentence would be false once §4.6 is added; the new one names both cases | correct | none |
| Downstream consumers lines | ArithmeticKTheoryPartII §§3.5, 8.6; InertAnticyclotomicCMMainConjecture §4.3 | headings at their lines 379, 908, 497 cite §12.7 and §4.6; "odd 1≤m<p" ↔ "even 2≤n≤p−1" | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.7 | ProfiniteCohomology Layer 6 | yes, on main | yes: §6.3 gives `cor∘res=(G:U)` on H⁰–H²; §6.4 (Mackey) gives `res∘cor=Σ conj` for normal U | degree 2 is covered; ProfiniteCohomology is already a listed supplier (Layers 5–12) |
| Layer 12 Dependencies | ProfiniteCohomology Layer 6 | yes, on main | yes, as above | appended sentence |
| Downstream consumers | ArithmeticKTheoryPartII §§3.5, 8.6 | yes, on main and changed in this pull request | consumer line, not a supplier | cites §12.7 in both sections |
| Downstream consumers | InertAnticyclotomicCMMainConjecture §4.3 | yes, on main and changed in this pull request | consumer line, not a supplier | cites §§2.2, 4.6 |

- Source locators checked against the text: 11 (Sharifi Prop. 1.5.6, Thm 1.5.7, Def. 1.5.9, Def. 1.5.14, Prop. 1.5.15, Rem. 1.5.16, Thm 1.5.17, Props 1.5.18–1.5.20, Thm 1.5.21; Kolster 2009 Props 3.1–3.2, Thm 3.3, Cor. 3.4 with printed pages 13–15).
- Library declarations opened at the pins: `NumberField.Units.rank` (`NumberTheory/NumberField/Units/DirichletTheorem.lean`), `riemannZeta_neg_nat_eq_bernoulli` (`NumberTheory/LSeries/HurwitzZetaValues.lean`), `Bernoulli.vonStaudt_clausen` (`NumberTheory/Bernoulli.lean`), Tau Ceti `Set.jointEval_injective` (`Algebra/MonoidAlgebra/CharGroupRing/Basic.lean`).
- Record: no heading, layer, item or Lean declaration removed or retitled. Id 4.5 is skipped because the README writes it as a source number ("Lemma 4.5", "(4.5)"), and no roadmap cites IntegralIwasawaTheory §4.5.
- Dependency check: `depcheck: 31 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged since `9c39f15` and elaborates with 20 warnings, all `declaration uses sorry`, and no `set_option`. The elaborated `#check` signatures of its 30 declarations show no dropped section binder, and none of them changed.
- The new text has no gap token, contract wording or hidden characters.
- Downstream use: ArithmeticKTheoryPartII §8.6 nonvanishing, 3 clauses: odd p and odd m < p → §12.7 hypotheses; `H²_et(ℤ[1/p],ℤ_p(m+1))≠0` → `bernoulliNumerator_iff_H2_ne_zero`; p ∣ num `B_{m+1}` → Mathlib `bernoulli`.
- Downstream use: InertAnticyclotomicCMMainConjecture §4.3 Leopoldt hypothesis, 3 clauses: K imaginary quadratic → §4.6 k; finite subextension of `K₀(E[p^∞])`, abelian over K → §4.6 M; δ(M,p) = 0 → §2.2 definition.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology and ArithmeticKTheory, on main and at the open heads. Nothing is shared. Herbrand–Ribet for the class-group eigenspace stays with CyclotomicClassGroupsAndStickelberger, and the K-group orders with ArithmeticKTheory. The étale H² criterion is this roadmap's, a case of its §12.3. EllipticCurvePeriodsAndModularParametrizations cites Brumer by locator only and states no target. No open pull request states either new statement.

Source independence: changed passages only. 7 passages (three of §4.6, three of §12.7, one Check) compared with 2 sources (Sharifi pp. 33–36, Kolster 2009 pp. 13–15); none shared beyond forced formulae. The largest share in the changed passages is Brumer 1967, 1 of 1 locator, and it is not readable. No layer is added, removed or reordered, so no arrangement was compared.

Research link: §4.6 is Brumer's 1967 theorem (Leopoldt for abelian extensions of imaginary quadratic fields), an input of the inert anticyclotomic CM main conjecture through Billot 1986 (InertAnticyclotomicCMMainConjecture §4.3). §12.7 is the odd p-part of the cohomological Lichtenbaum formula for ℚ (Kolster 2009, Cor. 3.4), used for Feng–Galatius–Venkatesh 2022, Theorem 8.1. Rests on the README's consumers, Sharifi p. 35 and Kolster p. 15.

## Not verifiable

- Brumer, Mathematika 14 (1967), 121–124: paywalled, and no legal copy is in the sources cache. Its content, as §4.6 uses it, is confirmed by Sharifi, Theorem 1.5.21, which attributes it to Brumer.
- Rognes–Weibel, Appendix A (the dyadic case of §12.3, used only in the fourth Check of §12.7): not in the cache and not re-read. The value it gives, order 2 for `H²_et(ℤ[1/2],ℤ₂(2))`, was recomputed from `v₂(ζ(−1))+v₂(24)=1`.

Automatic checks set aside as false positives: the four reported uses of `sorry` inside a definition or instance of `Suggested.lean` are proofs of propositions (closedness and openness of the layer subgroup, and the `Prop`-valued classes `IsAbelianGalois` and `FiniteDimensional`), so no data is admitted; they lie in text this change does not touch.

## Source issues

- none

## For the human reviewers

- **Not tested.** Brumer 1967, the only source the changed passages cite, could not be read (paywalled). The wording of §4.6 was compared with Sharifi's account of Brumer's proof (pp. 34–36) instead.
- **Licence.** Kolster 2009, read to check §12.3 and §12.7, is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page. The README's link calls it "Author notes".
- **Licence (unchanged since main, raised before).** `MvZpExtension` in `Suggested.lean` agrees with `acmepjz/lean-iwasawa` (Apache 2.0). The Rubin reference links a 1999 draft on `swc-math.github.io`, which is neither the author's page nor the publisher's.
