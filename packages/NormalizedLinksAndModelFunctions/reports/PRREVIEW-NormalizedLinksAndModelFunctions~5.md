# Review of NormalizedLinksAndModelFunctions (pull request #4796 at 10a993b)
**Verdict:** needs changes

**Summary.** Needs changes, for two points. The route of the new section 5.8 says that Thuillier's homotopy preserves supports for `t < 1`, which is false and contradicts the formula two sentences earlier; the stated bullets of 5.8 are true and need only the corrected sentence. Two filed statements about analytic structure (the comparison map `i_X` of filed Layer 1 (g), and the generic fibre of a model as an analytic domain, filed Layer 2 (f)) are still carried only as statements about topological spaces. No stated result, Check or Lean statement was found false. There are two small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The route of 5.8 says that `H(t, ·)` preserves supports for `t < 1`; it does not, and Thuillier's Remarque 3.22 says so only for centres.

An implementer who follows the route to prove that `H(t, ·)` maps `T(X, Supp D)` into itself would try to prove a false lemma. In the route of 5.8 (line 1450): "`H(t, ·)` preserves centres and supports for `t < 1` (Th Remarque 3.22), hence `T(X, Supp D)`".

On `𝔾_m = Spec k[T, T⁻¹]` take `y = σ(1)`, the trivial point of the closed point `T = 1`. The README's own formula `|f|(H(t, y)) = max_ν |a_ν|(y) t^{|ν|}` gives, for `f = T − 1` (so `a_0 = T − 1`, `a_1 = T`), `|T − 1|(H(t, y)) = max(0, t) = t`. For `0 < t < 1` the point `H(t, y)` is `t^{ord_{T=1}}`, with centre `T = 1` and support the generic point, while `s(y)` is the closed point. Th Remarque 3.22 (1) (Th line 1993) states only that `H_γ(t, ·)` stabilises the fibres of the reduction map `r`, the centre. The proof of Th Proposition 2.19 (Th line 1437) has the correct statement for supports: `H` stabilises the preimages under `ρ` of the torus orbits.

What the bullet needs is true and follows from the same formula: `T_i(1 + X_i)` has coefficients `T_i` and `T_i`, so `|T_i|(H(t, y)) = max(|T_i|(y), t·|T_i|(y)) = |T_i|(y)` for every `t`. The smallest change is to replace the sentence by: `H(t, ·)` preserves centres for `t < 1` (Th Remarque 3.22 (1)) and the values `|T_i|` of the boundary equations for every `t`, hence the condition `s ∉ Supp D` and so `T(X, Supp D)` (Th Corollaire 3.27).

## R02 (P2) — Two filed statements about analytic structure are still carried only topologically: the comparison `i_X` (filed Layer 1 (g)) and the generic fibre of a model as an analytic domain (filed Layer 2 (f)).

Section 2.7 was added to carry the filed analytic statements, and says that each of its bullets refines a named section; no bullet refines 1.7 or 2.4, so two filed statements have no target.

- The filed text, Layer 1 (g) of board issue 26497, states that forgetting the centre is a morphism `i_X : X^ℶ → X^an`, that it maps each `U^ℶ` isomorphically onto an affinoid domain, and that it is an isomorphism onto an analytic domain of `X^an` exactly when `X` is separated, for `X` of finite type (Th Proposition 1.10 (1), (2), Th lines 771–777, which state exactly this). Section 1.7 (lines 289–297) states that `i_X` is continuous, a homeomorphism on each `U^ℶ`, injective exactly when `X` is separated, and a homeomorphism for `X` proper.
- The filed text, Layer 2 (f), states that `𝒳̂_η` is a compact analytic domain of `X^an`. Section 2.4 states a continuous injection with the same image, and its route (line 475) says "The analytic-domain structure of the image (MN (2.2.2)) is stated in prose", but no sentence of the README states it.

The smallest change: one more bullet in 2.7, "*comparison* (1.7)": for `X` of finite type over `k`, `i_X` is a morphism of `k`-analytic spaces, an isomorphism of each `U^ℶ` onto the affinoid domain `U^an ∩ {|f_j| ≤ 1}`, and an isomorphism onto an analytic domain of `X^an` exactly when `X` is separated (Th Proposition 1.10 (1), (2)); and in 2.4, the clause that the image of `𝒳̂_η` is a compact analytic domain of `X^an` (MN (2.2.2)), in place of the route's sentence. Both are not statable at the pins and are covered by the reasons the module docstring of `Suggested.lean` already gives for 1.7, 2.4 and 2.7.

## C01 — In the Check of 2.6 that normality is needed, disjoint open sets do not by themselves show that the two rings stay distinct in the largest Hausdorff quotient.

The Check (lines 581–586) ends by placing the two rings in the disjoint open sets `{R : 1/(t + 1) ∈ R}` and `{R : 1/(t − 1) ∈ R}`. Two points with disjoint open neighbourhoods can still be identified in `T2Quotient`; what is needed is a continuous map to a Hausdorff space that separates them. Here there is one, because the two sets also cover `RZ(X, x)`: every `R` dominating `𝒪` contains the integral element `t`, and `t² − 1 = u` lies in `𝔪_R`, so `t ≡ 1` or `t ≡ −1` modulo `𝔪_R` and one of `t + 1`, `t − 1` is a unit of `R`. So both sets are clopen and the map to the two-point discrete space separates the rings. Adding that clause completes the Check.

## C02 — `metadata.toml` names the topic `math.AG` and lacks `core = true`.

The roadmap is algebraic geometry, a core area; its suppliers LocalUniformization and ToroidalEmbeddings carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — No supplier contract names the provider of regular schemes.

Carried from the earlier reviews. Sections 5.3–5.8 use regular schemes; the pinned Tau Ceti has `TauCeti.AlgebraicGeometry.IsRegular` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`), and a line under "From Tau Ceti" would say so.

## N02 — The two repeated definitions belong to the base roadmap as well as to its Part II.

Carried. `IsIntegralOverIdeal` and `idealIntegralClosure` are also declared in `TauCetiRoadmap/IntegralClosureOfIdealsAndReductions/Suggested.lean`; the docstrings and the Scope paragraph name only Part II.

## N03 — The route of 1.7 could say where the real-valued witness of non-separatedness comes from.

"`i_X` is injective exactly when `X` is separated" is true, but Mathlib's criterion gives a valuation ring of arbitrary height with two centres `ζ₁ ≠ ζ₂`. A sentence would close it: the local ring of the join of `𝒪_{ζ₁}` and `𝒪_{ζ₂}` in `κ(ξ)` at the centre of that valuation ring is a Noetherian local domain, not a field, and a discrete valuation ring dominating it (IntegralClosureOfIdealsAndReductionsPartII §7.1 (c), already needed by 1.3) gives two points of `X^ℶ` with the same image.

## Verified sound

| Target | Instances tried | README side | Computed | Result |
|---|---|---|---|---|
| 1.2 space and topology; `compactSpace`, `t2Space` | `𝔸¹`; doubled origin; `V ⊆ U` affine; empty `X` | pieces `M₁(𝒪(U))` compact; `V^ℶ = {max p(f_i) = 1}` closed; twins separated | centre in `D(f)` iff `p(f) = 1`; second origin's ideal: `< 1` at one twin, `1` at the other; Th 1.3, 1.4, 1.6 read | holds |
| 1.5 scaling | `x_r`; `|·|_∞` on `ℤ`, `t = 2`; `p^t = p` | `x_r^t = x_{r^t}`; fixed points `σ(ξ)` | `|1 + 1|² = 4 > 2`; `p^t = p`, `t ≠ 1` forces values `{0, 1}`, support = centre; Fa (3.4), (3.5) read | holds |
| 2.1 tubes; `puncturedTube` | `(𝔸¹, 0)`; `k[u] → k[[u]]`; `Z = ∅`, `Z = X` | interval; unique extension; empty | `p ≤ qⁿ` on `Iⁿ` with `q = max p(f_i) < 1`; `σ(η)` has `|u| = 1`, outside; Th 1.5 (1), 1.7, 1.8 read | holds |
| 2.2 invariance; `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0 ∈ 𝔸²`; `𝔸² ∖ {(1,0)} → 𝔸²` | `(1, √2) ↦ (1, √2 − 1)`; properness needed | `v(w/u) = √2 − 1 > 0`; `f^ℶ(F) ∩ U^ℶ` image of compact `(f⁻¹U)^ℶ`, closed; Th 1.11 read | holds |
| 2.3 `exists_homeomorph_slice`, link compact and Hausdorff | `𝔪`, `(u, w²)` on `𝔸²`; `𝔞 = ⊤`, `⊥`; `k[u,w]/(uw)`, `Z = V(u)` | `(2,1) ↦ (1, 1/2)`; image of specialization the origin | `min(2, 2) = 2`, rescaled value `1/2` on `𝔪`; `|⊤| = 1`, `|⊥| = 0`: slice and link both empty; `Z ∩ (X∖Z)‾ = {0}` | holds |
| 2.6 map from `RZ(X, x)` (C01) | lexicographic `ν` on `𝔸²`; height three on `𝔸³`; `z² = u²(u+1)` | `j = 2`, `π(ν) = ord_w` on `𝒪/(u)`; fibres singletons off support `0` | `min(∞, 1) = 1` on `𝔪`; `𝒪_𝔮` equals both coarsenings; `1/(t²−1) = 1/u ∉ R`; `t ≡ ±1`; dF 2.12, 5.1 read | holds |
| 2.7 special formal schemes (R02) | `Spf k[[u]]`; `Spf k[[t, u]]` over `k[[t]]`; `k[w][[u]]/(uw)` | one orbit; `t` vanishes at one point; Gauss radius `r^{b/a}` | `e^{−λa} = r` gives `|u| = r^{b/a}`; `w ≠ 0` vanishes on `𝔜*`: not admissible, `sp` not onto; Fa (2.2)–(5.7) read | holds; two filed items missing |
| 3.1 divisorial points | `ord_E` on `𝔸²`; `(1, √2)`; blown-up node; `A[t]`, `η = V(πt − 1)` | `N_E = 2`, `v(x) = 1/2`; no normal `Y′` | `A[t]/(πt−1) = A[1/π] = F`, local ring `F[t]_{(t−1/π)}`; sections of normal `Y′` would be `Ā[t]`, not finite; MN (2.4.10), JM Remark 3.9 read | holds |
| 3.2 functions of ideals | `(x, ϖ)` on `R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; constant `1` | `log|ϖ^m𝔞| + m` with `log|ϖ| = −1`; BJ (2.1), BFJ16 §2.5 read | holds |
| 3.3 `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `(u², w²)`, `uw`, `u`; `k[u,w]/(uw)`; `k[u,ε]/(ε², uε)`, `J = (ε)` | `uw ∈ Ī`, `u ∉ Ī`; density of `Z` needed | `a + b ≥ 2 min(a,b)`; `1 < 2` at `(1,1)`; `v(ε) = ∞`, `ε² = 0 ∈ I²`: both hold; HS 1.1.1, 6.8.3 read | holds |
| 4.1 `exists_approx_log_absIdeal` | `(𝔸², 𝔪)`; `𝔞 = ⊤`, `⊥`; constants | `log|u| = −a`; `max = −1` | `c = −c·log|𝔞|` on `S_𝔞`; `v(𝔟 + 𝔞^N) = min(v(𝔟), N)`; empty slice: vacuous; BFJ08 1.15 read | holds |
| 4.2 `FlagIdeal`, `FlagIdeal.exists_approx_eval` | `𝔟 + (ϖ)`; constant `1`; `t·φ`, `t = a/b` | `max(log|𝔟|, −1)`; `max(log|𝔟|, −t)` | `⨆` bounded: terms `0` for `λ ≫ 0`, `e^λ` for `λ ≪ 0`; `max(log|𝔟|, −a/b) = (1/b)·max(log|𝔟^b|, −a)`; BJ (2.2)–(2.6), 2.1–2.3, 2.5 read | holds |
| 4.4 density of divisorial points | `Spec K`; `ℙ¹_k`; blown-up node | one point; `σ(p) = lim t·ord_p` | `|φ_D(x_E)| ≤ ε` gives `ε𝒳_k ± D ≥ 0`; `0 + 0 + 2·½ = 1`; MN 2.4.12, BFJ16 2.3, 2.4, BJ 2.14 read | holds |
| 5.2 monomial points | `Mon(1, √2)`, `Mon(1, 0)`, `Mon(1, 2)` on `V(uw)` | `v(u + w) = 1`, `0`; two blow-ups | weights `(1,2) → (1,1) → (1,0)`; `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`; JM 3.1, 4.5, MN 2.4.4, 2.4.6, 2.4.11, 3.1.4 read | holds |
| 5.3 retraction (used by 5.4, 5.8) | `(u, w − u)`, weights `(1, 2)`; two axes with `D = V(u − 1)` | `ρ = Mon(1,1)`; no retraction | `v(w) = min(2, 1) = 1`, `1 < 2` on `w − u`; `h^*z_i = unit·∏ z′_j^{m_ij}` gives equal cells | holds; BdFFU 2.4 (b) prints `≥` |
| 5.4 skeleta of models | blown-up `ℙ¹_R`; `y = (u + w′, w′)` at `p` | `v(x) = a`, `v(y) = 1 − a`; `v = Mon(1, √2 − 1)` | `Σ N_i α_i = Σ w_i = 1`; `u y₁ y₂ = y₁³·(y₂/y₁)·unit`; BFJ16 3.1, 3.6, 3.12, MN 3.1.6, 3.1.9 read | holds |
| 5.5–5.6 limit theorem (headline) | `(𝔸²_ℚ, 𝔪)`, two blow-ups; `(1, √2)` | `a_{E′} = 1`; `ρ_π(ν) = ord_E` | `min(1, 2) = 1`; `ν(w/u) = √2 − 1 > 0`, `ord_E(w) = 1 ≤ √2`; `(𝔟 + 𝔞^N)𝔞` invertible forces `𝔞·𝒪` invertible | holds |
| 5.7 valuation space | `Spec ℚ`; `Spec ℚ[u]`; arc valuation | density fails in dimension `0`; no adapted pair | `1 + 0 < 2`: not quasi-monomial; `v(𝔞_j) = r(v)(𝔞_j + 𝔪ⁿ) ≤ r(v)(𝔞_j) ≤ v(𝔞_j)`; JM 3.2, 3.4, 3.5, 4.8–4.11 read | holds |
| 5.8 contraction (R01) | `σ(1)` on `𝔾_m`; `y` at `(0,1)` on `𝔸²`, `D = V(u)`; `𝔾_m ⊆ ℙ¹`; `𝔸² ⊆ ℙ²`, `ℙ¹×ℙ¹` | supports preserved (route); `|w − 1| = max(e⁻¹, t)` | `|T − 1|(H(t, σ(1))) = t ≠ 0`: support moves; `|T_i|` constant in `t`; two intervals, two points; Th §§2.2, 3.2, 4 read | bullets hold; route sentence false |
| `kerIdeal`, `support`, `map`, `absIdeal`, `SameOrbit`, `slice` | zero germ; `t ↦ 1/t`; `𝔞 = ⊥` | real bodies | set of values nonempty (`0`), bounded by `1`; `0^t = 0`; stalk map local, so `{p∘f^♯ < 1} = 𝔪` | sound |
| `metadata.toml` (C02) | — | `topic = "math.AG"` only | suppliers on main carry `core = true` | small correction |

- Filed text: 28 sections compared (Layers 1–5, items (a)–(h), General pairs); departures: R02. The earlier departures are repaired: filed Layer 5 (e) is 5.8, dF Proposition 5.1 is the second bullet of 2.6, and the analytic and special-formal-scheme statements are 2.7 except the two items of R02. 5.8 drops the filed separatedness hypothesis for the homotopy type of the link; the filed case follows.
- Source locators checked against the text: about 95, in Th, Fa, dF, BJ, BFJ08, BFJ16, JM, MN, BdFFU and HS (Th and Fa about half of them); all at their numbers.
- Library declarations opened at the pins: Mathlib `Topology.IsQuotientMap.continuous_lift_prod_right`, `Real.continuousAt_rpow_of_pos`, `ContinuousMap.sublattice_closure_eq_top`, `T2Quotient`, the three valuative criteria; Tau Ceti `TauCeti.Spectrum` with its two instances and `comap`, `SNCData`, `IsStrictNormalCrossings`, `TauCeti.FormalScheme` (`Basic.lean`, `Noetherian.lean`), the blow-up and normalization names. Neither pin declares the integral closure of an ideal.
- Cross-roadmap citations resolved on main: ToroidalEmbeddings §§2.3, 3.4, 6.1–6.3, 9.2 (with its Check on `V(t^p − a)`); RestrictedPowerSeries §1.1; AdicCoefficientsAndComparisonsPartII 1.3, 1.7 (quasi-compactness of `Val_K(X)′`); LocalFieldsRamificationPartII 5.1, 5.2; LocalUniformization §§0.3, 1.1, 1.2, 2.2, 2.5, 6.3; IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1, 7.3, 7.4, 8.1, 11.2, 12.1, 12.2, 12.7; TropicalAndBerkovichArithmetic §§0.1–0.23, 6.1, 6.4.
- Dependency check: `depcheck: 104 roadmaps, 470 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else. On a probe copy, none of the nine theorems closes with `infer_instance`, `rfl`, `simp` or `exact trivial`. The elaborated types of the 23 declarations keep every binder (`CompactSpace`, `IsLocallyNoetherian`, `IsNoetherian`, `IsProper`) and agree with 1.2, 1.6, 2.2, 2.3, 3.3, 4.1, 4.2.
- Title and description read against the head: nine headline theorems, the suppliers named, and "all suppliers are on main" agree with the files; no sentence contradicted.
- Earlier findings (first review): the three findings and two small corrections are repaired at this head, except the two items now in R02; the two format notes are carried as N01 and N02.

Downstream use: `NL(X, Z)` is Hausdorff, compact for Noetherian `X`, homeomorphic to `S_𝔞` and unchanged by proper modifications off `Z` (Summary; 2.2, 2.3), 8 clauses: locally Noetherian or Noetherian `X` → Mathlib `IsLocallyNoetherian`, `IsNoetherian`; `Z` closed → `IsClosed`; `X^ℶ` with topology → 1.2 `CentredSeminorm`; support → 1.3 `CentredSeminorm.support`; `T(X, Z)` → 2.1 `puncturedTube`; orbits and quotient → 2.3 `SameOrbit`, `NormalizedLink`; `𝔞` with `V(𝔞) = Z`, slice → Mathlib `IdealSheafData.support`, 1.6 `absIdeal`, 2.3 `slice`; `f` proper, isomorphism over `X ∖ Z` → Mathlib `IsProper`, `IsIso (f ∣_ U)`, 1.4 `CentredSeminorm.map`.

Downstream use: the integral-closure criterion (Summary; 3.3), 5 clauses: `Z` closed nowhere dense → `IsClosed`, `interior Z = ∅`; `I`, `J` with `V(I) ⊆ Z` → `IdealSheafData`; `Ī` on affine opens → `idealIntegralClosure`; `v(J) ≥ v(I)` on `T(X, Z)` → 1.6, 2.1; proof → IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.3 (c), 7.4 with 1.3.

Downstream use: `S_𝔞 ≅ lim |Δ(D_π)|` (Summary; 5.6) and the homotopy type of a punctured tube (5.8), 8 clauses: quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; log resolutions, directed → 5.5 with ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; strict normal crossings → SchemeAndStackFoundations §4.17, Tau Ceti `SNCData`; dual complex → 5.1 with ConeComplexesAndSubdivisions §§1.1–1.3; monomial points → 5.2 with LocalUniformization §1.2; retraction → 5.3; étale charts over perfect `k` → ToroidalEmbeddings §9.2; Gauss points → RestrictedPowerSeries §1.1 and TropicalAndBerkovichArithmetic §§0.17, 0.18. Named in the module docstring as not statable (no incidence complexes, log resolutions or monomial valuations at the pins), which holds at the pins.

Overlap check: read LocalUniformization, ToroidalEmbeddings, ToroidalSemistableReduction, AdicCoefficientsAndComparisonsPartII, IntegralClosureOfIdealsAndReductionsPartII on main and ResolutionInPositiveCharacteristicPartV at its open head. Monomial valuations: LocalUniformization, cited. Cone complexes of regular strict normal crossings pairs, blow-ups of strata, étale charts: ToroidalEmbeddings, cited; it leaves Thuillier's retraction to the roadmaps on skeleta, and 5.8 states the strict normal crossings case here, the general toroidal case being outside both and said to be unowned. Skeleta after base change: ToroidalSemistableReduction leaves them to an extension of this roadmap. Valuative points and `Val_K`: AdicCoefficientsAndComparisonsPartII, cited. Integral closure: its roadmaps, cited. ResolutionInPositiveCharacteristicPartV: nothing shared.

Source independence: 16 passages compared with 9 sources (Th 1.10, 2.15–2.17, 3.22, 3.26–3.27, 4.4, 4.7–4.10 against 1.7, 5.1, 5.8; Fa (2.23)–(2.28), (3.11), (3.14), 4.7 against 2.3, 2.7; dF §2.3, 5.1 against 2.6; BJ §2.1, Lemma 2.3 against 4.2; BFJ08 1.15 against 4.1; JM 4.10 against 5.7; MN 2.4.12 against 4.4; BFJ16 2.2 against 4.3; BdFFU 2.2 against 5.5), none shared beyond formulas and standard names; largest share Th, 33 of about 152 locator mentions; contents compared with Th (its §1 spreads over Layers 1–2, its §§2–4 enter only 5.1 and 5.8): independent.

Research link: Layers 1–2 build the spaces of Thuillier 2007 and Fantini 2018 and de Felipe's 2019 comparison with Zariski–Riemann spaces; Layers 4–5 are the density, retraction and limit theorems that Jonsson–Mustaţă 2012, Boucksom–de Fernex–Favre–Urbinati 2015, Mustaţă–Nicaise 2015, Boucksom–Favre–Jonsson 2016 and Boucksom–Jonsson 2022 use for multiplier ideals, weight functions and pluripotential theory. Rests on the README's consumers and the sources read.

Scope: in scope by a maintainers' decision — the maintainers' decision on this pull request, not a numbered one, meets the published-mathematics test for the density theorems 4.1 and 4.2 on Noetherian schemes, which BFJ08 and BJ state in special settings. Field: algebraic geometry. Sources refereed (manuscripta math. 2007, Trans. AMS 2018, Ann. Inst. Fourier 2012, J. Algebraic Geom. 2016; Th from its running head, others per earlier reviews). No cited author is the pull request's author.

## Not verifiable

- ZS2 Chapter VI §17: settled as uncertified, cited only in the scope paragraph; not read.
- MultiplierIdealsOfPairsAndPointSeparation §9.10a ("Compared, not imported"): the roadmap is not on main and its open head was not among the files available to this review; the comparison was not checked.
- BBT §2.4.2 and Proposition 4.5.1, BJ §§1.1.4–1.1.5 beyond their headings, and the locators of the unsampled sections 2.4, 2.5 and 4.3 beyond those listed above were not all opened in this round.
- The venues of the sources other than Th were not looked up again in this round.

## Source issues

- **Error** in Th at Définition et Proposition 4.4 (2), pp. 443–444: the source says the incidence complex is, up to canonical isomorphism, independent of the total order on the components; it should be that only its geometric realization is (a chain of three components gives non-isomorphic simplicial sets); affects a stated result.
- **Error** in Th at Proposition 1.10 (2), p. 399: the source says `i_X` is an isomorphism onto `X^an` exactly when `X` is proper, for every locally algebraic `X`; it should assume `X` of finite type (an infinite disjoint union of points is a counterexample); affects a stated result.
- **Error** in Th at the proof of Corollaire 3.27 (2), p. 436: the source says each `H(t, ·)`, `t < 1`, stabilises the fibres of both `ρ` and `r`; it should be the fibres of `r` and the preimages under `ρ` of the strata, as in the proof of Proposition 2.19; affects the proof.
- **Misprint** in BdFFU at Proposition 2.4 (b): the source says the retraction satisfies `r_π(ν)(𝔞) ≥ ν(𝔞)`; it should be `≤`, as its own proof and JM Corollary 4.8 give; affects a stated result.
- **Error** in JM at Corollary 4.10: the source says the log-smooth pair can be taken adapted to an arbitrary `v`; it should omit this, since Definition 3.5 defines adapted pairs only for quasi-monomial `v` and none exists otherwise; affects a stated result.
- **Error** in JM at Remark 4.11: the source says divisorial valuations are dense in `Val_X` with no hypothesis; it should assume `dim X ≥ 1` (in dimension zero the only valuation is trivial); affects a stated result.
- **Gap** in JM at Remark 3.4: the source says a log-smooth pair extending the coordinate divisor near the point exists by Remark 3.3; it should principalize the coordinates together with the exceptional locus, which may pass through the point outside that divisor; affects the proof.

## For the human reviewers

- none
