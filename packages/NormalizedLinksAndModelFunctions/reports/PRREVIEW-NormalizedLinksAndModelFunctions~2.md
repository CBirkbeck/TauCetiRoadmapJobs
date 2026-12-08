# Review of NormalizedLinksAndModelFunctions (pull request #4796 at 8241663)

**Verdict:** accepted

**Summary.** Accepted. There are no findings: every statement held on the instances computed below, the fifteen sampled targets match their sources at the cited numbers, and the README's corrections to Thuillier, Boucksom–de Fernex–Favre–Urbinati and Jonsson–Mustaţă are right. The head is the commit the previous review read, and that review had no findings; its two small corrections and two format notes are therefore still open and are repeated here, none blocking. The first correction is that 5.1 and 5.5 restate, for regular schemes with a strict normal crossings divisor, what ToroidalEmbeddings plans, without citing it; the second is that the description overstates "Noetherianity alone". Nothing is left for a human to decide.

## C01 — For a regular scheme with a strict normal crossings divisor, 5.1 and the second and third bullets of 5.5 restate what ToroidalEmbeddings plans, without citing it

An implementer would formalise the identification of stratum blow-ups with star and barycentric subdivisions twice. ToroidalEmbeddings, which the merge order places two lines before this roadmap, covers every regular toroidal scheme `(X, U)` in its design: its 3.4 defines the cone complex of a toroidal scheme (for a regular `X` with a strict normal crossings divisor, one of its standing examples, 2.3 and 3.1), its 6.2 proves that blowing up the closure of a stratum gives the star subdivision, and its 6.3 that blowing up all strata gives the barycentric subdivision. A log resolution of 5.5 has `Y` regular and `D_π` strict normal crossings, so `(Y, Y ∖ Supp D_π)` is such a scheme.

The README compares these objects only with LogCalabiYauPairs, and its reason for stating them here (Scope, lines 1372–1374: they are needed on Noetherian schemes, "which a roadmap over a field does not reach") does not apply to ToroidalEmbeddings, which works over Noetherian bases. The Scope also still calls ToroidalEmbeddings a "proposed roadmap name" (line 1398).

The smallest change: in 5.5 cite ToroidalEmbeddings 6.2 and 6.3 for the cone-complex half of the second and third bullets, keeping as this roadmap's own the coefficient `a_E = Σ_{i ∈ J(η)} a_i` and the statements about skeleta; and add ToroidalEmbeddings to the "Compared, not imported" paragraph, saying that 5.1 keeps the case where `Y` is regular only along `D`. It is a correction and not a finding because ToroidalEmbeddings is a design on the board, neither on main nor an open pull request.

## C02 — The description says every argument rests on Noetherianity alone, which the head contradicts

The summary block's "Approach and generality" reads "All arguments are affine-local and rely on Noetherianity alone, so the theory covers every locally Noetherian scheme". At the head, 5.5–5.7 need quasi-excellent `ℚ`-schemes and characteristic-zero resolution, 4.3 uses the excellence of `R`, and the routes of 1.7 and 4.4 use Nagata compactification, which is not affine-local. A reader of the description would expect the limit theorems on every locally Noetherian scheme.

Text that would be right: "The spaces `X^ℶ` and `NL(X, Z)`, their topology and the integral-closure criterion are built affine-locally from Noetherianity alone, so they cover every locally Noetherian scheme; model-function density holds in every residue characteristic, and the limit theorems hold on quasi-excellent `ℚ`-schemes."

## N01 — No supplier contract names the provider of regular schemes

5.3–5.7 use regular schemes (`Y` regular, `X ∖ Z` regular; 5.5, line 1129), but no supplier contract says where regularity of a scheme comes from. The pinned Tau Ceti has `TauCeti.AlgebraicGeometry.IsRegular` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`), which SchemeAndStackFoundations §4.13 records; either would do under "From Tau Ceti" or "From TauCetiRoadmap.SchemeAndStackFoundations".

## N02 — The two definitions `Suggested.lean` repeats belong to the base roadmap, not only to its Part II

`IsIntegralOverIdeal` and `idealIntegralClosure` are fixed in the Conventions of IntegralClosureOfIdealsAndReductions and declared in its `Suggested.lean`; Part II repeats them and says so in its docstrings. The module docstring here (lines 45–47), the two definition docstrings and the Scope paragraph (lines 1342–1343) name only Part II. Naming the base roadmap as well would point a reader to the owner.

## Verified sound

| Target | Instances tried | README / Lean side | Computed independently | Result |
|---|---|---|---|---|
| 1.1 seminorms bounded by one | `k[u]`, `ℤ`, zero ring, `A → A_𝔭` | `M₁(0) = ∅`; `|2|_∞ ∉ M₁(ℤ)`; extension `p(a/s) = p(a)` | `p(1) = 1 ≠ 0 = p(0)`; `|2|_∞ = 2 > 1`; `p(s) = 1` off the centre | holds |
| 1.2 `CentredSeminorm.compactSpace`, `.t2Space` | doubled origin; infinitely many origins; quasi-compact non-Noetherian | twins separated; `σ(η)` has no finite-piece neighbourhood | an affine open holds at most one origin; `c⁻¹(0₁)` meets each piece in an open; pieces closed in `[0,1]^A` | holds |
| 1.3 centre and support | `𝔸¹`; pair `ζ ∈ {ξ}‾` | `c⁻¹(0)` open, `c⁻¹(𝔾_m)` closed | `{p(u) < 1}` open, `{p(u) = 1}` closed; values in `{0,1}` force `{p<1} = {p=0}` | holds |
| 1.4 `CentredSeminorm.map` | `u ↦ u²`; origin `→ 𝔸¹`; closed immersion | `x_r ↦ x_{r²}`; image `s⁻¹(Y)` | `p(u²) = r²`; `p` vanishes on `I_ζ` iff the support prime contains it | holds |
| 1.6 separation (for `t2Space`) | same centre, `|f|(x) < |f|(y)` | `(f) + 𝔪^N` separates | `v_y = v_y(f)`, `v_x = min(v_x(f), N·v_x(𝔪)) > v_y(f)` for large `N` | holds |
| 2.1 tubes | `(𝔸¹, 0)`; `k[u] → k[[u]]`; `Z = ∅`, `Z = X` | `T = {x_r}`; unique extension | `p ≤ qⁿ` on `Iⁿ` with `q = max p(f_i) < 1`; both degenerate tubes empty | holds |
| 2.2 `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `𝔸²` at `0`; open immersion; `Z = X` | `(1, √2) ↦ (1, √2 − 1)` | `v(w/u) = √2 − 1`; `(f⁻¹U)^ℶ` compact gives closedness; `T(X′, f⁻¹Z)` is the full preimage | holds |
| 2.3 `NormalizedLink.compactSpace`, `.t2Space`, `exists_homeomorph_slice` | slices by `𝔪`, `(u, w²)`; `𝔞 = ⊤`, `⊥` | `(2, 1) ↦ (1, 1/2)` | `min(2, 2·1) = 2`, rescaled `min(1, 1) = 1`, `v(𝔪) = 1/2`; `|⊤| = 1`, `|⊥| = 0`: empty slice, empty link | holds |
| 2.4 generic fibre | `R[x]`; `R[x,y]/(xy − ϖ)`; empty special fibre | disc; annulus; empty | `|x||y| = e⁻¹`, both `≤ 1`, so `e⁻¹ ≤ |x| ≤ 1`; flatness gives image `𝒳_k` | holds |
| 2.5 links at infinity, closed points | `(ℙ¹, ∞)`; closed point | `|f| = e^{t·deg f}` | `|1/u| = e^{−t} < 1` at `∞`; opposite sign gives `e^{t} > 1`; germs `a/s` have `p(s) = 1` | holds |
| 3.1 divisorial points | blown-up node; non-finite normalization | `N_E = 2`, `v(x) = v(y) = 1/2`; `𝒪_{Y,η}` a DVR | `1/2 + 1/2 = 1 = v(ϖ)`; `A[t]/(πt − 1) = F`; `Γ(Y′, 𝒪) = Ā[t]` not finite | holds |
| 3.2 functions of ideals | `(x, ϖ)` on `R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; constant `1` | `log|ϖ^m𝔞| + m` with `m = 1`: `−0 + 1 = 1`; value `−1` at `x_E` | holds |
| 3.3 `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `(u², w²)`; `uw = 0`, `Z = V(u)`; `k[u, ε]/(ε²)`; a field | `uw ∈ Ī`, `u ∉ Ī`; density of `X ∖ Z` needed | `a + b ≥ 2 min(a, b)`; `1 < 2` at `(1,1)`; `ε² = 0` integral, `p(ε) = 0`; field forces `I = ⊤` | holds |
| 4.1 `exists_approx_log_absIdeal` | `(𝔸¹, 0)`; `(𝔸², 𝔪)`; `𝔟 = (w)`; empty slice | `PL = ℚ`; `max = log|𝔪| = −1` | `v(𝔟 + 𝔞^N) = min(v(𝔟), N)` separates; `log|w| = −∞` on `w = 0`; empty slice needs `n = 0` | holds |
| 4.2 `FlagIdeal.eval`, `FlagIdeal.exists_approx_eval` | `⊤, 𝔟, ⊥` flag; constant `1`; `t = p/q` | `max(log|𝔟|, −m)`; `t·φ = max(log|𝔟|, −t)` | supremum between `e^{m_top} > 0` and `e^{m_bot}`; `𝔟_μ = 𝔞_{⌈μ/p⌉}^q` gives `q·(t·φ)` | holds |
| 4.3 model functions (not statable) | blown-up node; `ℙ¹_R` with `(x, ϖ)` | `φ_{𝒳_k}(x_E) = 1`; `φ_{−E}(x_E) = −1` | `0 + 0 + 2·(1/2) = 1`; `div(x) = E₁ + E` gives `1/2 = v_{x_E}(x)` | holds |
| 4.4 density of divisorial points | `Spec K`; `ℙ¹_k`; dimension zero | one point; `t·ord_p → σ(p)` | `|φ_D(x_E)| ≤ ε` gives `ε𝒳_k ± D ≥ 0`; closure of `X̄ ∖ X` has fibre dimension `< d` | holds |
| 5.1 dual complex (C01) | chain `D₁, D₂, D₃` in two orders; two curves meeting twice | non-isomorphic simplicial sets, same realization | order `1<2<3`: vertex 2 is a `d₀` and a `d₁`; order `2<1<3`: none is | holds |
| 5.3 retraction | weights `(1, 2)` in `(u, w − u)`; two axes with `D = V(u − 1)` | `ρ(x) = Mon(1, 1)`; no continuous retraction | `v(w) = min(2, 1) = 1`, `1 < 2`; `x_t, y_t → σ(O)`, images `σ(η₁) ≠ σ(η₂)` | holds |
| 5.4 skeleta of models | `(u + w′, w′)` with weights `(1, √2)`; SNC models `𝒳 ≥ 𝒴` | `v = val_{(u, w′),(1, √2)}`; `p_𝒳 ∘ p_𝒴 = p_𝒴` | `v(u) = min(1, √2) = 1`; `Sk(𝒴) ⊆ Sk(𝒳)` is fixed by `p_𝒳`; `Σ b_i v(E_i) = 1` | holds |
| 5.5 log resolutions (C01) | `(𝔸²_ℚ, 𝔪)` twice blown up; `I_N = xy(x, y)`; `Z = X` | `a_{E′} = 1`; nonlinear value | `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`, `min = 1`; `w₁ + w₂ + min(w₁, w₂)`; `0` invertible nowhere | holds |
| 5.6 limit theorem | `(1, √2)` on `𝔸²_ℚ`; regular curve; `Z = ∅` | `ρ_π(ν) = ord_E`; one point | `ord_E(w) = 1 ≤ √2`; `Z = ∅` gives empty slice and empty `Δ` | holds |
| description (C02) | 4.3, 5.5–5.7 | "rely on Noetherianity alone" | 5.5 needs quasi-excellent `ℚ`-schemes; 4.3 needs `R` excellent | small correction |

Downstream use: `NL(X, Z)` is Hausdorff, compact for Noetherian `X`, and homeomorphic to `S_𝔞` (Summary), 8 clauses: Noetherian `X` → Mathlib `AlgebraicGeometry.IsNoetherian`; closed `Z` → Mathlib `IsClosed`; `X^ℶ` with its topology → 1.2 `CentredSeminorm`; support → 1.3 `CentredSeminorm.support`; `T(X, Z)` → 2.1 `puncturedTube`; orbits → 2.3 `SameOrbit`; `𝔞`, `V(𝔞)`, `|𝔞|`, `S_𝔞` → Mathlib `IdealSheafData`, `.support`, 1.6 `absIdeal`, 2.3 `slice`; conclusion → 2.3 `NormalizedLink.compactSpace`, `.t2Space`, `exists_homeomorph_slice`.

Downstream use: the integral-closure criterion (Summary, 3.3), 6 clauses: locally Noetherian `X` → Mathlib `IsLocallyNoetherian`; `Z` closed, nowhere dense → Mathlib `IsClosed`, `interior Z = ∅`; `I`, `J`, `V(I) ⊆ Z` → Mathlib `IdealSheafData`; `Ī` → the repeated definition `idealIntegralClosure` (N02); `v_x` on `T(X, Z)` → 1.6, 2.1; criterion → 3.3 `le_idealIntegralClosure_iff_forall_mem_puncturedTube`.

Downstream use: `S_𝔞 ≅ lim |Δ(D_π)|` (Summary, 5.6), 8 clauses: quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; `X ∖ Z` regular → Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular` (N01); strict normal crossings → SchemeAndStackFoundations §4.17; log resolutions, directed → 5.5 with ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; `|Δ(D_π)|` → 5.1 with Mathlib `SSet`; monomial points → 5.2 with LocalUniformization §1.2; transition maps → 5.3, 5.6; slice → 2.3. Not statable at the pins, as the module docstring says: neither library has strict normal crossings divisors on a scheme, log resolutions or monomial valuations.

Overlap check: read LocalUniformization, WeightedBlowUps, LogCalabiYauPairs, IntegralClosureOfIdealsAndReductionsPartII, AdicCoefficientsAndComparisonsPartII, TropicalAndBerkovichArithmetic, AdicSpacesPartV, and the board design ToroidalEmbeddings (found by object). Monomial valuations: LocalUniformization, cited. Integral closure and Rees valuations: IntegralClosureOfIdealsAndReductions and its Part II, cited (N02). Valuative points and `Val_K(X)′`: AdicCoefficientsAndComparisonsPartII, cited. Berkovich spectrum and analytification: TropicalAndBerkovichArithmetic, cited. Dual and cone complexes and stratum blow-ups over a field: LogCalabiYauPairs, compared at another generality. Cone complex and stratum blow-ups of regular strict normal crossings pairs: ToroidalEmbeddings, not cited (C01). Nothing shared with WeightedBlowUps or AdicSpacesPartV; no roadmap on main, open pull request or board package plans `X^ℶ`, punctured tubes or normalized links.

- Earlier review: it had no findings to repair; its C01, C02, N01 and N02 are unchanged because the head is the same commit, and are restated above.
- Source locators checked against the text for the 15 sampled targets, in Th, Fa, dF, BBT, MN, BFJ08, BFJ16, BJ, JM, BdFFU and HS (about 60 locators): each is at the stated number. Read in full: Th Propositions 1.5–1.11, Fa (2.21)–(2.27), (3.1)–(3.15), dF Lemmas 2.5–2.8, BJ §1.1.1, §1.1.3, §2.1, JM §4.3–Remark 4.11, BdFFU §2.2–Proposition 2.4, BFJ16 Propositions 2.2, 3.6, 3.12, MN Propositions 2.4.12, 3.1.6, 3.1.7, HS Theorem 6.8.3.
- The README's corrections are confirmed in the sources: Th Proposition 1.10 (2), BdFFU Proposition 2.4 (b) (its own proof gives `ν(f) ≥ ν_w(f)`), JM Corollary 4.10 and Remark 4.11, HS Theorem 6.8.3 (3).
- Library declarations opened at the pins: Mathlib `Topology/ContinuousMap/StoneWeierstrass.lean`, `Topology/CompactOpen.lean`, `Analysis/SpecialFunctions/Pow/Continuity.lean`, `RingTheory/Valuation/LocalSubring.lean`, `AlgebraicGeometry/ValuativeCriterion.lean`, `AlgebraicGeometry/IdealSheaf/Basic.lean`, `AlgebraicGeometry/Normalization.lean`; Tau Ceti `RingTheory/Valuation/Center.lean`, `AlgebraicGeometry/Blowup/IdealSheaf.lean`, `AlgebraicGeometry/Blowup/ExceptionalDivisor.lean`, `AlgebraicGeometry/Normalization/Finite.lean`, `AlgebraicGeometry/Scheme/Regular/Scheme.lean`, `AlgebraicGeometry/CartierDivisor/Basic.lean`. Neither library declares the integral closure of an ideal, an analytification of schemes or strict normal crossings divisors.
- Cross-roadmap citations resolved at main or at the open heads: the cited sections of TropicalAndBerkovichArithmetic, IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization, ConeComplexesAndSubdivisions, SchemeAndStackFoundations, ResolutionOfSingularitiesCharacteristicZero, ArakelovGeometryAndAbelianHeightsPartII, AdicCoefficientsAndComparisonsPartII, LocalFieldsRamificationPartII, EtaleCohomologyFoundations, StableReduction and LogCalabiYauPairs exist; read for content: TropicalAndBerkovichArithmetic §0.22, IntegralClosure Part II §7.3, LocalUniformization §1.2, ConeComplexesAndSubdivisions §1.1, SchemeAndStackFoundations §4.17, Resolution §7.7, Arakelov Part II §2.4.
- Dependency check output: `depcheck: 47 roadmaps, 176 edges, 0 problem(s)`; no upward or cyclic line. The pull request changes nothing outside the folder.
- Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else. The elaborated types of all 23 declarations agree with the README's generality, with no binder lost. On a copy, `rfl`, `infer_instance`, `simp` and `constructor <;> simp` close none of the nine theorems.
- Automatic checks: all passed on this head.

Source independence: 21 passages compared with 11 sources (the sampled locators, and the docstrings of `FlagIdeal`, `IsIntegralOverIdeal`, `NormalizedLink` and the routes of 2.2, 4.2, 5.7 against BJ §2.1, HS Definition 1.1.1, Fa (3.6), Th Proposition 1.11, BJ Lemma 2.3, JM Corollary 4.10); none shared beyond forced formulas and standard terms. Largest share BFJ16, 22 of about 138 locator mentions (Fa 18, JM 17, Th 15). Contents compared with BFJ16 and Fa: independent; Layers 1–3 have no BFJ16 counterpart, and the order space, tube, quotient is forced by the `*Needs:*` lines of 2.1 and 2.3.

Research link: Layers 1–3 build the spaces of Thuillier 2007 and Fantini 2018; Layers 4–5 are the density and limit theorems used by Jonsson–Mustaţă 2012, Boucksom–de Fernex–Favre–Urbinati 2015, Mustaţă–Nicaise 2015 and Boucksom–Favre–Jonsson 2016 for multiplier ideals, weight functions and Monge–Ampère theory. Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- ZS2 Chapter VI §17: settled as uncertified (paywalled); cited only in the scope paragraph and not read.
- The locators of the unsampled sections (1.5, 1.7, 2.6, 4.1, 4.3, 5.1, 5.2, 5.5, 5.7) were checked for existence of the cited item only where they coincide with a sampled one; the rest were not opened this round.

Automatic checks set aside as false positives: none failed, so none was set aside. Two leads from the review tools were set aside: the lookup of backticked names reported `CentredSeminorm.absIdeal` and `FlagIdeal.exists_approx_eval` as declared nowhere, although both are declared in this roadmap's own `Suggested.lean`; and the listing of elaborated signatures reported a declaration `of`, read from the words "a theorem of LocalUniformization" in the module docstring.

## Source issues

- **Error** in Th at Proposition 1.10 (2), p. 399: the source says `i_X` is an isomorphism onto `X^an` exactly when the locally algebraic `X` is proper; it should be restricted to `X` of finite type, since an infinite disjoint union of rational points gives an isomorphism; affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), p. 444: the source says the incidence complex is independent of the total order up to canonical isomorphism; it should be said of its realization only, a chain of three components giving non-isomorphic simplicial sets; affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b), p. 6 (arXiv v1): the source says the retraction does not decrease `ν(𝔞)`; it should be the reverse inequality `≤`, as the source's own proof shows; affects a stated result.
- **Misprint** in BdFFU at the proof of Proposition 2.4, p. 6: the source says `ν ↦ ν(𝔞)` is convex on a face; it should be concave, as statement (a) and a minimum of affine functions give; affects nothing.
- **Error** in BdFFU at §2.2, after Definition 2.2, p. 5: the source says `ν_w` is normalized exactly when `Σ w_j ord_{E_j}(N) = 1`, for any good resolution; it should be restricted to those making `I_N·𝒪` invertible, as `I_N = xy·(x, y)` with the identity shows; affects a stated result.
- **Error** in JM at Corollary 4.10, p. 27 (arXiv v3): the source says the pair can be chosen adapted to `v`; it should be stated without "adapted", which Definition 3.5 gives only for quasi-monomial `v` and the proof never uses; affects a stated result.
- **Error** in JM at Remark 4.11, p. 27: the source says divisorial valuations are dense in `Val_X`; it should be restricted to `dim X ≥ 1`, since for `X = Spec ℚ` only the trivial valuation exists; affects a stated result.
- **Error** in HS at Theorem 6.8.3 (3), p. 140: the source says that for Noetherian `R` the rank-one discrete valuation rings over each `R/P` suffice; it should include `κ(P)` itself: for `R` a field, `I = 0`, `r = 1` no such ring exists; affects a stated result.

## For the human reviewers

- none
