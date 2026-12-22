# Review of SchemeAndStackFoundations (pull request #7710 at cda49c5)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 173 changed lines since `23bf059`. The change adds three sections: §0.32 (monomial bases along `x_i ↦ x_i^R`), §0.33 (frames of finite locally free direct images) and §2.26 (the two-lattice sequence). I recomputed every Check and every statement, read the Stacks locators of §2.26 in the book, and opened each library declaration at the pins. All three sections are correct as stated, and their routes go through. One finding blocks: clause (ii) of §0.32 asks for the Laurent-series basis to be proved again, although the pinned Tau Ceti already proves it. There are two small corrections, one of them the id collision with other open pull requests that add to the same layers, and two format notes. Nothing is left for a human to decide.

## R01 (P2) — Clause (ii) of §0.32 asks for a Laurent-series decomposition that the pinned Tau Ceti already proves

As written, an implementer would prove again something the library already has. The section also understates what Tau Ceti supplies, even though it does cite Tau Ceti for the polynomial case (`TauCeti.MvPolynomial.basisExpand`). Clause (ii), at line 2671, sets "`A((x))` is free over `A((x^R))` on `1, x, …, x^{R−1}`" as a target. The route at line 2685 proves it by grouping coefficients by residue class, and at line 2689 it cites only Mathlib's power-series order lemmas.

At the pin, `TauCeti/RingTheory/LaurentSeries/Ramified.lean` already has all of this:
- It defines `LaurentSeries.contract`, the residue-class components.
- Over any commutative semiring it proves `LaurentSeries.sum_single_mul_expand_contract`: `f = Σ_{r<d} X^r · expand(contract f r)`.
- It proves `LaurentSeries.contract_eq_of_sum_eq` (the components are unique) and `LaurentSeries.contract_expand_mul` (linearity over the image of `LaurentSeries.expand`).
- It proves `LaurentSeries.order_expand` (`ord(expand g) = d·ord g`), the Laurent lemma that the order clause of (ii) uses.

Over a field, `TauCeti/RingTheory/LaurentSeries/Level/Basis.lean` packages these as the basis `TauCeti.LaurentSeries.Level.basis`, and `Level.basis_apply` shows its vectors are `1, u, …, u^{d−1}`. That covers the field case, which is the one the consumer uses (over `k` and `k((t))`).

The smallest repair: in (ii), say that the Laurent case is Tau Ceti's and name these declarations, as the section already names `basisExpand`. Keep as targets only:
- the packaging as a `Module.Basis` over a general commutative ring;
- the truncation `A[x]/(x^{Rn})`;
- the order clause.

Then add the names to the *Needs:* line.

## C01 — The new ids are also added to the same layers by four other open pull requests; the second to merge renumbers its addition and its citations

These other open pull requests add the same ids to SchemeAndStackFoundations:
- §0.32 and §0.33: the RankGapsOnThickCrosses pull request (#7685, which adds §§0.32–0.34: fibres and the projection formula, the diagonal of a universally injective morphism, and Frobenius on line bundles), the ResolutionInPositiveCharacteristic pull request (#7690, §0.32 on flat monomorphisms) and #4629 (§§0.32–0.34).
- §2.26: #7685 (§§2.26–2.29) and the TwistedBundlesAndHermitianPencils pull request (#7673, §2.26 on the ℓ-adic Kummer sequence).

The second to merge renumbers its addition and its citations. The merge order puts #7685 before this pull request, so these sections are likely to move to §0.35/§0.36 and §2.30 or later. The citations in RankGapsOnThickCrossesPartII would then follow, for example at its lines 140, 281, 288, 450, 464, 500–503, 1659, 2064 and 2342–2353.

## C02 — The Check "Finitely many variables in (i)" holds only for `R ≥ 2`

The section allows `R ≥ 1`. For `R = 1` the only basis monomial is `1`, and (i) holds in any set of variables: `Σ_i x_i = 1·(Σ_i x_i)`. The sentence about "a nonzero component at each of the monomials `x_i`" (line 2721) presupposes that each `x_i` is a basis monomial, which needs `R ≥ 2`. Adding "for `R ≥ 2`" would make the Check exact.

## N01 — The title of §0.32 says "over R-th powers", but clauses (i)–(iii) are over the image of `x_i ↦ x_i^R`

That image is the subring of `R`-th powers only in the setting of (iv). Over `ℤ` with `R = 2`, `(1 + x)² = 1 + 2x + x²` is not in `ℤ[[x²]]`. A title such as "Monomial bases along `x_i ↦ x_i^R`" would match all four clauses.

## N02 — In §0.33, the declaration named as "the base change isomorphism" is the theorem that it is invertible

Line 2751 names `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`. The morphism whose values on frames the section computes is `AlgebraicGeometry.Scheme.Modules.pushforwardBaseChange` (`TauCeti/AlgebraicGeometry/Modules/Pushforward/BaseChange.lean`). Naming both would point the reader to the map itself.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §0.32 (i) power series over the image of `expand` | `A = ℤ`, one variable, `R = 2`, `f = 1+x+x²+x³`; infinitely many variables with `R = 2` and `R = 1` | `f = (1+y) + x(1+y)` with `y = x²`, so the components are unique; `Σx_i` has infinitely many components when `R = 2`; when `R = 1` the module is free on `{1}` | true; Check needs `R ≥ 2` (C02) |
| §0.32 (ii) Laurent basis | `A = k`, `R = 2`, `f = x^{−1}` | `g_0 = 0`, `g_1 = y^{−1}`; same as Tau Ceti `contract`; field case is `Level.basis` | true; already at the pin (R01) |
| §0.32 (ii) truncation | `A[x]/(x⁴)`, `R = 2`; `A[x]/(x⁵)` | basis `1, x` over `A[y]/(y²)`, `4 = 2·2`; image of `A[x²]` in `A[x]/(x⁵)` is `span{1,x²,x⁴}` (dim 3), and 3 does not divide 5 | true; negative Check true |
| §0.32 (ii) order clause | `R = 2`, `g = y^{−1}`, `m = −1, 0`; general `0 ≤ e < R` | `ord_x = −1 ≥ −2` and `ord_y = −1 ≥ −1`; at `m = 0` both fail; `e + Ro ≥ Rm ⇔ o ≥ m` | true over any `A` (single monomial shift, no zero-divisor issue) |
| §0.32 (iii) two variables | `A = k`, `R = 2`, `n = 1, 2` | `n = 1`: basis `1, t, x, xt` over `k((t²))`, dim 4; `n = 2`: rank 4 over the image of `k((t))[x]/(x²)` (map injective since `2j < 4`) | true |
| §0.32 (iv) smooth rational point | plane over perfect `k`, char 2; `k = 𝔽_p(s)` on the line; `R = 1` | rank `4 = 2²` with basis `1,u,v,uv`; non-perfect: `s ∉ span`, rank `p·[k:k^p] = p²`; `R = 1`: identity | true; route checked: `B/𝔪^n → C/𝔪^n` free of rank 1 |
| §0.33 pushforward_frame | `X = Spec k[t][u]/(u²) → Spec k[t]`, `M = O²`; `f = id` | frame `e₁, ue₁, e₂, ue₂`, rank `4 = 2·2`; `e₁, e₂` alone span rank 2; identity gives `e` | true |
| §0.33 projectionFormula_frame | same, `N = O_Y`, `n = 1` | `(b_d e_i)⊗1 ↦ b_d(e_i⊗1)`: `4×4` identity; Tau Ceti iso is the braided composite `F ⊗ f^*E`, same direction | true |
| §0.33 baseChange_frame | `k[t] → k`, `t ↦ 0` | `X′ = Spec k[u]/(u²)`; four columns a `k`-basis; Tau Ceti theorem needs `IsAffineHom f`, `M` quasi-coherent (both hold) | true |
| §2.26 twoLattice_exact / coker | `ℙ¹`, `S={∞}`, `O`; `O(−2∞)`; `S={0,∞}`; double line `x²=0` in `ℙ²` | kernel `k` and cokernel 0; kernel 0 and cokernel spanned by `u` (`h¹=1`); kernel `k` and cokernel 0; kernel `k`, both cokernel parts 0, `χ = 0 + 1 = 1` | true |
| §2.26 twoLattice_vanishing | doubled-origin plane; `ℙ¹`, `S=∅`, `O(−2)`; isolated point with `E_s ≠ 0` | `H² ≅ H¹(𝔸²∖0,O) ≠ 0`, `dim O_{X,s}=2` (Krull excludes `f_s`); `h¹=1` but `U=X` not affine; nilpotent `𝔪̂` gives no nonzerodivisor `f_s` | hypotheses exclude all three |
| §2.26 choice of `f_s` | any `f, f′` with `V(f) = V(f′)` = closed point | nonzerodivisor on `Ê_s` ⇔ `𝔪̂ ∉ Ass(Ê_s)`, independent of the choice, so naturality in `E` is consistent | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | SchemeAndStackFoundations §0.8 | yes | yes | étale coordinates, Tau Ceti `SmoothOfRelativeDimension.exists_etale_affineSpace` |
| §0.33 | SchemeAndStackFoundations §0.4 | yes | yes | `f_*` of quasi-coherent is quasi-coherent |
| §2.26 | SchemeAndStackFoundations §2.6 | yes | yes | affine vanishing, Tau Ceti `subsingleton_cohomology_succ_of_isAffine` |
| §2.26 | SchemeAndStackFoundations §2.7 | yes | yes | localisation triangle, excision, module comparison, flat excision (Stacks 47.10.3, 47.9.7) |

- Source locators checked in the cached Stacks book: Lemma 47.9.1 (0A6R, p. 4038), Lemma 47.9.7 (0AM0, p. 4040) and Lemma 47.10.3 (0957, p. 4042). Each supports §2.26 as written; 0A6R is already cited in §4.11 of this README, and 47.10.3/47.9.7 at §2.7.
- Library declarations opened at the pins (15):
  - Tau Ceti: `MvPolynomial/Expand.lean` (`basisExpand`), `Polynomial/ExpandBasis.lean`, `LaurentSeries/Ramified.lean` (`expand`, `order_expand`, `contract`, `sum_single_mul_expand_contract`, `contract_eq_of_sum_eq`, `contract_expand_mul`), `LaurentSeries/Level/Basis.lean` (`Level.basis`), `VectorBundle/ProjectionFormula.lean`, `VectorBundle/Pushforward.lean`, `Modules/Pushforward/BaseChange.lean`, `Modules/Quasicoherent/Pushforward/BaseChange.lean`, `Cohomology/Affine.lean`, `LocalRing/CoefficientField.lean`, `RegularLocalRing/{Kunz,Frobenius,MvPowerSeries}.lean`.
  - Mathlib: `MvPowerSeries.expand`/`order_expand`, `PowerSeries.order_expand`, `Module.Basis.smulTower`, `Algebra.IsUnramifiedAt.map_eq`, `Module.free_of_flat_of_isLocalRing`.
- Cross-roadmap citations: the new sections cite none. The consumer's citations of §§0.32, 0.33 and 2.26 were read (RankGapsOnThickCrossesPartII 8.2, 8.5, 15.1, and its supplier contract).
- Dependency check output: `depcheck: 75 roadmaps, 277 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against 23bf05930741 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) exits 0, with 66 `sorry` warnings and nothing else.
- Placement: §§0.32–0.33 follow §0.31 and §2.26 follows §2.25, each before its layer's `### Examples`. Main's README names none of these ids. No list line is added, and there are no hidden characters, gaps, record lines or LaTeX.
- Downstream use: RankGapsOnThickCrossesPartII 8.2, 2 clauses: tile bijection → §0.32 (iii); order equivalences → §0.32 (ii) order clause. 8.5, 3 clauses: setting (`U` affine, `f_s`) → §2.26 hypotheses; exact sequence → *twoLattice_exact*; naturality in `E` → §2.26. Pullback along tilts is not stated by §2.26 and is a matter for that roadmap's review.
- Overlap check: read EtaleCohomologyFoundations, ModularCurves, StableReduction, AdicCoefficientsAndComparisonsPartII and TannakaDualityForStacks (open, by vocabulary), and PurityForFlatCohomology, StackPointsAndResidualGerbes and FunctorOfPoints (main, by vocabulary); the list by results is empty. TannakaDualityForStacks owns the stack projection formula, while §0.33 uses only Tau Ceti's scheme one. The RankGapsOnThickCrosses addition's *rank_pushforward* overlaps §0.33's "in particular" rank clause; its owner is this roadmap, settled by C01's rebase. Nothing else is shared.
- Filed text: none found.

Source independence: changed passages only. The 173 added lines were compared by shared 8-word runs with the Stacks book, 15 cached OAI LaurentJets/JetCompression Lean files, and six Tau Ceti module docstrings (Ramified, Level/Basis, MvPolynomial/Expand, ExpandBasis, ProjectionFormula, CoefficientField). The only shared run is one formula fragment (the fibre product and its projections); no prose is shared. Largest share of the added locators: Stacks project, 3 of 3. No layer is added, removed or reordered, so the arrangement was not compared.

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
