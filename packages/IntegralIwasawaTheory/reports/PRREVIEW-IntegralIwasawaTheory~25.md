# Review of IntegralIwasawaTheory (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `9c39f15`. The change is two new units, §4.6 (Leopoldt for finite abelian extensions of an imaginary quadratic field) and §12.7 (the order of `H²_et(ℤ[1/p],ℤ_p(n))` and the Bernoulli-numerator criterion), three list lines and one corrected sentence. Both units are mathematically correct: each proof step and every Check was recomputed, the citations resolve, and no layer or item of `main` is lost. Accepted, with two small corrections and one format note, none blocking; they are the three remarks of the previous review, since this folder has not changed since then. One source (Brumer 1967) could not be read, which the human reviewers should note.

## C01 — Neither new unit cites the readable source that states it, though the README already gives both locators

A reader checking §4.6 is sent only to Brumer's four-page Mathematika article, which is behind a paywall, and §12.7 has no locator. Sharifi, Proposition 1.5.20 (p. 35) states `imagQuadAbelian_unitRepresentation` for every abelian extension of an imaginary quadratic field, and Theorem 1.5.21 with its proof (pp. 35–36) states `imagQuadAbelianLeopoldt` and runs the resolvent and matrix-rank argument of §4.6. Kolster 2009, Theorem 3.3 and Corollary 3.4 (p. 15), at F = ℚ and χ = 1, is the first display of `rational_specialValueEuler`. The README already uses these locators in §§4.3–4.4 and §12.3. Adding "(Sharifi, Proposition 1.5.20 and Theorem 1.5.21 with proof, pp. 35–36)" after the statements of §4.6 (line 789) and "(Kolster 2009, Theorem 3.3 and Corollary 3.4, p. 15)" after the first display of §12.7 (line 1980) would make both units checkable.

## C02 — The description says two existing sentences of suppliers are corrected; it lists three, and the head changes three

Under "What this does" and again under "Notes for review" the description says "Two existing sentences of suppliers are corrected". The note then lists three: the Layer 4 Dependencies of IntegralIwasawaTheory, the Scope of Polylogarithms, and KatoEulerSystems' sentence on EllipticCurveModularityPartII ("through its own supplier contract with `PadicFamilies`" became "from 2.0"). "Three existing sentences" would be right in both places. What the description says about this folder (§§4.6 and 12.7, the corrected Layer 4 sentence, the two consumer entries) agrees with the head.

## N01 — The last Check of §12.7 tests oddness only outside the stated range of n

The fourth Check of §12.7 (line 1991) takes p = 2 and n = 2, which the bound `2≤n≤p−1` already excludes (the range is empty at p = 2). Oddness is used in the second display of `rational_specialValueEuler`; a Check that would test it there: at p = 2, `#H⁰(ℚ,ℚ₂/ℤ₂(n))=2^{2+v₂(n)}` for even n (8 at n = 2, as `w₂(ℚ)=24`), not `2^{1+v₂(n)}`.

## Verified sound

The previous review, at `329dc8e`, had no finding. Its two small corrections and its format note are not repaired (the folder is unchanged since that head, and the description still says "Two"); they are C01, C02 and N01 above.

Of the seeded sample, §4.2 and §4.4 lie in text the change relies on (§4.6 uses `algebraicLog_kernel`, `bakerBrumer_algebraicNumbers` and the argument of §§4.3–4.4) and were checked against Sharifi; the other thirteen targets lie in untouched text the change does not affect.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 `imagQuadAbelianLeopoldt` | M = k; #G = 2; k = ℚ(√−23), M its Hilbert class field | r = 0 with empty matrix; `A=[[x,−x],[−x,x]]` of rank 1 iff x ≠ 0; degree 6, 3 complex places, r = 2 = #G−1, Gal(M/ℚ) ≅ S₃ | true for every p, including 2 | C01 |
| §4.6 unit representation | G simply transitive on #G complex places; real quadratic k′ with M = k′ | both sides of dimension #G−1; for k′ unit rank 1 against `ℚ[G]/ℚN_G=0` | true; Sharifi Prop. 1.5.20, p. 35 | none |
| §4.6 rational independence of `log_p(ισα)`, σ ≠ 1 | a unit with zero logarithm: `u^N=ζp^k` and `|u|_p=1` | k = 0, so u is a root of unity; equal exponents with n₁ = 0 force all n_σ = 0 | true | none |
| §4.6 resolvent | substitute `L₁=−Σ_{σ≠1}L_σ`; #G = 2, χ(σ) = −1 | `Σ_{σ≠1}(χ(σ)⁻¹−1)L_σ`, coefficients algebraic, not all 0; value `x+x=2x` | true; same reduction in Sharifi p. 36 | none |
| §4.6 matrix `A=(log_p(ιτσα))` | `(Av)_τ` for `v=(χ(σ))_σ` | `Σ_σ L_{τσ}χ(σ)=χ(τ)⁻¹Σ_g χ(g)L_g`; factor 0 for χ = 1, nonzero otherwise (resolvent of χ⁻¹) | rank #G−1 = r | none |
| §4.6 transfer to the matrix of §4.1 | rows ιτ: #G of the 2#G embeddings; columns σα span finite index | rank A ≤ rank of the d-by-r matrix ≤ r, and rank A = r | full rank; Sharifi Rem. 1.5.16, p. 33 | none |
| §4.2 `bakerBrumer_algebraicNumbers` (sample; used by §4.6) | Sharifi Thm 1.5.17 is for p-adic units; README for nonzero algebraic numbers | `log α=N⁻¹log u` with u a unit reduces the general case to units | supported; p. 33 | none |
| §4.4 `abelianLeopoldt` (sample; route reused by §4.6) | Thm 1.5.21 printed pp. 35–36; Lemma 1.4.12 printed p. 26 | statement and CM reduction as cited | supported | none |
| §12.7 `rational_specialValueEuler` | (p,n) = (3,2), (3,6), (5,10), (5,20), (7,6), (691,12) | `v_p(ζ(1−n))+v_p(#H⁰)` = −1+1, −2+2, 0+0, −2+2, −1+1, 1+0 | all ≥ 0; 691 gives order 691 | C01 |
| §12.7 `#H⁰(ℚ,ℚ_p/ℤ_p(n))` | (p−1)∣n with u = 1+p; (p−1)∤n with u a primitive (p−1)-th root of unity | `v_p(u^n−1)=v_p(n)+v_p(u^{p−1}−1)=v_p(n)+1`; `u^n≠1` reduces to a unit minus 1 of valuation 0 | `p^{1+v_p(n)}` or 1 | N01 |
| §12.7 restriction onto Δ-invariants | `cor∘res=p−1`; `res∘cor=N_Δ` | p−1 is a unit of ℤ_p; N_Δ is p−1 on invariants | isomorphism | none |
| §12.7 `bernoulliNumerator_iff_H2_ne_zero` | (691,12), (3,2), (7,6), (37,32), (5,10) out of range | nonzero and 691∣691; zero and numerator 1; zero and numerator 1; nonzero and 37∣numerator; zero although 5∣5 | iff holds in range; bound needed | none |
| Mathlib inputs of §12.7 | `riemannZeta_neg_nat_eq_bernoulli` at k = n−1 odd; `Bernoulli.vonStaudt_clausen` at 2k = p−1 | `ζ(1−n)=−B_n/n`; `B_{p−1}+1/p+Σ1/q∈ℤ`, so `v_p(B_{p−1})=−1` | as the README paraphrases | none |
| §12.3 and §10.5 at F = ℚ, χ = 1 | `χ(c)=1=(−1)^n`; S = {p,∞} | n even; ψ = ωⁿ; d_χ = 1; `1−p^{n−1}` a unit; χ⁻¹ = χ | hypotheses cover the use; Kolster 2009 Thm 3.3, p. 15 | none |
| Layer 4 Dependencies sentence | "only for abelian extensions of ℚ" against §4.6 | false once §4.6 stands; the new sentence names both cases | correct | none |
| Downstream consumer lines | ArithmeticKTheoryPartII §§3.5, 8.6; InertAnticyclotomicCMMainConjecture §4.3 | both cite §12.7 (Needs of 3.5 and 8.6); §4.3 cites §§2.2, 4.6 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.7 | ProfiniteCohomology Layer 6 | yes, on main | yes: §6.3 gives `cor∘res=(G:U)` on H⁰, H¹, H²; §6.4 (Mackey) gives `res∘cor` as the sum of conjugates | degree 2 is covered |
| Layer 12 Dependencies | ProfiniteCohomology Layer 6 | yes, on main | yes, as above | appended sentence |
| Downstream consumers | ArithmeticKTheoryPartII §§3.5, 8.6 | yes, at this head | consumer line, not a supplier | both cite §12.7 |
| Downstream consumers | InertAnticyclotomicCMMainConjecture §4.3 | yes, at this head | consumer line, not a supplier | cites §§2.2, 4.6 |

- Source locators checked against the text: 9 (Sharifi Def. 1.5.14, Prop. 1.5.15, Rem. 1.5.16, Thm 1.5.17, Prop. 1.5.18, Lemma 1.5.19, Prop. 1.5.20, Thm 1.5.21 with printed pages 33–36, Lemma 1.4.12 p. 26; Kolster 2009 Props 3.1–3.2, Thm 3.3, Cor. 3.4, printed pp. 14–15).
- Library declarations opened at the pins: `Bernoulli.vonStaudt_clausen` (`Mathlib/NumberTheory/Bernoulli.lean`), `riemannZeta_neg_nat_eq_bernoulli` (`Mathlib/NumberTheory/LSeries/HurwitzZetaValues.lean`), `NumberField.Units.rank` (`Mathlib/NumberTheory/NumberField/Units/DirichletTheorem.lean`), each also elaborated with `#check`; Tau Ceti `Set.jointEval_injective` (`TauCeti/Algebra/MonoidAlgebra/CharGroupRing/Basic.lean`), read in the source.
- Record: no heading, layer, item or Lean declaration is removed or retitled; both units stand at the end of their layers. Id 4.5 is passed over because the README writes "(4.1)–(4.5)" as a source's equation numbers.
- Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged since `9c39f15`; it elaborates with 20 warnings, all `declaration uses sorry`, and has no `set_option`. No declaration changed, so the elaborated signatures were not compared again.
- The added text has no gap token, contract wording, HTML comment or hidden character; no file outside the pull request's own folders is changed.
- Downstream use: ArithmeticKTheoryPartII §8.6, 3 clauses: odd p and odd n_i < p → hypotheses of §12.7 with n = n_i+1; `H²_et(ℤ[1/p],ℤ_p(n))≠0` → `bernoulliNumerator_iff_H2_ne_zero`; p ∣ numerator of `B_n` → Mathlib `bernoulli`.
- Downstream use: InertAnticyclotomicCMMainConjecture §4.3, 3 clauses: K imaginary quadratic → k of §4.6; finite subextension abelian over K → M of §4.6; δ(M,p) = 0 → definition of §2.2.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger and SelmerIwasawaCohomology; nothing shared. Herbrand–Ribet on class-group eigenspaces stays with CyclotomicClassGroupsAndStickelberger; SelmerIwasawaCohomology §4.18 uses the defect of §2.2 and states no theorem that Leopoldt holds for a class of fields; the roadmaps on main that mention Leopoldt over imaginary quadratic fields take it as a hypothesis or cite it, and none states it. Neither pinned library has it.

Source independence: changed passages only; 7 passages (four of §4.6, three of §12.7) compared with 2 sources (Sharifi pp. 33–36, Kolster 2009 pp. 14–15), none shared beyond forced formulae; largest share in the changed passages Brumer 1967, 1 of 1 locator, not readable; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §4.6 is Brumer's 1967 theorem, used through Billot 1986 in the inert anticyclotomic CM main conjecture (InertAnticyclotomicCMMainConjecture §4.3). §12.7 is the odd part of the cohomological Lichtenbaum formula for ℚ (Kolster 2009, Corollary 3.4), used for Feng–Galatius–Venkatesh, Theorem 8.1 (ArithmeticKTheoryPartII §8.6). Rests on the README's consumer lines, Sharifi p. 35 and Kolster p. 15.

## Not verifiable

- Brumer, Mathematika 14 (1967), 121–124: paywalled, no legal copy in the sources cache. What §4.6 takes from it was confirmed in Sharifi, Theorem 1.5.21 and its proof, which attributes it to Brumer.
- Rognes–Weibel, Appendix A (the dyadic case of §12.3, used only by the fourth Check of §12.7): not read. Its value, order 2 for `H²_et(ℤ[1/2],ℤ₂(2))`, was recomputed as `v₂(ζ(−1))+v₂(24)=−2+3=1`.

Automatic checks set aside as false positives: the four reported uses of `sorry` inside a definition or instance of `Suggested.lean` are proofs of propositions (closedness and openness of the layer subgroup, and the `Prop`-valued classes `IsAbelianGalois` and `FiniteDimensional`), so no data is admitted; they lie in text this change does not touch.

## Source issues

- none

## For the human reviewers

- **Not tested.** Brumer 1967, the only source the changed passages cite (README §4.6, line 789), could not be read (paywalled). The wording of §4.6 was compared with Sharifi's account of the proof (pp. 33–36) instead.
- **Licence.** Kolster 2009, read to check §12.3 and §12.7, is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page; the README's reference list (line 2090) labels the link "Author notes".
