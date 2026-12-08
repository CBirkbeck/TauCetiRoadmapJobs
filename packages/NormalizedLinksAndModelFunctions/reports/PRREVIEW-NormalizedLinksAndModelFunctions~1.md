# Review of NormalizedLinksAndModelFunctions (pull request #4796 at 8241663)

**Verdict:** accepted

**Summary.** Accepted. There are no findings: every statement held under the instances computed below. The fifteen sampled targets match their sources at the cited numbers and pages, and the corrections the README makes to Thuillier, Boucksom–de Fernex–Favre–Urbinati and Jonsson–Mustaţă are right. There are two small corrections and two format notes, none blocking. The first correction is that ToroidalEmbeddings, earlier in the merge order, already plans the cone complex of a regular scheme with a strict normal crossings divisor and its stratum blow-ups, which 5.1 and 5.5 restate without citing it. The second is that the description overstates "Noetherianity alone". Nothing is left for a human to decide.

## C01 — For a regular scheme with a strict normal crossings divisor, 5.1 and the second and third bullets of 5.5 restate what ToroidalEmbeddings plans, without citing it

An implementer would formalise the identification of stratum blow-ups with star and barycentric subdivisions twice: once here, and once in ToroidalEmbeddings, which comes just before this roadmap in the merge order. ToroidalEmbeddings' accepted design covers every regular toroidal scheme `(X, U)`. Its 3.4 defines the cone complex `Σ_X`, which for a strict normal crossings pair is the orthant complex of the dual complex (its Layer 3 Examples). Its 6.2 proves that blowing up the closure of a stratum of codimension at least two gives the star subdivision at the barycentre, and its 6.3 that blowing up all strata realizes the barycentric subdivision. A log resolution in 5.5 has `Y` regular and `D_π` strict normal crossings, so `(Y, Y ∖ Supp D_π)` is such a toroidal scheme.

The README compares these objects only with LogCalabiYauPairs. Its reason for stating them here (Scope, lines 1372–1374: they are needed "on Noetherian schemes regular along `D`, … which a roadmap over a field does not reach") holds against LogCalabiYauPairs but not against ToroidalEmbeddings, which works over Noetherian bases.

The smallest change: in 5.5, cite ToroidalEmbeddings 6.2 and 6.3 for the cone-complex half of the second and third bullets. Keep as this roadmap's own the coefficient `a_E = Σ_{i ∈ J(η)} a_i` and the statements about skeleta. Then add ToroidalEmbeddings to the "Compared, not imported" paragraph, saying that 5.1 keeps the case where `Y` is regular only along `D`. This is not a finding because ToroidalEmbeddings is still a board design, neither an open pull request nor on main.

## C02 — The description says every argument rests on Noetherianity alone, which the head contradicts

The summary block's "Approach and generality" reads "All arguments are affine-local and rely on Noetherianity alone, so the theory covers every locally Noetherian scheme". The head says otherwise:

- 5.5–5.7 need quasi-excellent `ℚ`-schemes and characteristic-zero resolution;
- 4.3 needs the excellence of `R`;
- the routes of 1.7 and 4.4 use Nagata compactification, which is not affine-local.

A reader of the description would expect the limit theorems for every locally Noetherian scheme. Text that would be right: "The spaces `X^ℶ` and `NL(X, Z)`, their topology and the integral-closure criterion are built affine-locally from Noetherianity alone, so they cover every locally Noetherian scheme; model-function density holds in every residue characteristic, and the limit theorems hold on quasi-excellent `ℚ`-schemes."

## N01 — No supplier contract names the provider of regular schemes

5.4–5.7 use regular schemes (`Y` regular, `X ∖ Z` regular; for example 5.5, line 1129), but no supplier contract names where they come from. The pinned Tau Ceti has `TauCeti.AlgebraicGeometry.IsRegular`, which SchemeAndStackFoundations §4.13 records; either would do under "From Tau Ceti" or "From TauCetiRoadmap.SchemeAndStackFoundations".

## N02 — The two definitions `Suggested.lean` repeats belong to the base roadmap, not its Part II

`IsIntegralOverIdeal` and `idealIntegralClosure` are IntegralClosureOfIdealsAndReductions' definitions: they appear in its `Suggested.lean` and are fixed in its Conventions, and IntegralClosureOfIdealsAndReductionsPartII repeats them. The module docstring of `Suggested.lean` (lines 45–47) and the Scope paragraph (lines 1342–1343) name only the Part II. Naming the base roadmap as well would point a reader to the owner.

## Verified sound

| Target | Instances tried | README side | Computed independently | Result |
|---|---|---|---|---|
| 1.2 `CentredSeminorm.compactSpace`, `.t2Space` | line with doubled origin; zero ring; quasi-compact non-Noetherian `X` | twins at `0₁`, `0₂` separated by the ideal of `0₂` | `c⁻¹(0₁)`, `c⁻¹(0₂)` disjoint opens; `M₁(0) = ∅` as `p(1) = p(0)`; pieces are closed in `[0,1]^A` | holds |
| 1.4 `CentredSeminorm.map` | `u ↦ u²` on `𝔸¹`; origin `Spec k → 𝔸¹` | `x_r ↦ x_{r²}`; point `↦ σ(0)` | `|u|(f^ℶ x_r) = |u²|(x_r) = r²`; `σ(0)` is the only point with support the origin | holds |
| 1.5 scaling | `x_r`; archimedean `|·|_∞` on `ℤ`, `t = 2` | `x_r^t = x_{r^t}`; fixed points exactly `σ(ξ)` | `|1+1|² = 4 > 2`; `p^t = p`, `t ≠ 1` forces values in `{0, 1}` | holds |
| 1.6 values of ideals | `(u², uw)` at weights `(1, 2)`; `(u)` on `𝔸¹` | `v = min(2, 3) = 2`; `v(𝔟·(u)) = 3` | `v_{x_r}(u) = −log r`, `v_{σ(0)} = ∞`, `v_{σ(η)} = 0` | holds |
| 1.7 `i_X` | `𝔸¹`, `ℙ¹`, doubled origin, `⊔_ℕ Spec k` | bijective without properness for `⊔_ℕ Spec k` | one point per copy on both sides; Th Prop 1.10 (2) fails there, so the finite-type correction is right | holds |
| 2.1 tubes | `(𝔸¹, 0)`, `(𝔸², 0)`, `Z = ∅`, `Z = X`, `k[u] → k[[u]]` | `T(𝔸¹, 0) = {x_r}`; `σ(0) ∉ T(𝔸², 0)` | `x_r` extends as `r^{ord}`; `σ(η)` has `|u| = 1`, lies outside the tube | holds |
| 2.2 `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `𝔸²` at `0`; open immersion `𝔸² ∖ {(1,0)}` | `(1, √2) ↦ (1, √2 − 1)` in chart `(u, w/u)` | properness needed: points centred at `(1, 0)` are missed; full preimage plus closed map gives homeomorphism | holds |
| 2.3 `NormalizedLink.compactSpace`, `.t2Space`, `exists_homeomorph_slice` | `(𝔸², 0)`, slices by `𝔪`, `(u, w²)`; `𝔞 = ⊤`, `⊥` | `(2, 1) ↦ (1, 1/2)` | `min(1, 2·½) = 1`, value `½` on `𝔪`; `⊤` and `⊥` give empty slice and empty link | holds |
| 2.4 generic fibre | `R[x]`; `R[x,y]/(xy − ϖ)`; `𝔸¹_K` as its own model | disc; annulus; empty | Gauss point is `x_E`; `e⁻¹ < |x| < 1` reduce to node; `𝒳_k = ∅` gives empty slice | holds |
| 3.2 functions of ideals | `(x, ϖ)` on `R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; constant `1` | on the blow-up `N_E = 1`, value `−1` at `x_E`; `φ_{𝒳_k} = v(ϖ) = 1` | holds |
| 3.3 `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `(u², w²)` vs `(uw)`, `(u)`; `uw = 0`, `Z = V(u)`; `Z = ∅`; `⊔_ℕ 𝔸²` | `(1,1)`: `1 < 2`; `v(w) = ∞` on `T` | `u ∉ Ī`; `w ∉ Ī` modulo prime `(u)`, so nowhere density is needed; Rees valuations have `v(I) > 0` by minimality | holds |
| 4.1 `exists_approx_log_absIdeal` | `(𝔸¹, 0)`; `(𝔸², 𝔪)`; `𝔟 = (w)` | `PL = ℚ` on one point; `max(log|u|, log|w|) = −1` | `(w)` is `−∞` at support `w = 0`, so `V(𝔟) ⊆ Z` is needed; slice compact, Stone–Weierstrass applies | holds |
| 4.2 `FlagIdeal.eval`, `FlagIdeal.exists_approx_eval` | `𝔟 + (ϖ)`; constant `1`; `t = 2` | `max(log|𝔟|, −1)`; `2·φ = max(log|𝔟|, −2)` | real supremum over `ℤ` bounded by `e^m` (`|⊥| = 0`), at least `e^{m_top} > 0`, so `log` is finite | holds |
| 4.3 model density (not statable) | `ℙ¹_R` with `(x, ϖ)`; blown-up node | `φ_{−E}`: `−1` at `x_E`, `0` at Gauss point | `φ_{𝒳_k}(x_E) = 0 + 0 + 2·½ = 1`; `div(x) = E₁ + E`, value `½` | holds |
| 5.1 dual complex (C01) | chain `D₁, D₂, D₃`; two curves meeting twice | orders `1<2<3`, `2<1<3` non-isomorphic | vertex 2 is `d₀` of one edge and `d₁` of the other only in the first order; Th 4.4 (2) is false | holds |
| 5.3 retraction | weights `(1, 2)` in `(u, w − u)`; `Y = V(uw)`, `D = V(u − 1)` | `ρ(x) = ord₀`, `v(w − u) = 1 < 2` | BdFFU 2.4 (b) as printed gives `1 ≥ 2`; `x_t, y_t → σ(O)` but retract to `σ(η₁) ≠ σ(η₂)` | holds |
| 5.5 log resolutions (C01) | `(𝔸²_ℚ, 𝔪)`; `I_N = xy(x, y)`; `u(u − 1)`; `Z = X` | `a_E = 1`; `v(I_N) = w₁ + w₂ + min(w₁, w₂)` | `𝔞 = 0` invertible on no nonempty `Y`; identity is a BdFFU good resolution not principalizing `I_N` | holds |
| 5.6 limit theorem | `(1, √2)` on `𝔸²_ℚ`; regular curve | `ρ_π(ν) = ord_E`, `ord_E(w) = 1 ≤ √2` | on a regular curve every log resolution is the identity; slice a point | holds |
| 5.7 `Val_X` | `Spec ℚ`; `Spec ℚ[u]`; arc valuation | density fails in dimension 0 | trivial valuation is not divisorial; arc valuation has `1 + 0 < 2`, so it is not quasi-monomial | holds |
| description (C02) | 4.3, 5.5–5.7 | "rely on Noetherianity alone" | 5.5 needs quasi-excellent `ℚ`-schemes; 4.3 needs `R` excellent | small correction |

Downstream use: `NL(X, Z)` is compact Hausdorff and homeomorphic to `S_𝔞` (README Summary), 8 clauses: Noetherian `X` → Mathlib `AlgebraicGeometry.IsNoetherian`; closed `Z` → Mathlib `IsClosed`; `X^ℶ` and its topology → 1.2 `CentredSeminorm`; support → 1.3 `CentredSeminorm.support`; `T(X, Z)` → 2.1 `puncturedTube`; orbits → 2.3 `SameOrbit`; `𝔞`, `V(𝔞)`, `|𝔞|`, `S_𝔞` → Mathlib `IdealSheafData`, `.support`, 1.6 `absIdeal`, 2.3 `slice`; conclusion → 2.3 `NormalizedLink.compactSpace`, `.t2Space`, `exists_homeomorph_slice`.

Downstream use: the integral-closure criterion (Summary, 3.3), 6 clauses: locally Noetherian `X` → Mathlib `IsLocallyNoetherian`; `Z` closed nowhere dense → Mathlib `IsClosed`, `interior Z = ∅`; `I`, `J`, `V(I) ⊆ Z` → Mathlib `IdealSheafData`; `Ī` → IntegralClosureOfIdealsAndReductions definition repeated as `idealIntegralClosure`; `v_x` on `T(X, Z)` → 1.6, 2.1; criterion → 3.3 `le_idealIntegralClosure_iff_forall_mem_puncturedTube`.

Downstream use: `S_𝔞 ≅ lim |Δ(D_π)|` (Summary, 5.6), 8 clauses: quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; `X ∖ Z` regular → Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular` (N01); strict normal crossings → SchemeAndStackFoundations §4.17; log resolutions and their directed system → 5.5 with ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; `|Δ(D_π)|` → 5.1 with Mathlib `SSet`; monomial points → 5.2 with LocalUniformization §1.2; transition maps → 5.3, 5.6 `ρ_π`; slice → 2.3. Not statable at the pins (no strict normal crossings divisors, log resolutions or monomial valuations), as the module docstring says.

Overlap check: read LocalUniformization, WeightedBlowUps, LogCalabiYauPairs, IntegralClosureOfIdealsAndReductionsPartII, AdicCoefficientsAndComparisonsPartII, TropicalAndBerkovichArithmetic, AdicSpacesPartV, and ToroidalEmbeddings (board design, found by object). Shared objects and their owners:

- valuative points and `Val_K(X)′`: AdicCoefficientsAndComparisonsPartII, cited;
- monomial valuations: LocalUniformization, cited;
- integral closure and Rees valuations: IntegralClosureOfIdealsAndReductionsPartII, cited;
- Berkovich spectrum and analytification: TropicalAndBerkovichArithmetic, cited;
- dual complex, cone complex and stratum blow-ups of normal crossing pairs over a field: LogCalabiYauPairs, compared, at a different generality;
- the cone complex and stratum blow-ups of regular strict normal crossings pairs: ToroidalEmbeddings, not cited (C01).

Nothing is shared with WeightedBlowUps or AdicSpacesPartV. No roadmap on main, open pull request or board package plans `X^ℶ`, punctured tubes or normalized links.

- Source locators checked against the text: the 15 sampled targets, about 60 locators in Th, Fa, dF, BBT, MN, BFJ08, BFJ16, BJ, JM, BdFFU and HS. All hold at the stated number and page. The README's corrections to Th Prop 1.10 (2), Th Déf. et Prop. 4.4 (2), BdFFU Prop 2.4 (b) and JM Remarks 3.3–3.4, Cor 4.10 and Remark 4.11 are confirmed.
- Library declarations: all 31 Mathlib and Tau Ceti names the README cites elaborate at the pins (`#check @` of each, in one file). Opened at the pin: Mathlib `Topology/CompactOpen.lean:600`, `Analysis/SpecialFunctions/Pow/Continuity.lean:191`, `Topology/ContinuousMap/StoneWeierstrass.lean:164`, `RingTheory/RegularLocalRing/Defs.lean:52`; Tau Ceti `RingTheory/Valuation/Center.lean:48`, `AlgebraicGeometry/Blowup/IdealSheaf.lean:191`, `AlgebraicGeometry/Blowup/ExceptionalDivisor.lean:184`, `AlgebraicGeometry/Scheme/Normal.lean:84`, `AlgebraicGeometry/Normalization/Finite.lean:120`, `AlgebraicGeometry/Scheme/Regular/Scheme.lean:68`.
- The docstring's claims about the pins are accurate: neither library has the integral closure of an ideal, Berkovich analytification of schemes or strict normal crossings divisors; Tau Ceti has only affine normal crossings charts over a field (`SmoothPair/AlgebraicChart.lean`).
- Cross-roadmap citations resolved: about 50 section citations to 10 suppliers (on main or at the open heads) and 8 comparison roadmaps; each section exists and says what is claimed. That includes TropicalAndBerkovichArithmetic §§0.22, 0.23, 6.1, 6.4 and Conventions, IntegralClosurePartII §§7.1 (c), 7.3 (c), 11.2 (d), LocalUniformization §§1.2, 6.3, SchemeAndStackFoundations §§0.22, 4.17, ArakelovGeometryAndAbelianHeightsPartII §§2.4, 7.6 (1), StableReduction §1.4 and LogCalabiYauPairs §3.1.
- The dependency check prints `46 roadmaps, 172 edges, 0 problem(s)`. Suppliers all precede the roadmap in the merge order (latest ConeComplexesAndSubdivisions, line 459, against 461).
- Elaboration of `Suggested.lean`: only nine `sorry` warnings. `#check @` of every declaration matches the README's generality, with no binder lost. The one-tactic probe (`rfl`, `infer_instance`, `simp`, `decide`, `aesop`) closes none of the nine theorems.

Source independence: 23 passages compared with 11 sources: the 15 sampled locators, plus BFJ16 Prop 2.2 and Cor 2.4 against the routes of 4.3–4.4, JM Cor 4.10 against 5.7, MN (2.2.2) against 2.4, BJ (2.2) against 4.2, HS Def 1.1.1 against the Lean docstring, Th Prop 1.11 against 2.2 and Fa Lemma (3.11) against 2.3. None shares wording beyond forced formulas and standard terms. Largest share: BFJ16, 22 of about 168 locator mentions (Fa, MN and JM have 18 each). Contents compared with BFJ16 and Fa: independent; Layers 1–3 have no BFJ16 counterpart, and the order space → tube → quotient is forced by the `*Needs:*` lines.

Research link: Layers 1–3 build the spaces of Thuillier 2007 and Fantini 2018. Layers 4–5 are the density and limit theorems that Jonsson–Mustaţă 2012, Boucksom–de Fernex–Favre–Urbinati 2015, Mustaţă–Nicaise 2015 and Boucksom–Favre–Jonsson 2016 use for multiplier ideals, weight functions and Monge–Ampère theory. This rests on the README's Downstream consumers and the sources read.

## Not verifiable

- ZS2 Chapter VI §17: settled as uncertified (paywalled). It is cited only in the scope paragraph and was not read.

Automatic checks set aside as false positives: no automatic check failed on this head (the text scanners, the check that every supplier comes earlier in the merge order, and the build of the Lean file all passed), so none was set aside. Two leads from the review tools were set aside. The lookup of cross-roadmap citations and backticked names reported two names as declared nowhere, but both are this roadmap's own declarations in `Suggested.lean` (`CentredSeminorm.absIdeal`, `FlagIdeal.exists_approx_eval`), so the lookup should also search the roadmap's own Lean file. The listing of elaborated signatures reported a declaration called `of`, which it read from the phrase "a theorem of LocalUniformization" in the module docstring, so it should skip docstrings.

## Source issues

- **Error** in Th at Proposition 1.10 (2), p. 399: the source says `i_X` is an isomorphism onto `X^an` exactly when the locally algebraic `X` is proper; it should be restricted to `X` of finite type, since for an infinite disjoint union of rational points `i_X` is an isomorphism; affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), p. 444: the source says the incidence complex is independent of the total order up to canonical isomorphism; it should be said of its realization only: a chain of three components gives non-isomorphic simplicial sets for two orders; affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b), p. 6 (arXiv v1): the source says the retraction does not decrease `ν(𝔞)`; it should be the reverse inequality `≤`, as the source's own proof shows; affects a stated result.
- **Misprint** in BdFFU at the proof of Proposition 2.4, p. 6: the source says `ν ↦ ν(𝔞)` is convex on a face; it should be concave, as statement (a) and the minimum of affine functions give; affects nothing.
- **Error** in BdFFU at §2.2, after Definition 2.2, p. 5: the source says `ν_w ∈ Val^N_X` exactly when `Σ w_j ord_{E_j}(N) = 1`, for any good resolution; it should be restricted to good resolutions with `I_N·𝒪` invertible: for `I_N = xy·(x, y)` and the identity, `ν_w(I_N) = w₁ + w₂ + min(w₁, w₂)`; affects a stated result.
- **Gap** in JM at Remark 3.3, p. 20 (arXiv v3): the source says a regular `W` with a simple normal crossing divisor, birational over `X`, extends to a log-smooth pair; it should be restricted to `W → X` an isomorphism off `D_W`, which Remark 3.4 does not check; affects the proof.
- **Error** in JM at Corollary 4.10, p. 27: the source says the pair can be chosen adapted to `v`; it should be stated without "adapted", which Definition 3.5 gives only for quasi-monomial `v` and the proof never uses; affects a stated result.
- **Error** in JM at Remark 4.11, p. 27: the source says divisorial valuations are dense in `Val_X`; it should be restricted to `dim X ≥ 1` (and `D ≠ ∅` in Remark 3.9), since for `X = Spec ℚ` only the trivial valuation exists; affects a stated result.
- **Misprint** in BFJ16 at the proof of Proposition 2.2, p. 10 (arXiv v2): the source says `φ_{mA} = log|𝔞|` and `φ_{D+mA} = log|𝔟|`; it should be `φ_{D+mA} = log|𝔞|` and `φ_{mA} = log|𝔟|`, given `𝔞 = π_*𝒪(D + mA)` and `𝔟 = π_*𝒪(mA)`; affects nothing.
- **Gap** in BFJ16 at the proof of Proposition 2.2, p. 10: the source says the ideal of the closure of `c(x)` separates `x` and `y` when the centres differ; it should be the ideal of the centre whose closure omits the other, as both values are negative otherwise; affects the proof.
- **Error** in HS at Theorem 6.8.3 (3), p. 140: the source says for Noetherian `R`, testing rank-one discrete valuation rings over each `R/P` suffices; it should be the Noetherian valuation rings, `κ(P)` included: for `R` a field, `I = 0`, `r = 1` no such ring exists; affects a stated result.

## For the human reviewers

- none
