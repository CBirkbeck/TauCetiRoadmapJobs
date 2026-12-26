# Review of CompactOperators (pull request #8480 at 872a870)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 23 changed lines since `9f030c7`. Changes are needed: the one change, the new §1.8 (the determinant bound with weights on rows and columns), is true and its route and Checks are correct, but the pinned Tau Ceti already proves exactly this statement as `Matrix.norm_det_le_prod_mul_prod`, with its principal-minor consequences, so the section must be cited from the library and not added. There is one finding, no small correction and no format note; nothing new is left for a human beyond the provenance and Coleman points already recorded.

## R01 (P2) — §1.8 restates a theorem the pinned Tau Ceti already proves, so the addition should be a citation of the library

A supplier addition is made only for a statement that no roadmap, Mathlib or Tau Ceti already states; an implementer handed §1.8 has nothing to prove, and the consumer waits on a section of this roadmap for a result it can cite today.

At the pin, `TauCeti/Analysis/Matrix/Ultra/Basic.lean` has `Matrix.norm_det_le_prod_mul_prod`: over an ultrametric seminormed commutative ring with `‖1‖ = 1`, `‖A i j‖ ≤ c i * d j` for all entries gives `‖det A‖ ≤ (∏ i, c i) * ∏ j, d j`, with no sign condition on `c`, `d`, proved by the Leibniz route that §1.8 describes. The same file has the row case (`Matrix.norm_det_le_prod_of_norm_le`), the principal-minor form `Matrix.norm_principalMinor_le_prod_mul` (bound `∏ i ∈ s, c i * d i`) and the weight form `Matrix.norm_principalMinor_le_zpow` (`‖A i j‖ ≤ σ ^ (w i - w' j)` gives `σ ^ ∑ i ∈ s, (w i - w' i)`), which is the last sentence of §1.8. I checked this by elaboration: the statement of §1.8 (line 588 onwards), written over a `NormedCommRing` with `NormOneClass` and `IsUltrametricDist`, closes with `simpa [Finset.prod_mul_distrib] using Matrix.norm_det_le_prod_mul_prod h`, and its principal-minor consequence is `Matrix.norm_principalMinor_le_prod_mul h S` verbatim. §1.8 names only the absolute-value forms `Matrix.abv_det_le_prod_of_le` and `Matrix.abv_det_le_prod_of_le'` and so reads as if the weighted norm form were missing from the library.

The smallest repair: remove §1.8 (this folder then has no change in the pull request), and in ActivationOfProjectedProductsPartIII cite Tau Ceti `Matrix.norm_det_le_prod_mul_prod` where it now cites CompactOperators §1.8 (its §1.3(b), the *Needs:* line of 1.3, the Layer 1 Dependencies, the scope paragraphs and the entry under its supplier contracts, which moves to the Tau Ceti list). The existing sentence of §1.1 that asks for "the two-sided bound used in §4.4" is this roadmap's own item and stays; naming the three Tau Ceti declarations there is a matter for a separate change to this roadmap, not for a supplier addition, which may not alter an old line.

## Previous findings

The previous review, at this same head, had no finding and one format note (the Downstream consumers section does not name the roadmap that uses §1.8). It is not repaired, and R01 supersedes it: with §1.8 removed there is no consumer line to add. That review reported that no weighted form exists in Tau Ceti; it searched the absolute-value file only, and the norm form is in `TauCeti/Analysis/Matrix/Ultra/Basic.lean`.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.8, `‖det M‖ ≤ ∏ a i·b i` | `ι` empty; singleton; Lean probe against the pinned Tau Ceti | empty: `‖1‖ = 1 ≤ 1`; singleton: `‖m‖ ≤ a·b`; probe closes by `Matrix.norm_det_le_prod_mul_prod` plus `Finset.prod_mul_distrib`, without `a, b ≥ 0` | true; already in Tau Ceti | R01 |
| §1.8 route | term `sign π · ∏ M (π i) i`, `π` a transposition on two indices | `‖−M₁₀M₀₁‖ ≤ a₁b₀·a₀b₁ = a₀b₀·a₁b₁`; sum of two terms ≤ max by ultrametricity; same steps as the Tau Ceti proof | correct | none |
| §1.8, `b ≡ 1` and `a ≡ 1`; Tau Ceti absolute-value names | `Matrix.abv_det_le_prod_of_le` (`abv (A i j) ≤ b i`), primed (`≤ b j`) | row form gives `∏ b i`, column form `∏ b j`; primed proved by Leibniz, unprimed by transposing | names and order correct | none |
| §1.8 two-sided specialisation | `σ = 1/p`, `S = {0,1}`, `w = (0,2)`, `w' = (0,1)`, `N = [[1,1],[p²,p]]` | entry bounds `1, 1, σ², σ`; `σ^max(t,0) ≤ σ^t` since `max(t,0) ≥ t`, `σ < 1`; `‖det N‖ = ‖p − p²‖ = 1/p = σ^(0+1)` | true, attained; is `Matrix.norm_principalMinor_le_zpow` for integer weights | R01 |
| §1.8 Check 1, `M = [[1,1],[p,2p]]`, `a = (1, 1/p)`, `b = (1,1)` | `p = 2`, `p = 3` | `p = 2`: `‖4‖ = 1/4 ≤ 1/2`, `det = 2`, `‖2‖ = 1/2 = 1·(1/2)`; `p = 3`: `‖6‖ = 1/3 ≤ 1/3`, `det = 3`, `1/3 = 1/3` | true | none |
| §1.8 Check 2, over `ℝ` | `M = [[1,1],[−1,1]]`, `a = b = (1,1)` | `det = 1·1 − 1·(−1) = 2`; bound would be `1` | true | none |
| §4.4 two-sided Check (cited by §1.8) | `aᵢⱼ = p^max(2i − j, 0)`, `S = {0,1,2}` | `δᵢ = i`; minor bound `p^(−(0+1+2)) = p^(−3)`; `S = {0}`: `‖1‖ = 1 = p⁰` | consistent | none |
| Consumer use, ActivationOfProjectedProductsPartIII §1.3(b) | `a_i = exp p_i`, `b_j = exp(−q_j)` | `|C_ij| ≤ exp(p_i − q_j)` gives `|det C| ≤ exp(Σp − Σq)`; with `|det C| = 1`, `Σq ≤ Σp`; provided directly by `Matrix.norm_det_le_prod_mul_prod` over `WithAbs` | usable from Tau Ceti | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | no other roadmap (its *Needs:* is Mathlib `Matrix.det_apply`) | n/a | n/a | `Matrix.det_apply` exists at the pin in the form the route uses |
| ActivationOfProjectedProductsPartIII §1.3(b) | CompactOperators §1.8 | yes, at this head | yes | the pinned Tau Ceti states the same (R01) |

- Downstream use: ActivationOfProjectedProductsPartIII §1.3(b), `Σq ≤ Σp`, 4 clauses: `K` with `|·|` as an ultrametric normed ring with `‖1‖ = 1` → Mathlib `WithAbs.normedField`, `WithAbs.norm_eq_apply_ofAbs`; the weighted entry bound → its own hypothesis; `|det C| ≤ exp(Σp − Σq)` → Tau Ceti `Matrix.norm_det_le_prod_mul_prod` (or §1.8); `|det C| = 1` → Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one`.
- Source locators checked: 2. Serre1962 §5, Proposition 7 and the proof of 7(b), pp. 75–76 (Serre1962 lines 273–294: minors bounded by products of row maxima, the case `b ≡ 1`); Kedlaya2007 §3, Theorem 16, p. 5 (Kedlaya2007 lines 190–196, cited by the affected §4.4). §1.8 carries no locator; its route gives the derivation.
- Library declarations opened at the pins: Tau Ceti `Matrix.norm_det_le_prod_mul_prod`, `Matrix.norm_det_le_prod_of_norm_le`, `Matrix.norm_principalMinor_le`, `Matrix.norm_principalMinor_le_prod_mul`, `Matrix.norm_principalMinor_le_zpow` (`TauCeti/Analysis/Matrix/Ultra/Basic.lean`); `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'`, `Matrix.abv_det_eq_one_of_mul_eq_one` (`TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`); Mathlib `Matrix.det_le` (the factorial bound, not this one).
- Duplication and record: the README at the merge base has every layer and item of the head, numbering untouched; no roadmap on main or at an open head names the three Tau Ceti declarations or states the weighted bound; the duplicate is with the library (R01).
- Automatic checks: none failed. Run again here: `depcheck: 143 roadmaps, 713 edges, 0 problem(s)`; `sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the four folders the pull request names.
- Elaboration: `Suggested.lean` is unchanged and elaborates with 22 `sorry` warnings and nothing else; §1.8 adds no declaration. The pull request's text was read against the head: its sentence on the supplier additions describes this folder's change as it is.
- Overlap check: read PadicFunctionalAnalysis (main and the open head that also adds a §1.5), RestrictedPowerSeries and LocallyAnalyticDistributions (main); nothing shared. The doubled id PadicFunctionalAnalysis §1.5 concerns another folder of this pull request, whose description states the order.
- Filed text: none found.

Source independence: changed passages only; 4 passages compared (the statement and route of §1.8, its specialisation paragraph, its two Checks) with 2 sources (Serre1962 §5, pp. 75–76; Kedlaya2007 §3, p. 5), none shared; largest share Serre1962, 20 of 41 source mentions; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 1–3 are Serre's (1962) Fredholm–Riesz theory, extended by Coleman (1997) to Banach algebras of coefficients for families of modular forms; Johansson–Newton (arXiv v4, §§2.1–2.2) use it for extended eigenvarieties. §1.8 is the finite minor estimate behind the two-sided bounds of §4.4. Rests on the README summary and JohanssonNewton's abstract and §2.

Scope: mainstream mathematics — Serre, Publ. Math. IHÉS 12 (1962), venue read on the Numdam copy; Coleman, Invent. Math. 127 (1997), from its DOI, not read; Johansson–Newton, arXiv v4 of a published article. §1.8 rescales the row bound of Serre §5 (proof of Prop. 7(b)) and makes precise what §1.1 already asks.

## Filed text

Filed text: none found.

## Not verifiable

- Coleman 1997 (Invent. Math. 127), Appendix A3–A4: recorded as uncertified (paywalled) and not read. The change does not cite it.

## Source issues

- **Misprint** in Kedlaya2007 at §3, the sentence before Theorem 16, p. 5: the source calls the theorem the archimedean analogue of Weyl's inequality; it should say nonarchimedean, the section being over a nonarchimedean field; affects nothing.

## For the human reviewers

- Licence: the Provenance section of the README names W. Coram's PhD repository, whose `06_TwoSidedBound` file covers the subject of §1.8. §1.8 was not compared with that repository.
- Not tested: Coleman 1997 is paywalled and recorded as uncertified; the change does not rely on it.
