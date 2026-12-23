<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43469#issuecomment-7974575824 -->
Review (claude) of b42f57c

Verdict: accepted

**Source independence:** 11 passages compared with 9 sources (CHLS07, HKO26, ABE25, AAO14, Hut14, EN18, EHK16, Man03, KMOS07), none shared beyond formulas and hypothesis lists that can be written one way; largest share KMOS07, 30 of 222 source mentions in the layers; contents compared with KMOS07 §§4.1–4.7: independent (Layers 8–9 split and reorder its material, and the order they keep is forced by the Needs lines §8.3 → §8.5 → §9.1 → §9.2 → §9.3 → §9.4).

**Research link:** Layer 3 states the embedding functions and full fillings of McDuff–Siegel (2025); Layers 5–6 the Legendrian algebra, disk surgery and merodromies of Casals–Gao (2024); Layers 8–10 the monopole groups and Floer homotopy types used by Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the README's sources, opened at MSi25 §1.2b, CG24 §4, KMOS07 §4.

**Scope:** mainstream mathematics — headline facts: Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007); Manolescu, Geom. Topol. 7 (2003); Artstein-Avidan–Ostrover, IMRN (2008, 2014). Venue read in the text for Manolescu (running foot); the others as the README's references and the filed DOIs give them, arXiv versions read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no statement was found false, unsupported or unowned, the Lean file elaborates with `sorry` as its only warning, and every supplier section and library declaration it cites resolves and states what is used. The mathematics of all ten layers was recomputed (the table below gives the values for the sampled targets and the headline facts), the fifteen sampled targets were read against their sources at the locators, and the 25 filed definitions are all carried. There are four small corrections and one format note, none blocking; the port applies them.

Source independence: 11 passages compared with 9 sources (CHLS07, HKO26, ABE25, AAO14, Hut14, EN18, EHK16, Man03, KMOS07), none shared beyond formulas and hypothesis lists that can be written one way; largest share KMOS07, 30 of 222 source mentions in the layers; contents compared with KMOS07 §§4.1–4.7: independent (Layers 8–9 split and reorder its material, and the order they keep is forced by the Needs lines §8.3 → §8.5 → §9.1 → §9.2 → §9.3 → §9.4).

Research link: Layer 3 states the embedding functions and full fillings of McDuff–Siegel (2025); Layers 5–6 the Legendrian algebra, disk surgery and merodromies of Casals–Gao (2024); Layers 8–10 the monopole groups and Floer homotopy types used by Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the README's sources, opened at MSi25 §1.2b, CG24 §4, KMOS07 §4.

Scope: mainstream mathematics — headline facts: Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007); Manolescu, Geom. Topol. 7 (2003); Artstein-Avidan–Ostrover, IMRN (2008, 2014). Venue read in the text for Manolescu (running foot); the others as the README's references and the filed DOIs give them, arXiv versions read.

## C01 — The correction term `n(Y, s, g)` of §10.3 uses `σ(X)` without saying what it is or where it comes from

A reader meets `n(Y, s, g) = ind_ℂ(D⁺) − (c₁(s_X)² − σ(X))/8` (§10.3, line 1744) and finds every other input explained in the following sentences (the collar, `s_X`, `Â`, the rational square, the spectral domain), but not `σ(X)`. The only signature the cited suppliers define is that of a closed four-manifold (FourManifolds, Conventions: the signed signature of the intersection lattice of a closed connected oriented topological 4-manifold); here `X` has boundary. Nothing false is stated: for `∂X = Y` a rational homology sphere the intersection form on `H₂(X; ℚ)` is nondegenerate (the map `H²(X, ∂X; ℚ) → H²(X; ℚ)` is the isomorphism the same paragraph already uses for the rational square), so the two usual readings (the form on `H₂(X; ℚ)`, or on the image of `H²(X, ∂X)` in `H²(X)`) agree, and its signature `b⁺ − b⁻` is the number meant in Man03 §6. The smallest change: add one clause after the rational square, "`σ(X)` is the signature `b⁺ − b⁻` of the intersection form on `H₂(X; ℚ)`, nondegenerate for the same reason", and name AlgebraicTopology §6.4 (Poincaré–Lefschetz duality, which gives the form) on the Needs line of §10.3. A sign witness would help a formaliser: for `X` the closed four-ball, `σ = 0`, `c₁² = 0`, and `n(S³) = ind_ℂ(D⁺) = 0`, as the `S³` Check already has it.

## C02 — The theorems cited in §5.4 for `∂² = 0` and invariance are stated for knots with one base point

§5.4 fixes a link `Λ` with base points `t₁, …, t_m`, at least one on each component, and then cites "EN18 Theorems 3.8 and 3.10; ENS02 §3" for degree `−1`, `∂² = 0` and invariance (line 884). EN18 Theorems 3.8 and 3.10 (EN18 lines 602–605 and 632–633) are stated for an oriented Legendrian knot with one base point, and so are ENS02 Theorems 3.7 and 3.10 (ENS02 lines 245, 289). For links EN18 gives only Remark 3.4 (one base point on each component, EN18 lines 452–459), and Ng03 §2.5, which the README already cites for the algebra, is where the link case over `ℤ[t₁^{±1}, …, t_k^{±1}]` with one base point per component is treated (Ng03 lines 361–374). Likewise the sentence "EN18 §3.1 uses the algebra `A′_Λ = ℤ⟨a₁, …, a_N, t₁^{±1}, …, t_m^{±1}⟩`" (line 869) describes Remark 3.4, where the number of `t`'s is the number of components. The statements are cited remarks, not targets, and I know no instance on which they fail; but a reader who opens the locators finds less than the sentence says. Smallest change: cite "EN18 Theorems 3.8 and 3.10 for knots; Ng03 §2.5 and EN18 Remark 3.4 for links with one base point on each component", and say that for several base points on a component the statement is the same after the standard reduction (or name a source for it).

## C03 — §2.3 attributes rational Borel cochains to a supplier section that states them for `Hℤ` and `MU`

§2.3 says "the Borel cochains are those of GeneralizedCohomology §5.7 for the torus `S¹`" (line 388) directly after fixing rational coefficients. GeneralizedCohomology §5.7 builds its Borel comparison `Γ_BT D_R(Y, A) ≃ F(Σ∞(ET ×_T Y, ET ×_T A), R)` for `R = MU, Hℤ`; it has the Borel construction `ET ×_T Y`, not rational cochains. The definition of the index does not depend on this: it uses only the space `X_{hS¹}`, the class `u` and singular cohomology with `ℚ` coefficients, each of which has a provider, and the last Check of §2.3 shows why `ℚ` and not `ℤ` is right. Smallest change: "the Borel construction `ES¹ ×_{S¹} X` is that of GeneralizedCohomology §5.7; its rational cohomology is singular cohomology of that space".

## C04 — "Staircase-shaped" is this roadmap's name, but §3.3 reads as if MSi25 used it

§3.3 defines "staircase-shaped" and closes the sentence with "(MSi25 §1.2)" (lines 529–532). MSi25 §1.2b describes the Fibonacci staircase as a piecewise linear zigzag that alternately slopes up and is horizontal, with non-smooth points accumulating at `τ⁴` (MSi25 lines 203–209), and uses "outer" and "inner corner"; it has no term "staircase-shaped". A reader searching the literature for the term finds nothing. Say that the name is this roadmap's and that MSi25 §1.2 is the source of the description.

## N01 — Convention 1 lists the sign conventions of AAO14 and HK19 but not that of CHLS07 and HKO26, which write `ω₀ = Σ dy_j ∧ dx_j` and `Σ dp_i ∧ dq_i` (CHLS07 line 168; HKO26 line 51). No capacity changes under the anti-symplectic involution; one clause beside the other conversions would save a reader the check.

## Questions for the author

- §2.2 states that `ehzCapacity K`, the infimum over absolutely continuous loops, "is this minimum for every convex body `K`". AAO14 Proposition 2.7 takes the minimum over piecewise smooth loops and HK19 Definition 2.1 over `W^{1,2}` loops. That an absolutely continuous generalized characteristic whose speed is only integrable has action at least `c_EHZ(K)` follows, I believe, by reparametrizing to unit `h_K`-speed, but I did not find it stated at the cited locators. Is there a locator for the `W^{1,1}` case, or should the sentence say "after reparametrization"? (For the ellipsoid the two Lean theorems do not depend on this: the value is computed directly.)
- The README names no end goal (the filed text gives none, and the package report says so). If a consumer roadmap is planned, its name belongs in the first two sentences of the Summary.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SymplecticContactAndFloerTopologyDictionary/Suggested.lean` from the content checkout: two warnings, both `declaration uses 'sorry'` (the two theorems), nothing else. No `set_option`, no sorry'd data, no `example`, no `lemma`; four Mathlib module imports, no roadmap or other-package import; one module docstring in the required form; docstrings on all six declarations.

**Headline theorems.** The Summary names three facts. (1) Actions on `∂Ē(a)` and `c_EHZ(Ē(a)) = min_j a_j`: stated (`exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid`, `ehzCapacity_closedEllipsoid`). (2) Gauge change of the Chern–Simons–Dirac functional and (3) exclusion of irreducible trajectories at reducible ends: named in the module docstring as not statable, with the missing carriers. I checked the reason at the pin: `TauCeti.SpinCStructure.halfSpinorBundle` is the rank-four bundle (`TauCeti/Topology/VectorBundle/SpinStructure/Spinor.lean`), and no three-dimensional spinor bundle, induced determinant connection or blown-up configuration space was found under `TauCeti/Topology/VectorBundle/SpinStructure` or `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative`. No statable headline is absent, none is forced through a stand-in.

**Padding probe.** Both sorried theorems were tried on a copy of the file with `simp`, `rfl`, `infer_instance`, `simp` unfolding the four definitions, and `exact ciInf_const`: none closes either. Neither restates a definition; both need the integration of `γ̇ = s J∇q(γ)` along an absolutely continuous loop. Nothing is padding.

**Binder check.** The six elaborated types were compared with the README: `{ι} [Fintype ι]` on all; `(ha : ∀ j, 0 < a j)` on both theorems; `[Nonempty ι]` on the capacity value. Degenerate index type, checked by elaboration: for `ι = Empty`, `closedEllipsoid a = univ`, its frontier is empty (the first theorem is vacuous, correctly without `Nonempty`), and `⨅ j : Empty, _ = 0`, so `[Nonempty ι]` is needed for the second to say what the README says ("`n ≥ 1`").

**Truth of the two Lean statements** (by hand). On `∂Ē(a)` the normal cone at `x` is `ℝ≥0 ∇q(x)`, `∇q(x)_j = 2πx_j/a_j`. The field `ae_hasDerivAt` gives `γ̇ = i s ∇q(γ)` a.e. with `s ≥ 0`, `s = |γ̇|/|∇q(γ)|` integrable on `[0, T]`; so `γ_j(t) = e^{2πiσ(t)/a_j} γ_j(0)`, `σ = ∫₀ᵗ s`. The Lean action is `½ ∫₀ᵀ Re⟪−i·i s∇q, γ⟫ = ½ ∫ s · 2q(γ) = σ(T)`. `exists_ne` and periodicity give `σ(T) > 0`; `γ(T) = γ(0)` and `q(γ(0)) = 1` give a `j` with `γ_j(0) ≠ 0` and `σ(T)/a_j ∈ ℤ_{>0}`. For the value: the circle `(a_{j₀}/π)^{1/2} e^{2πit/a_{j₀}} e_{j₀}` has `q = 1`, derivative `i·(2π/a_{j₀})γ`, action `½ · a_{j₀} · (2π/a_{j₀})(a_{j₀}/π) = a_{j₀}`; the lower bound is `m a_j ≥ min_j a_j`.

**Adversarial table** (sampled targets, headline facts, targets a remark touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 model domains | `E(1, x)`; ball; cylinder; `N_k(1,2)` | `vol E(1,x) = x/2`; `vol B⁴(r) = (πr²)²/2`; `N_k(1,2) = 1,2,2,3,4,4,5,6,6`; `N_k(πr²,…) = ⌈k/n⌉πr²`; `N_k(πr², ∞,…) = kπr²` | hold | none |
| 1.2 capacities, normalized vs `1`-normalized | `n = 1`; `n ≥ 2` with `d`; the map `π ρ(A)²` under `S = diag(2, ½)` | `m ≤ c(E(a)) ≤ m` from `B((m/π)^{1/2}) ⊂ E(a) ⊂ Z((m/π)^{1/2})` after a permutation; `d(B(1)) = π`, `d(Z(1)) = 2π`, `d(E(a)) = min a_j`; `ρ(S(B(1))) = ½` so `π ≤ π/4` would follow | hold; the non-example is excluded by monotonicity | none |
| 1.2 conversion to CHLS07 | `c(B) = 1` normalization, `B²ⁿ(r²)` of radius `r` (CHLS07 lines 163–180) | Gromov radius `= sup r² = w/π`; `d/π` has values `1` on `B(1)`, `2` on `Z(1)` | holds | none |
| 1.4 cylindrical capacity | `P(a)`, `E(a)`, dimension two, the capacity `d` | `c_Z(P(a)) ≤ min a_j` by a permutation; `Z²(r) = B²(r)`; three cases bounded/unbounded give `d(A) ≤ d(A′)`; the fourth cannot occur | hold | none |
| 1.5 Hofer–Zehnder | `F = f(π|z|²)` on `B²(r)`; annulus | `X_F = −J∇F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`; contractible capacity of the annulus `∞` at the pin, `c_HZ ≤ 4π` | hold; matches `TauCeti.IsHZNormalized` and `IsContractibleHZAdmissible` field by field | none |
| 2.1 action and orientation | `∂B(r)`; `∂Ē(a)`; face of `P̄(π,π)`; reversed loop | `πr²`; `σ(T) = m a_j`; `½ ∫₀¹ ⟨2πz₁, z₁⟩ = π`; reversal gives `−A` | hold | none |
| 2.2 `c_EHZ` and the sandwich | `B̄(r)`, `Ē(a)`, `P̄(π,π)`, `K_s ⊂ K′ ⊂ int K ⊂ K″ ⊂ K_t` | `πr²`, `min a_j`, `π`; `s²c ≤ c(int K) ≤ t²c`; Viterbo for the width: `(πr²)ⁿ/n! ≤ vol K` | hold; monotonicity and homogeneity of the extension are AAO14 Lemma 2.4 | question above on the loop class |
| 2.3 Fadell–Rabinowitz | free orbit; sphere of `ℂᵏ`; `S¹/(ℤ/2)` with `ℚ` and `ℤ` | `1`; `k`; `1` rationally, `∞` integrally (`H^{2k}(ℝP^∞; ℤ) = ℤ/2`, generated by powers) | hold; GR24's `max{k : c*u^k ≠ 0}` is one less, as said | C03 |
| 2.4 loop space, `Γ_H` | single mode `e^{2πkJt}x_k`; `S⁺`; pseudo-index both ways | `−Jẋ = 2πk x`, `A₀ = πk|x_k|²`; `A₀ = ½` on `S⁺`; stabilizer `ℤ/k`; `ind(h(ξ) ∩ S⁺) = ind(ξ ∩ h⁻¹(S⁺))` | hold; inner product and `A_H` as CHLS07 lines 246–268; `ξ ∩ h(S⁺)` as GR24 line 97 | none |
| 2.5 Ekeland–Hofer | ball; cylinder; scaling `H_s(z) = s²H(z/s)` | `⌈k/n⌉πr² = ⌊(k+n−1)/n⌋πr²` (CHLS07 lines 294–298); `kπr²`; slope of `H_s` unchanged, `A_{H_s}(sx) = s²A_H(x)` | hold | none |
| 3.1–3.4 embedding functions | ball; scaling; `E(1,x)` full filling; model staircase | `√x ≤ c ≤ x`; `c_{(X,sω)} = c/s`; `x/(2c_X²) = vol X`; rise `½ + ⅛ + … = 2/3`, limit `5/3` | hold | C04 |
| 4.1 relative Euler number | disc with `z^d`; `z̄`; twist by `g` of degree `d` | `d` zeros of index `+1` for `z^d − δ`; `−1`; adds `d` | hold; consistent with each other | none |
| 4.2 relative classes | unknot in `S³`; `S¹ × {p} ⊂ S¹ × S²`; `α = β` | one point (`H₂(S³) = 0`); empty (`[α] ≠ 0`); contains `0` | hold; chain-level definition as Hut14 lines 1442–1452; agrees with EmbeddedContactHomologyDictionary §1.4 | none |
| 4.3 relative `c₁` | closed case; trivial cylinder; twist on `ℂ`; change of `τ` | `⟨c₁(E), Z⟩`; `0`; `0` versus `1`; `+Σ m_i d_i − Σ n_j e_j` from 4.1 | hold | none |
| 5.1 Legendrian links | standard unknot; front crossing; three strands `0, 1 + x², 2 + 2x²` | `y = ∓3x(1−x²)^{1/2}`, one chord of length `2` at a nondegenerate maximum; equal `z`, different `y`; second derivatives `2, 4, 2`, triple point with chords `1, 1, 2` | hold | none |
| 5.3 Maslov potential (used by 5.4) | unknot; one base point; crossing | `1 − 0 + 1 − 1 = 1`; total change `U − D = −2 rot`, `|t| = −2 rot` as EN18 §3.1; `m(a₋) − m(a₊)` as EN18 Remark 3.4 | hold | none |
| 5.4 Chekanov–Eliashberg algebra | unknot; `t = 1`; odd `|t|`; odd chord in the commutative quotient | `∂a = 1 + t^{−1}` (EN18 Example 3.5); `∂a = 2`; `∂(ta − at) = −t∂a − (∂a)t`; `[a,a] = 2a²` | hold; `TauCeti.IsDGAlgebra` grades by `R`-submodules, so scalars sit in degree `0`, as the last Check says | C02 |
| 5.5 augmentations | unknot over `𝔽₂`, characteristic `≠ 2`, and with `t = 1` over `ℚ`; `rot ≠ 0` | `ε(t) = 1`; `ε(t) = −1`; none (`2` is a unit); a `t` of nonzero degree cannot go to a unit | hold; as EN18 §4.1 and Remark 4.1 | none |
| 6.1 cobordisms | trivial cylinder; filling | `e^s α₀` vanishes on `ℝ × Λ`; compact part bounded by `{T} × Λ` | holds; all clauses as EHK16 Definition 1.1 | none |
| 6.2 disk surgery | moment map sign; torus period; balanced model; mirror `s = 0` | `ι_X ω₀ = dµ` for `X = (−ix, iy)` (both `1` on `(1,0)` at `(1,0)`); `λ₀ = ½a² d(φ₁+φ₂)`, period `πε = ½∫_{|w|<ε}|w|^{−1}dA`; winding `−1` on `Ω₁`, `+1` on `Ω₂(s)`, integral over `Ω₂` increasing from `0` to `∞`; mirror has `−∫_{Ω₁} < 0` | hold; rank `2g` of the intersection form forces crossings in positive genus | none |
| 7.1 Liouville manifolds (context of 7.2) | `ℂⁿ`, `T*M`, `T*ℝ`, symplectization, open disc | flow `e^{t/2}z`; `Z = p∂_p`; zero section fixed and noncompact; `s` has no interior minimum on a domain with `∂_s` outward; flow leaves the disc | hold; agrees with WrappedFukayaCategoriesDictionary §1.1's finite-type notion | none |
| 7.2 polygons | strip; triangle in `ℂ`; exact energy | `dim R_{k+1} = k − 2`; `E = area`; Stokes: `Σ_i [f_i(x_{i+1}) − f_i(x_i)] = Σ_j (f_{j−1} − f_j)(x_j)` | hold | none |
| 8.1 rational homology spheres | `S³`, `L(p,q)`, `S¹ × S²`, `T³` | `H₁ = 0, ℤ/p, ℤ, ℤ³`; `H¹(Y; ℤ) = Hom(H₁, ℤ) = 0` | hold | none |
| 8.4 gauge change (headline) | `u : Y → S¹`, `h = u^{−1}du = 2πiη`, `F_{B₀^t} = −2πiϕ` | change `¼∫h∧(2F₀ + dβ) = ½∫h∧F₀ = ½(2πi)(−2πi)∫η∧ϕ = 2π²([u] ∪ c₁(s))[Y]`; `L(B₀ + a, φ) = CSD(a, φ)` with factor `1`; gradient `½∗F_{B^t} = ∗da` | holds; functional and metric as KMOS07 lines 804–807 | none |
| 9.1 blown-up gradient and critical points | `b₁ = 0`, `q = 0`; eigenvalue of multiplicity `m`; sign of `λ` | zeros `[B, 0, ψ]`, `ψ` a unit eigenvector (KMOS07 Example 4.2.1); `ℂP^{m−1}` with normal Hessian `λ′ − λ` and `λ`; `ṙ = −Λr ≈ −λr`, stable for `λ > 0` (KMOS07 Definition 4.4) | hold | none |
| 9.2 reducible ends (headline) | `λ₁ > 0 > λ₂`; `λ₁ > λ₂ > 0` | `ψ(t) → φ₁` at `−∞`, `φ₂` at `+∞`; normal operator `ρ̇ + Λρ`: kernel `0`, cokernel spanned by `exp(∫Λ)`; invertible in the second case; near a boundary-stable point `r` grows backwards unless `r ≡ 0` | holds; KMOS07 Remark 4.5.1, Definitions 4.5–4.6 | none |
| 9.3–9.4 complexes | `C^o = 0`; matrices mod 2; `S³` | `∂̌ = ∂̄^s_s + ∂^u_s∂̄^s_u`; entries equal KMOS07 Definition 4.12 and the maps `i, j, p` after it; `j = 0` by gradings `[ξ₋]`, `[ξ₋] − 1` | hold | none |
| 10.1 Conley index | `∅`; linear flow; fixed points | a point; `N/L ≃ (V⁻)⁺`; `(N/L)^G = N^G/L^G` with the base-point convention | hold; index pair as Man03 §5 | none |
| 10.2 suspension categories | `(V_i⁺ ∧ X, q + e_i)`; `(S⁰, 0, ½)`; `(∨S¹, 0)` | isomorphic to `(X, q)` by the identity; no morphisms; `H₁` not finitely generated | hold | none |
| 10.3 Floer homotopy type | `V = ℝ`, `l = −1`; flat four-ball; `G_s` | repeller, index `S¹`, desuspended to `S⁰`; `D⁺(z^m v) = m z^{m−1}(ρ̂(e₁) + iρ̂(e₂))v = 0`; `(z g̃)^p = z^p c = 1` | hold | C01 |

**Sources: the seeded sample.** Read at the locators, each supports the statement as written: 1.1 (GH18 (1.3), line 129; ABE25 Introduction, lines 190–200); 1.2 (HKO26 Definition 1.1, lines 52–56; ABE25 lines 42–49, 202–207; CHLS07 §2.1, lines 156–186); 1.4 (CHLS07 §3.2, lines 475–507; ABE25 lines 60–66); 2.2 (AAO14 Lemma 2.4, Definition 2.6, Proposition 2.7, lines 252–311; AAO08 Theorem 1.3, line 160; HK19 §§2.1–2.3 and Definition 2.1, lines 244–273; AK22 Introduction (3)–(4) and Corollary, lines 176–201, and §11; HKO26 Theorem 1.3, line 129); 2.4 (CHLS07 §2.3.1 and (5), lines 245–268; GR24 §1.2, lines 89–100); 4.1 and 4.2 (Hut14 §§3.1–3.2 and Exercise 3.2, lines 1442–1495); 5.1 (EN18 §§2.1, 3.1, Remark 3.4, lines 183–201, 322–327, 452–475); 5.4 (EN18 Definition 3.1, Figure 4, Remark 3.3, Example 3.5, Theorems 3.8 and 3.10; Ng03 §2.5); 5.5 (EN18 §4.1 and Remark 4.1, lines 1097–1110); 6.1 (EHK16 Definition 1.1 and §1.2, lines 55–68, 76–82); 6.2 (PT20 Definitions 4.7, 4.10, Lemmas 4.11–4.15, §4.5, Definition 4.18; CG24 Definition 4.1, §4.4, Remark 4.5); 7.2 (GPS20 §3.2, line 1650 on); 8.1 (no source: derived from AlgebraicTopology §§6.4–6.5); 9.1 (KMOS07 §§4.1, 4.2, 4.5, Example 4.2.1, Definition 4.4; LM18 Definitions 4.3.1, 4.3.3, 4.5.1, Proposition 4.5.2; Lin18 Chapter 2, Definitions 1.1–1.2; KLMM26 Definitions 3.6, 3.8). No locator is flagged as unverified by the author; the five uncertified works are listed below. The manifest records all 35 works of the reference list.

**Library declarations opened at the pins** (file; all exist). Mathlib: `EuclideanSpace` (`Analysis/InnerProductSpace/PiL2.lean`), `MeasureTheory.integral`, `Manifold.IsSmoothEmbedding`, `AddCircle`, `AddCircle.fourierCoeff` (the unqualified name is deprecated at the pin), `FreeAlgebra`, `LaurentPolynomial`, `MvPolynomial`, `Flow`, `AbsolutelyContinuousOnInterval`, `intervalIntegral`, `HasDerivAt`. Tau Ceti: `TauCeti.SmoothTwoForm.IsSymplecticMap`, `IsSymplectomorphism`, `TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible`, `contractibleHZCapacity`, `TauCeti.contractibleHZCapacity_annulus_eq_top` (with `W = U` the annulus), `hamiltonianVectorField`, `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`, `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall`, `TauCeti.IsDGAlgebra`, `TauCeti.DGAlgAugmentation`, `Flow.exitTime`, `TauCeti.innerProductContactForm`, `TauCeti.standardContactForm` (`dz − x dy`, as Convention 5 says), the two front lemmas of `Geometry/Contact/Standard/Front.lean`, `TauCeti.VectorBundleOrientation.evalFundamentalClass_eulerClass_eq_sum_sign`, `TauCeti.SpinCStructure` with `determinantLine` and `halfSpinorBundle`, `CovariantDerivative.diracOperator`, `CovariantDerivative.IsCliffordCompatible`, `TauCeti.SmoothForm.existsUnique_codifferential_sub_mextDerivₗ_eq_zero`. Every backticked name the README gives as its own (`closedEllipsoid`, `IsGeneralizedClosedCharacteristic`, `closedCharacteristicAction`, `ehzCapacity`, the two theorems) is declared in `Suggested.lean`.

**Duplication, by object.** No Mathlib or Tau Ceti declaration for ellipsoids as symplectic domains, generalized closed characteristics, an Ekeland–Hofer–Zehnder or Gromov capacity, Conley index pairs, Maslov potentials or a Chern–Simons–Dirac functional (grep of both libraries at the pins). Tau Ceti's `Geometry/Symplectic/Capacity/Ball.lean` proves `πr² ≤` the `π₁`-sensitive capacity, a different capacity from §1.5's. The open and main roadmaps have no section defining Gromov width, Conley index, the Chekanov–Eliashberg algebra, Ekeland–Hofer capacities, Fadell–Rabinowitz index, Maslov potentials, ellipsoid embedding functions, merodromies, Lagrangian disk surgery, the blown-up configuration space or the Chern–Simons–Dirac functional; SeibergWittenTheory lists three-dimensional monopole Floer theory as not in scope. No declaration of `Suggested.lean` shares a fully qualified name with another roadmap's.

Overlap check: read WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer, EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SurfacesInFourManifolds; finite-type Liouville manifolds, branes and Floer complexes of stopped sectors: WrappedFukayaCategoriesDictionary (§§1.1, 5.1–5.3, 6.1–6.5), with §7.1 here the complete notion without finite type; nonsqueezing: HeegaardFloer §4.6f; the `π₁`-sensitive capacity and symplectic homology: DGFloer §§6.5, 7.4–7.5, with §1.5 and the filtered groups of §2.2 here beside them; orbit sets, weighted links and relative classes in three-manifolds and the relative first Chern number of a stable Hamiltonian plane field: EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1, with §§4.2–4.3 here the forms in any dimension and for any complex bundle, as planned; relative Euler classes of normal bundles: SurfacesInFourManifolds §2.4, with §4.1 here the general rank-two form; BauerFurutaInvariants (four-dimensional stable cohomotopy classes, `Pin(2)` representation ring): nothing shared.

**Supplier-order audit.** Dependency check: `depcheck: 85 roadmaps, 342 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with EmbeddedContactHomologyDictionary read at the head of the open pull request that adds it (it stands directly above this roadmap in the merge order). No `gap:` token and no "must provide" line; the five planned statements are own sections (§§4.1, 4.2, 8.1, 10.1, 10.2), each with its sentence saying where it belongs, and `additions.json` records them with this roadmap as supplier and no unit file. No roadmap on the never-cite list is cited. Every Needs line writes other roadmaps' sections with the full name and a sign.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeegaardFloer §4.6f | yes | yes | `ω = Im⟨v,w⟩ = Σ dx_j∧dy_j` |
| 1.2 | HeegaardFloer §4.1 | yes | yes | symplectic foundations |
| 1.3 | HeegaardFloer §4.6f | yes | yes | `B(r) ↪ {|z₀| < R}` forces `r ≤ R`, `n ≥ 1` |
| 1.4 | HeegaardFloer §4.6f | yes | yes | same |
| 1.5 | DGFloer §6.0 | yes | yes | `ι_X ω = df` |
| 1.5 | DGFloer §6.1 | yes | yes | periodic orbits |
| 1.5 | DGFloer §6.5 | yes | yes | `π₁`-sensitive capacity |
| 1.5 | HamiltonianReduction §R1a.4 | yes | yes | Hamiltonians with common compact support |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes | yes | normal cone as polar of the tangent cone |
| 2.1 | DGFloer §6.1 | yes | yes | action |
| 2.1 | DGFloer §6.4 | yes | yes | closed characteristics of a regular level |
| 2.2 | DGFloer §7.4 | yes | yes | `FC^{<b}(H)`, estimate with `c = 0` when `∂_sH_s ≥ 0` |
| 2.2 | DGFloer §7.5 | yes | yes | direct limit over slopes, `SH^{=0} ≅ H_{*+n}(W, ∂W)`, `SH_*(D²ⁿ) = 0` |
| 2.3 | GeneralizedCohomology §5.7 | yes | partly | Borel construction for a torus; coefficients `Hℤ`, `MU` (C03) |
| 2.3 | CharacteristicClasses §3.0 | yes | yes | first Chern class as an Euler class |
| 2.3 | AlgebraicTopology §2.1 | yes | yes | singular chains |
| 2.4 | DGFloer §6.1 | yes | yes | action functional |
| 4.1 | CharacteristicClasses §2.2 | yes | yes | Euler class, primary obstruction |
| 4.1 | CharacteristicClasses §2.3 | yes | yes | local indices, closed case |
| 4.1 | CharacteristicClasses §3.0 | yes | yes | determinant line, complex orientation |
| 4.1 | AlgebraicTopology §6.4 | yes | yes | fundamental class of `(S, ∂S)` |
| 4.2 | AlgebraicTopology §2.1 | yes | yes | relative chains, pair sequence |
| 4.2 | ContactGeometry §2.1 | yes | yes | Reeb field |
| 4.2 | EmbeddedContactHomologyDictionary §1.3 | yes (open head) | yes | orbit sets |
| 4.2 | EmbeddedContactHomologyDictionary §1.4 | yes (open head) | yes | nonemptiness, affine structure, concatenation in dimension three |
| 4.3 | CharacteristicClasses §3.0 | yes | yes | `c₁` |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | yes (open head) | yes | zero count with winding zero relative to `τ` |
| 5.1 | ContactGeometry §5.3 | yes | yes | Legendrians in `J¹Q` |
| 5.4 | DGAInfinity §1.1 | yes | yes | cohomological DG algebras |
| 5.4 | SymplecticFieldTheory §0.3 | yes | yes | free supercommutative algebra over `ℚ` |
| 5.4 | SymplecticFieldTheory §0.5 | yes | yes | signed Leibniz rule |
| 6.1 | ContactGeometry §4.1 | yes | yes | symplectization, `ω = −dλ` there (Convention 7) |
| 6.1 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangians |
| 6.2 | CotangentLagrangian §2.2 | yes | yes | same |
| 6.2 | CotangentLagrangian §4.7 | yes | yes | Weinstein neighbourhoods (compact Lagrangians; the collar argument is cited to PT20) |
| 6.2 | HamiltonianReduction §R1a.1 | yes | yes | Hamiltonian paths, compact case |
| 6.2 | HamiltonianReduction §R1a.4 | yes | yes | compactly supported case |
| 6.2 | AlgebraicTopology §2.1 | yes | yes | `H₁(L; ℤ)` |
| 6.2 | AlgebraicTopology §6.4 | yes | yes | intersection form |
| 6.3 | SmoothBundlesConnections §B5.2 | yes | yes | holonomy |
| 6.3 | AlgebraicTopology §2.1 | yes | yes | pair and triple sequences |
| 6.3 | AlgebraicTopology §2.6 | yes | yes | local systems |
| 6.3 | AlgebraicTopology §6.4 | yes | yes | Lefschetz duality |
| 6.3 | ClusterAlgebras §1.1 | yes | yes | exchange matrix with symmetrizer |
| 6.3 | ClusterAlgebras §1.2 | yes | yes | seeds |
| 7.1 | WrappedFukayaCategoriesDictionary §1.1 | yes | yes | finite-type notion; its `T*ℝ` Check read |
| 7.1 | WrappedFukayaCategoriesDictionary §3.1 | yes | yes | Liouville sectors |
| 7.1 | ContactGeometry §4.1 | yes | yes | symplectization |
| 7.1 | ContactGeometry §4.3 | yes | yes | collars |
| 7.1 | DGFloer §6.2 | yes | yes | completion |
| 7.2 | FukayaTheory §2.1 | yes | yes | universal domains |
| 7.2 | FukayaTheory §2.2 | yes | yes | perturbed Cauchy–Riemann section |
| 7.2 | WrappedFukayaCategoriesDictionary §3.1 | yes | yes | sectors |
| 7.2 | WrappedFukayaCategoriesDictionary §4.1 | yes | yes | stops |
| 7.2 | WrappedFukayaCategoriesDictionary §6.2 | yes | yes | Floer data |
| 7.2 | HamiltonianFloerOperations §2.2 | yes | yes | perturbation one-form `K` |
| 7.2 | PseudoholomorphicCurveAnalysis §2.2 | yes | yes | totally real embeddings |
| 7.2 | HeegaardFloer §5.2 | yes | yes | strips |
| 8.1 | AlgebraicTopology §2.1 | yes | yes | homology |
| 8.1 | AlgebraicTopology §6.4 | yes | yes | Poincaré duality |
| 8.1 | AlgebraicTopology §6.5 | yes | yes | linking pairing on torsion |
| 8.2 | SpinGeometry §3.1 | yes | yes | Clifford bundles |
| 8.2 | SpinGeometry §3.2 | yes | yes | Hermitian Clifford modules |
| 8.2 | SpinGeometry §3.3 | yes | yes | compatible connections |
| 8.2 | SpinGeometry §6.1 | yes | yes | Dirac operators |
| 8.2 | FourManifolds §4.1 | yes | yes | `Spinᶜ(n)`, principal lifts |
| 8.2 | SeibergWittenTheory §1.2 | yes | yes | four-dimensional spinor bundles |
| 8.2 | SeibergWittenTheory §1.3 | yes | yes | Spinᶜ connections |
| 8.2 | SeibergWittenTheory §1.4 | yes | yes | `c₁(L) = [iF_A/2π]` |
| 8.2 | CharacteristicClasses §3.0 | yes | yes | `c₁(det S)` |
| 8.3 | SmoothBundlesConnections §B4.2 | yes | yes | gauge group |
| 8.3 | SeibergWittenTheory §1.2 | yes | partly | defines `W⁺`; its identification with `S` on a slice is this README's Check |
| 8.3 | SeibergWittenTheory §4.1 | yes | yes | Sobolev completions (four-dimensional) |
| 8.3 | SeibergWittenTheory §4.3 | yes | yes | global Coulomb gauge (four-dimensional) |
| 8.4 | SpinGeometry §6.1 | yes | yes | `D_B` |
| 8.4 | SeibergWittenTheory §1.4 | yes | yes | curvature normalization |
| 8.5 | SeibergWittenTheory §10.1 | yes | yes | real blowup `(A, ρ, φ)`, `‖φ‖ = 1` |
| 9.2 | HeegaardFloer §2.4 | yes | yes | path charts, index of the linearization |
| 9.2 | SeibergWittenTheory §1.2 | yes | yes | spinor bundles on `ℝ × Y` |
| 9.2 | SpinGeometry §6.3 | yes | yes | Lichnerowicz, positive scalar curvature |
| 9.3 | HeegaardFloer §2.2 | yes | yes | determinant lines |
| 10.2 | GeneralizedCohomology §2.4 | yes | yes | stable category |
| 10.2 | GeneralizedCohomology §5.1 | yes | yes | finite cell spectra |
| 10.3 | FourManifolds §4.1 | yes | yes | `s_X` (signature: C01) |
| 10.3 | SpinGeometry §3.3 | yes | yes | Spinᶜ connection from `Â` |
| 10.3 | SpinGeometry §6.1 | yes | yes | chiral Dirac operator |
| 10.3 | SpinGeometry §6.3 | yes | yes | invertibility on round `S³` |

**Completeness and form.** Every section has a Needs line; every layer ends with Examples and Dependencies; every Check recomputed above is true and separates the definition from a named wrong variant. No machine path, no pull-request number, no process wording in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.SG"` and `core = true`, right for symplectic and low-dimensional topology.

**Downstream use.** The README names no consumer (see the second question). Two statements were taken, the first from the Summary, the second from the filed text's last layer.

- Downstream use: `c_EHZ(Ē(a)) = min_j a_j`, 5 clauses: closed ellipsoid → §1.1 `closedEllipsoid`; generalized closed characteristic → §2.1 `IsGeneralizedClosedCharacteristic` (Mathlib `AbsolutelyContinuousOnInterval`, `HasDerivAt`); action → §2.1 `closedCharacteristicAction` (Mathlib `intervalIntegral`); infimum → §2.2 `ehzCapacity`; `a_j > 0`, `n ≥ 1` → binders `ha`, `[Nonempty ι]`. Written in Lean in the package itself; it elaborates.
- Downstream use: the definition of `SWF(Y, s)`, 8 clauses: rational homology sphere → §8.1; Spinᶜ structure and connection → §8.2; global Coulomb slice → §8.3; `CSD` and `l + c` → §8.4 with LM18 §3.3; `V^µ_λ` and the cut-off flow → §10.3; equivariant Conley index → §10.1; category `𝒞_{S¹}((ℝ, ℂ), ℤ × ℚ)` → §10.2; `n(Y, s, g)` → §10.3, with `σ(X)` named but not defined (C01; the two readings agree). Not statable at the pins, as the module docstring says of the neighbouring headline.

**Filed text.** Filed text: 25 sections compared; departures: none. The 25 filed definitions of board issue 41461 are carried: Gromov width §1.3, cylindrical capacity §1.4, Hofer–Zehnder §1.5, Ekeland–Hofer–Zehnder §§2.1–2.2, Ekeland–Hofer §§2.3–2.5, ellipsoid embedding function §3.1, full filling §3.2, infinite staircase §3.3 (the filed alternating, accumulating notion kept as a definition beside CGHMP Definition 1.2, whose name "infinite staircase" is; see C04 for the name), stabilized function §3.4, relative first Chern number §§4.1–4.3, Maslov potential §5.3, Chekanov–Eliashberg algebra §5.4, disk surgery §6.2, merodromy §6.3, Liouville manifold §7.1, polygons §7.2, Lagrangian brane and Lagrangian Floer cochain complex cited to WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3 and §§6.2–6.5 (read: branes with grading/orientation data, `CF(L, K)` free on intersection points with orientation lines; that roadmap states them in stopped sectors, the filed entries' setting), and the seven monopole entries §§8.3–8.5, 9.2–9.4, 10.3. The rows the package report marks `corrected:` (Maslov potential on `Λ`; even jumps at base points; the cluster comparison as a cited theorem; the Liouville exhaustion clause; connected `Y` in the blow-up and in Layer 9; `F_{B₀^t} = 0` for "flat"; the splitting of `G_s`) each match the README text and the finding they name in the earlier reports; I recomputed the mathematics of each (rows 5.3, 5.4, 7.1, 8.4, 9.1, 10.3 above) and none is put back to its filed wording. The filed rule that `Suggested.lean` declare definitions and short checks is carried in the form the acceptance-test rule allows.

## Not verifiable

- EH90 (Propositions 4 and 5), FR78, Che02, HZ94 (Chapter 3) and KM07 (Definition 22.1.3) are recorded as uncertified and were not read; the statements resting on them (values of `c_k` on ellipsoids and polydiscs, the capacity axioms of `c_HZ`, the integral signs of `∂̂` and `∂̄`) are cited remarks, and their values agree with CHLS07 §2.3.1 and with KMOS07 Definition 4.12 mod 2 where those could be compared.
- EN18 was read in the text extraction of arXiv version 5. There Example 3.5 prints `tb(Λ) = 1` for the standard unknot (line 484), where the formula of its §2.2 gives `−1`, and Remark 3.4 prints the grading of `t_i` as `2 rot(Λ_i)` (line 472), where §3.1 has `−2 rot(Λ)` (line 342). I could not tell a slip of the source from a minus sign lost in extraction, so neither is entered below; the README has `tb = −1` and `|t| = −2 rot`, which I recomputed.
- CW (§§1.2, 3.5, 3.7, 3.9, 4.5–4.6, Theorem 1.1) and STZ19 were not in the sample and were not reread this round; the arithmetic of the merodromy Checks built on them (`rank H₁(L, T) = b + t − 1`, surjectivity of `H₁(L, P) → H₁(L, ∂L)`) was recomputed.
- LeanSearch returned an error for all six declarations; the duplication check rests on Loogle (no hits) and on grep of the pinned libraries.
- Venues other than Man03's were not read from publisher pages (see the `Scope:` line).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the filed text gives the licence class of the sources as "Unknown"; all 30 certified texts were read as arXiv versions, five works are cited by locator only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b42f57ca364f288d836eb2c94c3dd3af929ad767", "job": "REV-PKG-SymplecticContactAndFloerTopologyDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
