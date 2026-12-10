# Review of SelmerIwasawaCohomology (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 184 changed lines since `9c39f15`. Each of the six new sections (§§2.26–2.28, 3.23, 4.31, 4.32) was rederived clause by clause, every Check was recomputed, and each of the ten added list lines was checked against its supplier or consumer. No statement is false or unsupported, nothing on `main` is removed or renumbered, and every supplier citation resolves on `main` or at the pins. Accepted, with five small corrections and one format note, none blocking. The main correction is that open pull request #3403 adds §2.12b and §3.15a to this README, covering the same objects as §2.28 and §3.23, and no merge order is stated. Three further corrections repeat, as untouched-text remarks, those of the previous review. Nothing is left for a human to decide.

## C01 — Open pull request #3403 adds §2.12b and §3.15a to this README, covering the objects of §§2.27–2.28 and §3.23, and no order between the two pull requests is stated

If both merge as they stand, the README states the quadratic Weil-restriction comparison twice (§2.12b and §§2.27–2.28) and the `j_*` description along the cyclotomic tower twice (§3.15a and §3.23). Consumers would then cite either copy.

At the head of #3403:

- §2.12b (README line 611) proves, for `R = Res_{K/F}(A_K)` with `K/F` quadratic, the identifications `R(F) ≅ A(K)`, `Sel_n(R/F) ≅ Sel_n(A/K)` and `Ш(R/F) ≅ Ш(A/K)`, the 2-killed errors of the sum–difference isogeny and its partner, and the `±` decompositions.
- §3.15a (line 2173) gives the triangle `RΓ(X, j_*T) → RΓ(U, T) → ⊕_{v∈Σ₀} RΓ(G_{k(v)}, H¹(I_v, T))[−1]` and its limit along the cyclotomic `ℤ_p`-tower.

The two heads conflict in this README. The description's paragraph on other open pull requests names #4811, #3027, #4628 and #4629, but not #3403.

The smallest repair is to name #3403 in that paragraph and state which merges first. The second to merge then cites the first for what it already states. §§2.27–2.28 and §3.23 are the more general statements (any finite `K/F` and any isogeny; every degree, with specialization). The natural order would therefore be this pull request first, with §2.12b becoming a citation of §§2.27–2.28, and §3.15a keeping only what §3.23 does not state (an arbitrary `S′`, which its §3.15b uses). The reverse order works too, if §2.28 then cites §2.12b for the quadratic comparison.

## C02 — The closing remark of §3.15's `j_*` target now contradicts §3.23

A reader of §3.15 is told that the roadmap does not identify `RΓ(X, j_*M_U)` with a Selmer complex in all degrees, which §3.23 now does. The sentence at line 2188, "so no identification of `RΓ(X, j_*M_U)` with a Selmer complex in all degrees is asserted", was true of the README on `main`. §3.23 now states `RΓ(X, j_*M_U) ≅ Fib(C(G_{F,S}, M) → ⊕_{v∈Σ} Cone(infl_v))`, which it calls the mapping fibre of §2.21 with `infl_v` at `Σ`, in every degree. Ending the sentence with "here; §3.23 gives it in every degree" would make it accurate.

## C03 — Untouched text: §3.22 (i) (lines 2329–2341) re-proves a tensor comparison that the pinned Tau Ceti has

This repeats C01 of the previous review, which this head does not repair: the *Needs* line at line 2341 still reads "§3.0 (…); PadicMeasuresIwasawaAlgebras §§4.4–4.5". The pinned Tau Ceti provides two of the pieces, both in `TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/BaseChange.lean`:

- the coefficient map `TauCeti.completedGroupAlgebra.mapRingHom`, with `continuous_mapRingHom`;
- the isomorphism `TauCeti.completedGroupAlgebra.baseChangeEquiv : S ⊗[R] R[[Γ]] ≃ₐ[S] S[[Γ]]`, for `S` finite and free over `R`.

Citing both in (i) and in its *Needs* line would leave as the target only the coordinate description, the compatibility with `ι` and `Tw_κ`, and the topology. No statement changes.

## C04 — Untouched text: the third Check of §3.22 (line 2339) shows that finiteness is needed, not freeness

This repeats C02 of the previous review, which is not repaired: the Check still opens "Finite freeness is needed for the tensor comparison". Its example `R′ = ℤ_p⟦Y⟧` is not finite over `ℤ_p`. Freeness is not needed: for `R = ℤ_p⟦T⟧ → R′ = R/(T)`, `R′ ⊗_R R⟦X⟧ = ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧ = R′⟦X⟧`, although `R′` is finite and not free. "Finiteness is needed" would say what the Check shows.

## C05 — Untouched text: §4.30 passes `H²(F, ℤ_p(1))` to an inverse limit without citing §0.10, and the ClassFieldTheory contract (line 3258) credits Layer 5 with an invariant it states only at finite level

This repeats C03 of the previous review, which is not repaired. The route of §4.30 (line 3133) uses `lim_cor H²(F_m, ℤ_p(1)) ≅ ℤ_p` through the local invariant. §0.10 asks that every interchange of `H²` with an inverse limit cite it (line 154), but the *Needs* line of §4.30 (line 3143) omits §0.10. ClassFieldTheory Layer 5 on `main` gives `invMap_brCor` and `h2MuEquivZMod_mixed`, and nothing with `ℤ_p(1)` coefficients. The repair:

- add §0.10 to §4.30's *Needs* line;
- in the contract sentence, write "Layer 5's local invariant on `Br F` and on `H²(F, μ_{p^m})`, which corestriction preserves".

## N01 — The bookkeeping lists do not name what the new sections own or use

The scope list (lines 3218–3221) names none of the new objects:

- the finite-level and `p^∞` comparison (§2.26);
- the Weil-restriction and quadratic-twist Selmer and Ш comparisons (§§2.27–2.28);
- the all-degree `j_*` complex and its cyclotomic control (§3.23);
- the mod-`p` detection (§4.31);
- the compact ordinary specialization (§4.32).

Separately, `### From Mathlib` lacks `ContinuousCohomology.tateShafarevich`, which §2.27 now cites, as §2.12a already did.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.26 exact sequence | `X₀(11)/ℚ`, `p = 5`; `E(ℚ)[2^∞] = ℤ/4`, `m = 1` | rank 0, `Ш = 0`: `Sel_{5^∞} = 0`, `Sel_5 = ℤ/5`; `(ℤ/4)/2 = ℤ/2`, class of the order-4 point | holds | none |
| §2.26 inverse system | levels `m + 1 → m` | `p(σy − y) = σ(py) − py`, `p^m(py) = x`: level-`m` Kummer class; `E[p^{m+1}] ⊂ E[p^∞] --p-->` equals `--p--> E[p^m] ⊂` | commutes | none |
| §2.26 Checks 1–3 | `ℤ/p^k` torsion, `Sel_{p^∞} = 0`; `Sel_{p^∞} = ℚ_p/ℤ_p`, `E(F)[p] = 0` | `(ℤ/p^k)/p^m = ℤ/p^{min(m,k)}`; `Sel_{p^m} = p^{−m}ℤ_p/ℤ_p`, limit `ℤ_p`, bottom `1/p` spans `Sel_p` | true | none |
| §2.27 (ii)–(iii) | `K = F`; `F = ℚ`, `K` quadratic, `v` split, inert, ramified; real `v` complex in `K` | `#Coind((ℤ/n)²) = n^{2[K:F]}`; split: two factors `ℚ_v`; `H¹(ℝ, Coind M) = H¹(ℂ, M) = 0` | holds | none |
| §2.27 Mackey route | `a ∈ G_v ∩ gG_Kg⁻¹` | `f(g⁻¹ad) = (g⁻¹ag)·f(g⁻¹d)`: the conjugated module on `G_w`, decomposition group of `w` | consistent | none |
| §2.28 (i) on points | `a ↔ (a, σa)` in `R_K = A_K²`; `x ∈ A(F)`, `σy = −y` | `ψ(x, y) = (x+y, σ(x+y))`; `ψ′ψ(x, y) = (2x, 2y)`; `ψψ′(a) = 2a` | holds | none |
| §2.28 (ii), Check 1 | `y² = x³ − x` over `ℚ`, any quadratic `K`; odd `n` | kernel contains `{(t, t) : t ∈ A(ℚ)[2]} ≅ (ℤ/2)²`; odd `n`: errors killed by `2` and `n`, so zero | holds | none |
| §2.28 (iii), Check 3 | `ψ′ψ = [2]` on dimension `2g` | `deg[2] = 2^{4g}`, `deg ψ = 2^{2g}` ⇒ `deg ψ′ = 2^{2g}`; `2` invertible on `ℚ_p`-spaces | holds | none |
| §3.23 all degrees | `Cone(infl_v)`; `Σ = ∅` | `H⁰ = 0`, `H¹ = H¹/H¹_ur`, `H² = H²(F_v)`, `H³ = 0` (`cd_p Ẑ = 1`, `cd_p G_v = 2`); `Σ = ∅` gives `C(G_{F,S}, M)` | holds | none |
| §3.23 degrees ≥ 3 | Poitou–Tate at `Σ` | `⊕_{v|p} H²(F_v, M) ↠ H⁰(G_{F,S}, M^∨(1))^∨` (dual of an injection) ⇒ `H²(G_{F,S}) ↠ ⊕_Σ H²` ⇒ `H³(X, j_*) = H³(G_{F,S})` | holds | none |
| §3.23 Check 1 | `F = ℚ`, `p` odd, `Σ = {ℓ}`, `M = μ_p` | `v_ℓ(ℓ) = 1` ⇒ cokernel 0; `Br(ℤ[1/pℓ])[p] = ℤ/p ↪ Br(ℚ_ℓ)[p]`; `Br(ℤ[1/p])[p] = (ℤ/2)[p] = 0`; `H²(U, μ_p) = ℤ/p` | true | none |
| §3.23 (a), Check 3 | `p = 2`, `F = ℚ`; `F′ ⊇ ℚ(μ_4)` | `H³(G_{ℚ,S}, ℤ/2) = Ĥ³(ℝ) = ℤ/2`; zero over `ℚ(μ_4)`; `Λ` free over `O[⟨c⟩]` ⇒ `H³(G_{ℚ,S}, T ⊗ Λ) = 0` | holds | none |
| §3.23 (c), Check 2 | `Δ = {±1}`, `p = 2`; `κ = 1`, `T = O` | `E[Δ] = E × E` ⇒ `A = O⟦X⟧[1/2]²`, `A_𝔮` a DVR; `r = 0`: `Tor₁^A(H¹_Iw[1/p], E) ≅ E` | holds | none |
| §3.23 twist direction | Conventions `g(ℓ ⊗ t) = [g]⁻¹ℓ ⊗ gt` | `T ⊗ Λ ⊗_{Λ,κ} O`: `g` acts by `κ(g)⁻¹g`, giving `T(κ⁻¹)`; `κ = χ^{−k}` gives `T(k)` | consistent with §3.16 | none |
| §4.31 (i), Check 1 | model `ℤ_p ⊕ ℤ/p²`, `x = (0, t)` | `p²x = 0` ⇒ `x ⊗ 1 = 0`; `x₁ = (0, t mod p)` lies in the image of `E[p^∞]`, not of `E[p] = ⟨pt⟩` | criterion consistent | none |
| §4.31 (ii), Check 3 | `Sel_{p^∞} ≅ ℚ_p/ℤ_p`, `E(F)[p] = 0`; `(ℚ_p/ℤ_p)²` | `lim Sel_{p^m} = ℤ_p`, `H¹_f` a line, nonzero map injective; on a plane one localization is not enough | holds | none |
| §4.32 (i)–(ii), Check 2 | `F_v^+T = T` | `S_Λ = H¹(𝐓)`, `Q = 0`; (ii) is `0 → H¹(𝐓)/(γ−1) → H¹(T) → H²(𝐓)[γ−1] → 0` | holds | none |
| §4.32 (ii), map to `Q[γ−1]` | change `x` by `(γ−1)z` | `b` changes by `loc(z)`, class in `Q` unchanged; class 0 iff `x − (γ−1)z ∈ S_Λ`; onto `Q[γ−1]` | exact | none |
| §4.32 (iv), Check 1 | `q_v = 5`, `a_v = 2`; `u = 1` | `X² − 2X + 5 ≡ X(X − 2) mod 5`: unit root `u ≡ 2`; `u = 1` ⇒ `a_v = 6 > 2√5 ≈ 4.47` | `H⁰(K_v, F^-T) = 0` holds | none |
| §4.32 (iv), places `w ∤ p` | `V = V_pE` | `h⁰ = 0`, `h² = h⁰(V*(1)) = h⁰(V) = 0`, §2.14 ⇒ `H¹(K_w, V) = 0` = finite condition | holds | none |
| §3.15, last `j_*` remark (affected) | §3.23 | §3.15 says no all-degree identification is asserted; §3.23 asserts the fibre identification in every degree | out of date | C02 |
| §2.28, §3.23 against #3403 | quadratic `K/F`; `X = Spec 𝒪_F[1/p]` | §2.12b states `Sel_n`, `Ш`, `[2]`-errors, `±` splitting; §3.15a the `R¹j_*` triangle, equivalent to `Cone(infl_v)` by Hochschild–Serre | same objects | C01 |
| §3.22 Check 3 (untouched) | `ℤ_p⟦T⟧ → ℤ_p` | `ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧ = R′⟦X⟧`: finite, not free, comparison holds | wording | C04 |
| §4.30 route (untouched) | `F = ℚ_p` | `H²(ℚ_p, ℤ_p(1)) = lim Br[p^m] = ℤ_p` needs §0.10 | citation | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.26 | TauCetiRoadmap.EllipticCurves Layer 7 | yes, `main` | yes: `Sel_m`, the `[m]`-Kummer sequence, local Kummer maps | — |
| §2.26 | ArithmeticGaloisDuality §R02.1.2 (*Long exact sequences for continuous cohomology*) | yes, `main` | yes, discrete coefficients included | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.30 | yes, `main` | yes: `Res(X)(T) = Hom(T ×_S S′, X)`, representability for abelian schemes | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.31 | yes, `main` | yes: splitting over `K̄`, Galois permuting the factors | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.32 | yes, `main` | yes: abelian variety of dimension `[L:K] dim A` | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.33 | yes, `main` | yes for Tate modules; the finite level is the route's own step | `ℓ` invertible: every `p` over number fields |
| §2.28 | AbelianSchemesAndArithmeticModuli §§A6.31, A6.34 | yes, `main` | yes: matrix `[[1, 1], [1, −1]]`, degree `2^{2g}`, composite `[2]`, `±` split of `A(L) ⊗ ℚ` | — |
| §3.23 | ArithmeticGaloisDuality §R02.4.3 (*Poitou–Tate duality and the nine-term exact sequence*) | yes, `main` | yes: the cokernel of `H² → ⊕_S H²` | — |
| §3.23 | ArithmeticGaloisDuality §R02.4.4 (*Cohomological dimension of `G_{K,S}`*) | yes, `main` | yes: high degrees from real places | — |
| §3.23 | ArithmeticGaloisDuality §D7.3 (*Cochain tensor comparison for profinite groups*) | yes, `main` | yes: flat terms for free `ρ`, termwise base change along `A → A/I` | stated over a complete local ring; applied on each local factor of `Λ` |
| §3.23 | ArithmeticGaloisDuality §D7.3 (*Cohomological finiteness and perfect amplitude*) | yes, `main` | yes: finite type under (F); `cd_p G_v ≤ 2` | — |
| §3.23 | SchemeAndStackFoundations §2.15 | yes, `main` | yes: `gabber_affine_proper_base_change`, `etale_galois_comparison` | — |
| §3.23 | SchemeAndStackFoundations §2.2 | yes, `main` | yes: Leray spectral sequence | — |
| §3.23 | DerivedModuleAlgebra §1.1 (Derived limits of towers) | yes, `main` | yes: *Exactness of the derived limit* (triangulated) | — |
| §3.23 | DerivedModuleAlgebra §1.T.1 | yes, `main` | yes: Mittag-Leffler `lim¹ = 0`, Milnor sequence | — |
| §3.23 | TauCetiRoadmap.ProfiniteCohomology Layer 11 | yes, `main` | yes: `cd_p Ẑ = 1` | — |
| §4.31 | TauCetiRoadmap.EllipticCurves Layer 7 | yes, `main` | yes: local Kummer maps | — |
| §4.32 | ArithmeticGaloisDuality §R02.1.2 (long exact sequences; continuous sections) | yes, `main` | yes | — |
| §4.32 | ArithmeticGaloisDuality §R02.1.3 (*Rationalisation of lattice cohomology*) | yes, `main` | yes: `H¹(T) ⊗ ℚ_p = H¹(V)` | — |
| §4.32 | ArithmeticGaloisDuality Layer R02.4 | yes, `main` | yes: local duality at `w ∤ p` | — |
| §4.32 | TauCetiRoadmap.EllipticCurves Layers 1–4 | yes, `main` | yes: formal group (1), Weil pairing (2), `π² − a_qπ + q = 0` and ordinarity (3), `0 → E₁ → E₀ → Ẽ_ns → 0` (4) | — |

- Previous review (pull request #5059 at `6e2ba98`): no findings. Its three small corrections lie in untouched text and are not repaired here (quoted in C03–C05).
- Source locators: the change adds none. Of the seeded sample, only §4.31 lies in the change; it has no locator and was rederived from §§2.26 and 4.26. §§2.21 and 3.8, which §3.23 uses, were read for what it takes from them. The other twelve sample targets lie in untouched text.
- Own sections read for what the new ones use: §§2.12, 2.12a, 2.14, 2.21, 3.0, 3.8, 3.15, 4.12, 4.26; consistent. None of the new sections restates one of them.
- Library declarations opened at the pins:
  - Mathlib: `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`), `PowerSeries.exists_isWeierstrassFactorization` (`PowerSeries/WeierstrassPreparation.lean`).
  - Tau Ceti: `ContinuousCohomology.shapiroIso` and `res_comp_shapiroIso_inv` (`Shapiro/AllDegrees.lean`), `ContCohomology.DiscreteShortExact.delta_shapiroMap` (`Shapiro/Canonical.lean`), `shapiroMap_comp_corestriction` (`Corestriction/AllDegrees.lean`; the subgroup must be open, and `G_K` is), `FunctorOfPoints.weilRestriction_obj` and `weilRestrictionBasePointsEquiv` (`WeilRestriction/Basic.lean`), `WeierstrassCurve.hasse_bound` (`EllipticCurve/HasseBound.lean`); `completedGroupAlgebra.baseChangeEquiv` for C03.
- Added list lines, ten: Layer 2, 3 and 4 Dependencies; the consumer paragraph; From Mathlib, Tau Ceti, EllipticCurves, SchemeAndStackFoundations, DerivedModuleAlgebra and AbelianSchemesAndArithmeticModuli.
  - All are true and carry no statement.
  - The consumer paragraph matches the gap contracts of CMRankZeroConverse §2.1 (`central-jstar-control`), RankOneConverse §3.1 (`quadratic-abelian-sha`) and §5.1 (`good-local-torsion-comparison`), and RankZeroOneBSDPartII §2.1 (`cgls-ordinary-control`) on `main`. Each new section states what its contract asks.
- Record: no layer or item of the README at `9c39f15` is removed, retitled or renumbered. Six headings are added, and old lines change only by text added at their end. `main` has not changed this folder or its cited suppliers since `9c39f15`, and no file outside the pull request's folders changes.
- Dependency check: `depcheck: 31 roadmaps, 150 edges, 0 problem(s)`. Automatic checks: all passed. `Suggested.lean` is unchanged; elaborated with `lake env lean`, it gives six `declaration uses sorry` warnings and nothing else.
- Downstream use: not applicable to a review of the change; no headline theorem is added or changed.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjectures.
- ArithmeticGaloisDuality supplies the cochains and duality that the new sections cite.
- EulerSystemsAndKolyvaginSystems §8.31's `augmentationControl` is discrete restriction control, a different object from §4.32's compact specialization.
- ModularIwasawaMainConjectures forms Kato's `j_*` Iwasawa complex but takes its comparisons from this roadmap, so §3.23 is owned here.
- ArithmeticStatisticsPartVII uses the sequence of §2.26 inside a proof route, without stating it as a target.
- FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.9 (general connected–étale sequence) does not state the Frobenius eigenvalue of §4.32 (iv).
- The only shared objects are those of open pull request #3403 in this same roadmap (C01).

Source independence: changed passages only. Five passages were compared with two sources, and none shares wording beyond what the mathematics forces:
- §3.23 (a) with Kato 2004, 12.2.1 (extraction line 4011);
- §3.23 (c)'s discrete-valuation claim with Kato 12.1.3–12.1.4 (lines 4001–4003);
- §3.23's vanishing above degree two with Kato 8.2 (lines 2509–2510);
- §3.23 (c)'s exact sequences and §4.32 (ii) with Nekovář 2006, 8.10.2 (line 9505).

The change adds no source locator, and it adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the roadmap's Selmer complexes and Iwasawa cohomology are those of Nekovář (2006) and Mazur–Rubin (2013). §3.23 is Kato's (2004, §§8.2, 12.2) `j_*` Iwasawa cohomology with its specialization. §§2.26–2.28 and 4.31–4.32 serve the p-converse theorems of Skinner (2020) and Castella–Grossi–Lee–Skinner, through RankOneConverse and RankZeroOneBSDPartII. This rests on the README's references and those consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
