# Review of SchemeAndStackFoundations (pull request #7710 at 8de18a3)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 194 changed lines since `23bf059`. The change adds §0.32 (monomial bases along `x_i ↦ x_i^R`), §0.33 (frames of finite locally free direct images) and §2.26 (the two-lattice sequence); I recomputed every statement and Check, opened every cited library declaration at the pins and read the Stacks lemmas of §2.26. The mathematics of all three sections is correct, and the previous finding on clause (ii) of §0.32 is repaired. One finding blocks: clause (i) of §0.32 is still set as a target, although the pinned Tau Ceti proves it (`MvPowerSeries.free_expand`), and the Frobenius case of (iv) is there too. There is one format note, and nothing is left for a human to decide.

## R01 (P2) — Clause (i) of §0.32 asks for a power-series decomposition that the pinned Tau Ceti already proves

An implementer who follows §0.32 would prove the residue-class decomposition of power series a second time, and the section tells the reader that Tau Ceti supplies only the polynomial and Laurent cases. Clause (i) (line 2677) sets "`A[[x_1, …, x_m]]` is free over its subring `A[[x_1^R, …, x_m^R]]`" as a target, and the route (line 2697) proves it by grouping coefficients by the residues of the exponents, citing only Mathlib's `MvPowerSeries.expand` and its order lemmas.

At the pin, `TauCeti/RingTheory/MvPowerSeries/Frobenius.lean` has `MvPowerSeries.free_expand`: for a commutative ring `R`, a finite type `σ` and any `p ≠ 0` (not only a prime), `R⟦X_σ⟧` is free over itself through `expand p`. Its proof is exactly the bijection `(g_ν) ↦ Σ_ν X^ν·expand(g_ν)` over the exponent vectors `ν` with `ν i < p`, and the coefficient identity behind it is the public `MvPowerSeries.coeff_sum_monomial_mul_expand` (`TauCeti/RingTheory/MvPowerSeries/Expand.lean`): the coefficient of such a sum at `p·μ + ν` is the coefficient of `g_ν` at `μ`. The same file has `MvPowerSeries.free_frobenius`: over a perfect ring of characteristic `p`, `R⟦X_σ⟧` is free over its Frobenius, which is the last step of (iv) for `R = p`. The section's *Needs:* line (line 2723) names neither.

The smallest repair is the one made for clause (ii): say in the opening paragraph that the power-series case is Tau Ceti's, naming `MvPowerSeries.free_expand` and `MvPowerSeries.coeff_sum_monomial_mul_expand`; keep as the target of (i) only what the library does not state, the named basis on the monomials with exponents `< R` (the library's conclusion is freeness, the basis being inside its proof); cite `MvPowerSeries.free_frobenius` in (iv), where the target that remains is the identification `k[[T]] ≅ Ô_{X,x}` and the passage from `p` to a power `R` of `p`; and add the three names to the *Needs:* line.

## Deferred findings

- D01 — stands

## N01 — The flat-excision locator of §2.26 would be safer with its tags

Line 6856 repeats §2.7's "Stacks, Lemmas 47.10.3, 47.9.7" without tags, while the next citation carries one (`0A6R`). In the chapter as I read it, Lemma 47.9.7 is tag 0AM0 (flat `A → B` with `A/I = B/IB`), Lemma 47.10.3 is tag 0956 (the Čech complex computes `RΓ_I` over a Noetherian ring), and the base-change statement proper is Lemma 47.9.3 (0ALZ), with its Noetherian form 47.10.4 (0957). The step is supported either way; writing the tags would keep the locator fixed when the chapter is renumbered.

## Earlier findings

- R01 — repaired: the opening of §0.32 now reads "The one-variable Laurent decomposition is Tau Ceti's as well, over any commutative semiring", names `LaurentSeries.contract`, `sum_single_mul_expand_contract`, `contract_eq_of_sum_eq`, `contract_expand_mul`, `order_expand` and `Level.basis`, and the *Needs:* line lists them. The same defect for clause (i) is R01 of this report.
- C01 — not repaired: deferred (D01)
- C02 — repaired: the Check now opens "Let `R ≥ 2` and `A ≠ 0`" and states the case `R = 1`.
- N01 — repaired: the title is "Monomial bases over R-th powers of the variables".
- N02 — repaired: §0.33 names `AlgebraicGeometry.Scheme.Modules.pushforwardBaseChange` as the morphism and `isIso_pushforwardBaseChange_app_of_isAffineHom` as its invertibility.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.32 (i) power series over the image of `expand` | `A = ℤ`, `m = 1`, `R = 2`, `f = 1+x+x²+x³`; infinitely many variables, `R = 2` and `R = 1` | `f = (1+y) + x(1+y)`, `y = x²`, unique; `Σx_i` has infinitely many components for `R = 2`; for `R = 1` basis `{1}` | true; equals Tau Ceti `MvPowerSeries.free_expand` (finite `σ`, any `p ≠ 0`) | R01 |
| §0.32 (ii) Laurent basis | `A = k`, `R = 2`, `f = x^{−1}` | `g_0 = 0`, `g_1 = y^{−1}`; `coeff_sum_single_mul_expand` at `2·(−1)+1` gives coefficient of `g_1` at `−1`, `= 1` | true; cited to Tau Ceti | none |
| §0.32 (ii) truncation | `A[x]/(x⁴)`, `R = 2`; `A[x]/(x⁵)` | basis `1, x` over `A[y]/(y²)`, `4 = 2·2`; image of `A[x²]` in `A[x]/(x⁵)` has dimension `3`, and `3 ∤ 5` | true; negative Check true | none |
| §0.32 (ii) order clause | `R = 2`, `g = y^{−1}`, `m = −1, 0`; general `0 ≤ e < R` | order `−1 ≥ −2` and `−1 ≥ −1`; `m = 0`: `−1 < 0` both sides; `k ≤ m−1 ⇒ Rk+e ≤ Rm−1`, `k ≥ m ⇒ Rk+e ≥ Rm` | true over any `A` | none |
| §0.32 (iii) two variables | `A = k`, `R = 2`, `n = 1`; `n = 2` | basis `1, t, x, xt` over `k((t²))`, dim `4`; `n = 2`: rank `2` over `k((t))[y]/(y²)`, times `2` for `t`, `= 4` | true | none |
| §0.32 (iv) smooth rational point | plane, char `2`, perfect `k`; `k = 𝔽_p(s)`, line; `R = 1 = p⁰` | rank `4 = 2²`, basis `1, u, v, uv`; non-perfect: rank `p·[k:k^p] = p²`; `R = 1`: rank `1`; route: `C/𝔪^n` has length `Σ dim 𝔪_B^i/𝔪_B^{i+1}`, free of rank `1` | true; perfect hypothesis needed | R01 (cite `free_frobenius`) |
| §0.33 pushforward_frame | `k[t] → k[t][u]/(u²)`, `M = O²`; `f = id` | frame `e₁, ue₁, e₂, ue₂`, rank `4 = 2·2`; `e₁, e₂` span rank `2`; identity: `D = {∗}`, frame `e` | true | none |
| §0.33 projectionFormula_frame | same, `N = O_Y`, `n = 1` | `(b_d e_i) ⊗ 1 ↦ b_d(e_i ⊗ 1)`, `4 × 4` identity; Tau Ceti iso has source `f_*F ⊗ E`, target `f_*(F ⊗ f^*E)`, same direction | true | none |
| §0.33 baseChange_frame | `k[t] → k`, `t ↦ 0` | `X′ = Spec k[u]/(u²)`, four columns a `k`-basis; library theorem needs `IsAffineHom f`, `M` quasi-coherent: both hold for finite `f`, locally free `M` | true | none |
| §2.26 twoLattice_exact, coker | `ℙ¹`: `S = {∞}`, `O` and `O(−2∞)`; `S = {0, ∞}`; double line in `ℙ²`; `S = ∅`, `X` affine | kernel `k`, cokernel `0`; kernel `0`, cokernel `⟨u⟩`, `h¹ = 1`; kernel `k`, cokernel `0`; double line: `k[u^{−1}] ∩ k[[u]] = k`, `u^{−1}k[u^{−1}] ∩ k[[u]] = 0`, `χ = 1 = 0 + 1`; `S = ∅`: `H⁰ = E(X)`, `H¹ = 0` | true | none |
| §2.26 twoLattice_vanishing | doubled-origin plane; `ℙ¹`, `S = ∅`, `O(−2)` | `H² ≅ H¹(𝔸² ∖ 0, O) ≠ 0`, excluded: `dim Ô_s = 2`, `V(f)` has codimension `≤ 1`; `h¹ = 1`, excluded: `U = ℙ¹` not affine | hypotheses exclude both | none |
| §2.26 local step | `Ê → Ê[1/f]`, `f` nonzerodivisor | `H⁰ = ker = 0`, `H¹ = Ê[1/f]/Ê`, no higher terms (one generator); `H^i_S = 0` for `i ≠ 1` | true (Stacks 47.9.1, 47.9.7) | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | SchemeAndStackFoundations §0.8 | yes | yes | étale coordinates at a smooth point, with `SmoothOfRelativeDimension.exists_etale_affineSpace` |
| §0.33 | SchemeAndStackFoundations §0.4 | yes | yes | direct images of quasi-coherent modules |
| §2.26 | SchemeAndStackFoundations §2.6 | yes | yes | vanishing of higher quasi-coherent cohomology on affines |
| §2.26 | SchemeAndStackFoundations §2.7 | yes | yes | localisation triangle, excision, module comparison, flat excision |

- Source locators checked in the Stacks chapter on dualizing complexes: Lemma 47.9.1 (0A6R; `stacks-project` chapter text line 589), Lemma 47.9.7 (0AM0; line 714), Lemma 47.9.3 (0ALZ; line 662), Lemmas 47.10.3 and 47.10.4 (0956, 0957; lines 827, 843). They support §2.26 as written.
- Library declarations opened at the pins (25): Tau Ceti `RingTheory/LaurentSeries/Ramified.lean` (`expand`, `order_expand`, `contract`, `coeff_sum_single_mul_expand`, `sum_single_mul_expand_contract`, `contract_eq_of_sum_eq`, `contract_expand_mul`), `LaurentSeries/Level/Basis.lean` (`basis`, `basis_apply`), `MvPolynomial/Expand.lean` (`basisExpand`), `Polynomial/ExpandBasis.lean`, `MvPowerSeries/Frobenius.lean` and `MvPowerSeries/Expand.lean` (R01), `RingHom/Free.lean`, `VectorBundle/Pushforward.lean`, `VectorBundle/ProjectionFormula.lean`, `Modules/Pushforward/BaseChange.lean`, `Modules/Quasicoherent/Pushforward/BaseChange.lean`, `Cohomology/Affine.lean`; Mathlib `MvPowerSeries.expand`, `MvPowerSeries.order_expand`, `PowerSeries.order_expand`, `Module.Basis.smulTower`, `Algebra.IsUnramifiedAt.map_eq`, `Module.free_of_flat_of_isLocalRing`. Every name on the three *Needs:* lines exists under the namespace written.
- Seeded sample: none of the fifteen sampled targets lies in a passage the change adds or affects; the README flags no locator as unverified in the added text.
- Dependency check output: `depcheck: 87 roadmaps, 365 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against 23bf05930741 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) ends with 66 `sorry` warnings and nothing else. The change adds no Lean declaration, so there was no signature to compare and no one-tactic probe to run.
- Placement and record: §§0.32–0.33 follow §0.31 and §2.26 follows §2.25, each before its layer's `### Examples`; 194 insertions, 0 deletions; no layer or item of the README at the merge base is removed or retitled; no list line, record line or gap wording is added. No fingerprint of an existing unit changes.
- Overlap check: read RankGapsOnThickCrosses, ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencils and DivisorClassesOnSurfacesOverFiniteFields at their open heads (their additions to these layers: other subjects under the same ids, D01), and PurityForFlatCohomology, StackPointsAndResidualGerbes, FunctorOfPoints on main; the list by results is empty; a search of all open and main roadmaps for the two-lattice sequence, frames of direct images and freeness over expansions found no second owner. Nothing shared. The description states the pull requests that change this folder and their order.
- Pull request text: the description says the folder receives "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes", which the head bears out.
- Downstream use: RankGapsOnThickCrossesPartII 8.2, 2 clauses: tile bijection → §0.32 (iii); order equivalences → §0.32 (ii); 8.5, 3 clauses: setting → §2.26 hypotheses; exact sequence → *twoLattice_exact*; naturality → §2.26.

Source independence: changed passages only. The three added sections were compared with the five Stacks lemmas above and with the module docstrings of six Tau Ceti files (Ramified, Level/Basis, MvPowerSeries/Frobenius, MvPolynomial/Expand, ProjectionFormula, Pushforward/BaseChange); none shared beyond formulas. Largest share of the added locators: Stacks project, 3 of 3. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: README overview: this roadmap is the scheme and cohomology base of the arithmetic roadmaps. The three sections serve RankGapsOnThickCrossesPartII's principal law (Laurent jets on thickened curves), on its route to the Tate conjecture for divisors over finite fields. §2.26 is local cohomology (Stacks §§47.9–47.10), and §0.32 (iv) is Cohen's structure theorem at smooth rational points.

Scope: mainstream mathematics — standard scheme theory and commutative algebra. The roadmap's refereed base text is EGA IV₃ (Publ. Math. IHÉS 28, 1966, pp. 5–255, read on Numdam). The added sections derive from Stacks Lemmas 47.9.1, 47.9.7 and 47.10.3 (read in the book) and from Cohen's structure theorem.

## Not verifiable

- nothing in the changed passages

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
