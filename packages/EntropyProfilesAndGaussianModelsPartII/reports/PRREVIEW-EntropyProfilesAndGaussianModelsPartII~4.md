# Review of EntropyProfilesAndGaussianModelsPartII (pull request #7129 at 7cc4237)
**Verdict:** accepted

**Summary.** Accepted: no findings. This is a full review, since `README.md` changed by 203 lines after `25ecefc` (`Suggested.lean` did not change). The rewritten routes of 4.2, 5.5 and 9.4, the corrected example of Layer 10 and the new Checks were recomputed and hold, and the nine new source locators of 9.4 say what the source files contain. The two format notes of the previous review are not taken up and are repeated; neither blocks. One licence question remains for the human reviewers.

## N01 — 11.2(b) could cite the Tau Ceti lemma that does its first step

Not changed since the previous review. `IsFoelner.tendsto_card_smul_symmDiff_div_card` (`TauCeti/GroupTheory/Amenable/Foelner.lean`, present at the pin) turns a counting-measure Følner family of finite sets into real cardinality ratios tending to 0, the first step of the route of 11.2(b). Would you cite it there and under From Tau Ceti?

## N02 — `Alphabet.IsSeedModel.exists_of_countable` does not apply to the mixed alphabet without an instance supplied by hand

Not changed since the previous review. The theorem asks for `[Countable A.Coord]`, and instance search does not unfold `Alphabet.mixed`, so the step of the existence chain from the binary to the mixed alphabet needs `inferInstanceAs (Countable (ℕ × ℕ))` first. A sentence in the theorem's docstring, or the two instances for `Alphabet.binary` and `Alphabet.mixed`, would save the next reader the search.

## Previous findings

The previous report (at `25ecefc`) had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 — not repaired: 11.2 and From Tau Ceti still do not cite `IsFoelner.tendsto_card_smul_symmDiff_div_card`. Repeated above as N01.
- N02 — not repaired: `Suggested.lean` is unchanged, so there is no `Countable` instance for `Alphabet.mixed` and no sentence in the docstring. Repeated above as N02.

## Verified sound

| statement | instances tried | values computed (left / right) | result |
| --- | --- | --- | --- |
| 1.1 weighted law | AAC26 CLM/CastGtNeSec.lean, CLM/MeasureEqProd.lean; equal weights | variance Σw² = 1 after normalising / 1 | holds; locator right |
| 1.2 weighted CLT, quadratic growth (headline) | Lean `tendsto_integral_weightedLaw`; AAC26 CLM/TendstoGtAtTop.lean, CLM/MemLpStrongDual.lean | source has ℝ × ℝ, linear growth; README states the extension as its own | statement matches README; `simp`, `rfl` fail |
| 2.1 entropy gap e | Y = Y′; two binary coordinates | e(Y, Y) = 0; 2(log 2)^(1/2) ≈ 1.665, (2 log 2)^(1/2) ≈ 1.177 | holds; AAC26 SRI/IoiIicInterIoi.lean has definition, e ≥ 0 |
| 2.2 Check values | binary entropy at the stated points | 0.562, 1.040, 0.477, 0.347 | agree |
| 3.1 representing pair | AAC26 SRI/RepresentsColumnFunctional.lean, GM/BinaryGaussianModel.lean | fields compared one by one with `Alphabet.IsRepresentation` | agree |
| 3.2 valuation bound | AAC26 SRI/TendstoFstNormal.lean | source lemma has the bound as stated | locator right |
| 4.1 approximating letters | letters 0,0,1,2 against 0,0,0,1,1,1,2,2 | one mismatch, 1/8 ≤ 3/4; counts 2, 1, 1 | holds |
| 4.2 route (changed) | T with x_t = ⊤ for t > T; N_I(⊤) on one size-2 coordinate | π^I = ⊤, ⊥ for t ≤ −1, ⊤ after, T = 0; source bound d ≤ T·ε for T ≥ 0 | holds; T exists by base 4.1 |
| 4.3 representation exists (headline) | Lean `Alphabet.exists_isRepresentation` | hypotheses and conclusion against README 4.3 | agree; four one-tactic proofs fail |
| 5.2, 5.4 Gaussian geometry | two binary coordinates; AAC26 GM/GaussianGeometry.lean | 2 log 2 against 4 log 2 | holds; locator right |
| 5.5 route (changed) | dense family with ⊥, ⊤, closed under ⊔; z° with mean m | d(z°, g·z°)² = 2(‖z°‖² − m²); final bound (2 + √2)ε | holds; ContinuousRankLatticesAndFiltrations 6.4(b) applies |
| 6.1, 6.5 closed systems, scalar laws | AAC26 TFR/Shift.lean, TFR/Isomorphic.lean, SRI/DirectSumSubmodules2.lean, SRI/CoordLeWithZero.lean | statements compared | locators right |
| 7.2 representation theorem (headline) | Lean `Alphabet.IsRepresentation.tendsto_rel_wordValue` and two companions | against README 7.2 | agree; one-tactic proofs fail |
| 8.1 pair identity | d = 1, ϑ = 0; AAC26 SRI/SubEqApp.lean | 4∫G = d²; G(1, 0) = 1/√(2π) ≈ 0.399 | holds |
| 8.3–8.5 rigidity (headline) | Lean statements at lines 697–1016 | against README 8.3, 8.4, 8.5 | agree |
| 9.1 represented model | AAC26 SRI/RepresentedGaussianModel.lean against `Alphabet.IsRepresentedModel` | fields compared | agree |
| 9.4 (i) shifted frames | chain c_0 ⊇ … ⊇ c_k, piece ranks r_j | Σ_j (rank(S∩c_j) − rank(S∩c_(j+1))) telescopes to rank(y_b); m(fr_θ y) = m(y) − Σθ_j r_j | holds |
| 9.4 (ii) box sums | y = const_0, offsets θ, θ′ | pieces const_(−θ_j); box sum fr_(θ+θ′)(y); 1-Lipschitz | holds |
| 9.4 (iv) meets piece by piece | Y, Z comparable (three sub-cases) and independent | π_j(Y) ∩ π_j(Z) = π_j(Y∩Z) in each | holds; independent case by base 7.2 |
| 9.4 (v) step filtrations | one step: θ = (0, 1) | Σθr = rank S = m(1_S); fr_θ(Z) = const_0 | holds with the convention of ContinuousRankLatticesAndFiltrations 3.2 |
| 9.4 bounded labels | windows (ϱg_j − ξ, ϱg_j + ξ) | loss ≤ card(κ)·μ_z([g_j − 2ξ/ϱ, g_j + 2ξ/ϱ)); integrated 2ξ | holds |
| 9.4 upper and lower estimates | η = 1/(n + 1) | upper + 2card(ρ)/(n+1), lower − 2card(ρ)/(n+1); F_n within 2/(n+1) | consistent; limit through 8.3 |
| 9.4 Checks | mixed alphabet, sizes ≥ 2 | (log 2)^(1/2) ≈ 0.833 > 1/2; P(n·H(K)^(1/2)·Z ≥ 0) = 1/2 | agree |
| 9.5 represented model from seed (headline) | Lean `Alphabet.IsSeedModel.exists_isRepresentedModel` | against README 9.5 | agree |
| 10.3 and Layer 10 example (changed) | I one binary coordinate | ‖F(π_I)‖² = log 2; diagonal law of (log 2)^(1/2)·Z | holds |
| 11.2 Følner sequences | D_2 = {1, 2, 4}; 216 | weights 1/3, square sum 1; 216 has 16 divisors | holds |
| 11.3 matching index | k′q_j + k | k′q_j + k < d·q_j | holds |
| 11.4, 11.5 power-invariant model, Gaussian geometry (headline) | Lean `…exists_isPowerInvariantModel`, `…exists_isGaussianGeometry`; AAC26 CLM/MassRep.lean | against README 11.4, 11.5 | agree; one-tactic proofs fail |

- Source locators checked against the text: 15 sampled targets and the 9 new locators of 9.4, in 34 files of AAC26 at 91ea0fd; all say what the README attributes to them.
- Cross-roadmap sections opened at the suppliers' present open heads: 41 (EntropyProfilesAndGaussianModels 21, ContinuousRankLatticesAndFiltrations 19, ContinuousRankLatticesAndFiltrationsPartII 1); every section heading the README cites exists in the five open suppliers.
- Restated definitions compared with the suppliers' companion files: 64 shared names, 64 identical bodies (one bound-variable letter apart in `constFiltration`).
- Elaboration of `Suggested.lean` at the pin: 9 `sorry` warnings, no error, no option set.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`) on a copy: none of the 9 theorems closes.
- Automatic checks: all passed. Nothing changed outside the folder.
- Title and description read against the head: the supplier list (five open, three on main) equals the README's eight supplier subsections; the four headline paragraphs agree with the README's Summary.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | finite support gives T |
| 4.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | pairing, distance, lifts |
| 4.2 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | isometry on common chains |
| 4.2 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | Check only: N_I(⊤) |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes | yes | L² distance |
| 5.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | renamings from permutations |
| 5.5 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | |
| 5.5 | EntropyProfilesAndGaussianModels 7.1, 7.3 | yes | yes | closed classes, independence |
| 5.5 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | Check only |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | |
| 5.5 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | part (b); hypotheses met |
| 5.5 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated families |
| 5.5 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | independent families |
| 5.5 | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | Check only |
| 9.4 | EntropyProfilesAndGaussianModels 4.3–4.5 | yes | yes | |
| 9.4 | EntropyProfilesAndGaussianModels 7.1–7.4 | yes | yes | 7.2 second identity in (iv) |
| 9.4 | EntropyProfilesAndGaussianModels 9.1 | yes | yes | icr_F |
| 9.4 | EntropyProfilesAndGaussianModels 9.2 | yes | yes | bound in (iii) |
| 9.4 | EntropyProfilesAndGaussianModels 9.4, 9.5 | yes | yes | 9.5 both ways in (iii) |
| 9.4 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 3.2–3.4 | yes | yes | step convention of 3.2 in (v) |
| 9.4 | ContinuousRankLatticesAndFiltrations 4.4, 5.1 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 7.1, 7.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 8.1 | yes | yes | part (d) in (iv) |
| 9.4 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.1–12.4 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | |
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | weighted copy data and their weights |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | Lindeberg–Feller for triangular arrays; its Checks allow singular S |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | the law γ_(p,q,r) |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes | yes | H_J; bounds and strictness of 3.2; 3.3(a), (c) for invariance |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | label entropy, conditional entropy and the chain rule |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | Fano with any estimator g; the identity is used |
| 3.1 | EntropyProfilesAndGaussianModels 4.1, 7.1, 8.1, 8.4, 9.1, 10.1 | yes | yes | nonnegative filtrations, 7.1(a), column functionals, PD, icr_F, chain law |
| 3.1 | EntropyProfilesAndGaussianModels 9.3 | yes | yes | Check only: identity and one-row systems |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 13.3 | yes | yes | finite-mass systems of mass 1; independent families |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans |
| 3.2 | EntropyProfilesAndGaussianModels 4.2, 5.3, 10.3 | yes | yes | lifts and F(π_I); pairing of lifts; norms and pairings under the chain law |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.1(b) and the box-sum criterion |
| 3.3 | EntropyProfilesAndGaussianModels 8.3–8.5, 9.5, 9.6, 10.3 | yes | yes | CA, GF, closure conditions; equality case of 9.5; 9.6 over a ℚ-algebra |
| 3.4 | EntropyProfilesAndGaussianModels 8.2 | yes | yes | row allocations, E(v, w) and shift subgradients |
| 4.1 | EntropyProfilesAndGaussianModels 1.1, 1.2, 4.1 | yes | yes | sample spaces, supports and comaps, filtration axioms |
| 4.3 | EntropyProfilesAndGaussianModels 5.3, 8.7, 9.3, 10.1 | yes | yes | 8.7 is the relabelling bound; 9.3 the one-row formula |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1, 5.2, 6.2, 13.3 | yes | yes | quadrants determine measures; L¹ bound; completeness |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | 4.2(e), continuity of the box sum |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes | Lipschitz bound for words in rank distance |
| 5.1 | EntropyProfilesAndGaussianModels 2.2, 4.2, 4.6, 10.1, 10.2 | yes | yes | 𝒢, lifts, block copies and pow_c, chain law, quadrant ranks |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1, 12.1 | yes | yes | mass-one systems; rank-preserving actions |
| 5.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | Check only: 13.3(a) forces mass 1 |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | cone structure and box sum |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes | 𝒢 preserves finite support |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3, 9.4, 12.1 | yes | yes | actions, generated families, rank-preserving morphisms |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | 8.2(d): isometry, ∗ and joint rank measures |
| 5.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 8.5, 10.3 | yes | yes | laws of lifts; norm laws; chain-law consequences |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 9.1, 9.2 | yes | yes | 4.2(a); opposite pairs; 9.2(d) cancellation set |
| 5.4 | EntropyProfilesAndGaussianModels 2.3, 3.3, 4.5, 4.7, 5.3 | yes | yes | 2.3 with its counting hypothesis; 3.3(b), (c); 4.7(a); 5.3(e) |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | complete strict measured systems; Sub(ι) complete for δ |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.3 | yes | yes | lattice systems with chain; products and powers |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1, 3.3, 3.4 | yes | yes | lattice words, their Lipschitz bound, dense generation |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3, 9.1, 9.4, 9.5 | yes | yes | shift-preorder functionals and the realisation (M, U) |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes | 3.3(a) rank–nullity for nested subspaces |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 10.1 | yes | yes | closed system around a lattice system with chain and tails |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.5, 6.1 | yes | yes | Check only: ℚ read over ℤ |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axiom (iv) |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes | consequences in every realisation |
| 6.4 | EntropyProfilesAndGaussianModels 4.2, 5.3, 5.5, 8.1–8.6 | yes | yes | column systems, CA, PD, GF and the diagonal bound |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes | yes | 4.3(c): ind(trunc_φ A) → ind(A) |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | Check only: ind of a shifted unit lattice |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | shift-preorder functionals |
| 6.5 | EntropyProfilesAndGaussianModels 8.1, 8.4 | yes | yes | column systems; GF axioms |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.4 | yes | yes | 4.4(a), (b); scalar conditions of 4.2 |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes | dense generation |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured systems |
| 7.1 | EntropyProfilesAndGaussianModels 8.5, 9.1 | yes | yes | closure conditions; icr_F |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4, 12.5 | yes | yes | generated families and their closures |
| 7.2 | EntropyProfilesAndGaussianModels 4.2, 8.3–8.5, 9.1, 10.1 | yes | yes | GF axioms and icr_F |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 4.4, 5.1, 5.3, 9.1–9.3 | yes | yes | 5.1(a); purity; reduction; 9.3(b) under the trivial scalar condition |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.5 | yes | yes | mass-one systems; generated closures |
| 8.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.4, 9.3, 9.4 | yes | yes | pair axiom; one-row formula; Lipschitz bound |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | 5.1(b) |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | 4.1(b) |
| 8.2 | EntropyProfilesAndGaussianModels 8.7 | yes | yes | hypotheses CA(Q, f) and f ≤ J, as there |
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | convergence of ranks from integrated column ranks |
| 8.3 | EntropyProfilesAndGaussianModels 9.3, 9.4 | yes | yes | Checks only |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3, 3.2 | yes | yes | from column spans to subspace words |
| 8.4 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | applied on the constant filter |
| 8.4 | EntropyProfilesAndGaussianModels 5.5, 9.4 | yes | yes | Checks only |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes | yes | rank formula; continuity of words |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes | yes | actions; completeness; rank-preserving morphisms |
| 8.5 | EntropyProfilesAndGaussianModels 8.3 | yes | yes | move |
| 8.5 | EntropyProfilesAndGaussianModels 4.4 | yes | yes | Check only |
| 9.1 | EntropyProfilesAndGaussianModels 8.4, 8.5 | yes | yes | GF; closure conditions for finitely supported filtrations |
| 9.2 | EntropyProfilesAndGaussianModels 4.4, 4.5, 5.3, 8.4–8.6, 9.5 | yes | yes | lifts nonnegative for large ϱ; lift laws; 5.3(d); decrease clause of 9.5 |
| 9.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 7.3, 10.3 | yes | yes | box sums with independent steps; chain-law consequences |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.2(e), (f) |
| 9.5 | EntropyProfilesAndGaussianModels 8.5 | yes | yes | closure conditions |
| 10.1 | EntropyProfilesAndGaussianModels 4.7, 7.1, 7.3 | yes | yes | copies as transports; independent closed classes |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | 8.2(d) |
| 10.2 | EntropyProfilesAndGaussianModels 4.7, 5.5, 8.4–8.6 | yes | yes | norm of weighted copy sums; GF axioms |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | 5.1(b) |
| 10.3 | EntropyProfilesAndGaussianModels 4.7, 10.2, 10.4 | yes | yes | 10.4 at n = 2 |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | 4.2(f) |
| 11.1 | EntropyProfilesAndGaussianModels 1.2, 2.1, 2.2, 4.1 | yes | yes | 2.2(b); 4.1(vi), (vii) |
| 11.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | weighted copy data on the mixed alphabet |
| 11.3 | EntropyProfilesAndGaussianModels 4.5–4.7, 5.5, 8.3 | yes | yes | block copies and weighted copy sums; column axioms |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | 4.2(d), (e) |
| 11.5 | EntropyProfilesAndGaussianModels 4.6, 5.5, 10.1, 10.2 | yes | yes | ‖pow_c(x)‖ = ‖Σ_j x_j‖; quadrant ranks give the moments |

Downstream use: a Gaussian geometry over ℚ from a binary seed model — 4.3 gives the representing pair, 9.5 the represented model on the mixed alphabet, 11.4 the power-invariant model, 11.5 the geometry; the binary seed model is a hypothesis, planned for GaussianModelsFromPlanarPricesPartII.
Downstream use: the representation theorem 7.2 — 6.4 and 6.5 give the closed-system realisation and scalar laws, 7.1 the transport; used by 9.5.
Downstream use: rigidity 8.3–8.5 — 8.1 and 8.2 give the pair identity and the relabelling bound; 8.3 is used by the limit step of 9.4.

Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII (open), ChannelCoding, EntropyAndSourceCoding (main); the closed-system realisation and scalar laws from dense generation (6.1–6.5) are owned by this roadmap, which says they belong with the planned RealisationOfMatrixRankFunctionalsPartII; the shifted frames of 9.4 are defined here and in no supplier; nothing else shared.

Source independence: 24 passages (the 15 sampled targets and the 9 located steps of 9.4) compared with AAC26, none shared, no source identifier reused; largest share AAC26, 103 of 103 file locators; contents compared with its folder structure: independent (the layers do not follow its folders: SRI feeds ten of the eleven layers and CLM four).

Research link: the headline targets are the Gaussian-model chain, representation theorem and rigidity of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, project 11-abc-roth-subspace-class-groups; read in GM/GaussianGeometry.lean, SRI/SubEqApp.lean, SRI/StepsClosed.lean, CLM/MassRep.lean), on which its arithmetic Gaussian geometries rest; Layer 1 is a corollary of Lindeberg–Feller. Rests on the README and the source read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit: seed models, representation, rigidity, Gaussian geometries and the chain are AAC26's (read at 91ea0fd). Field: probability and lattice theory. No author name matches CBirkbeck. The ring, alphabet and Følner generalisations extend carried notions.

## Not verifiable

- The description's sentence on how many review rounds preceded the port: it describes the process, not the folder.
- For the sections other than 4.2, 5.5 and 9.4, each cited supplier section was resolved at the supplier's present head and its statement read against the use named in the citing section (the table's rows); the supplier routes beyond the statements were not reread in this round.
- AAC26 is machine-written and unrefereed; the source sample checks that the README reports it faithfully, not that its proofs are right beyond what elaborates there.

## Source issues

- none

## For the human reviewers

- Licence: `Alphabet.IsGaussianGeometry`, `Alphabet.IsSeedModel` and `Alphabet.IsRepresentedModel` in `TauCetiRoadmap/EntropyProfilesAndGaussianModelsPartII/Suggested.lean` have the field content of AAC26's structures (GM/GaussianGeometry.lean, SRI/RepresentsColumnFunctional.lean, SRI/RepresentedGaussianModel.lean) under other names; the README records AAC26 as Apache-2.0.
