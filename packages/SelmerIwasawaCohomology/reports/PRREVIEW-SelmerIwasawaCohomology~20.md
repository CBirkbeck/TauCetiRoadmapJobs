# Review of SelmerIwasawaCohomology (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 184 changed lines since `9c39f15`. The folder's text is the one the previous review read (the commit since then changes another folder only), and the six new sections (§§2.26–2.28, 3.23, 4.31, 4.32) were derived again clause by clause, their Checks recomputed, and every supplier citation and library name resolved again on `main` as it is now and at the pins. No statement is false or unsupported, nothing on `main` is removed or renumbered. Accepted, with five small corrections and one format note, none blocking; all six repeat remarks of the previous review, which this head leaves as they were. Nothing is left for a human to decide.

## C01 — Open pull request #3403 adds §2.12b and §3.15a to this README, on the objects of §§2.27–2.28 and §3.23, and the description does not say that the second to merge cites the first

If both merge as they stand, the README states the quadratic Weil-restriction comparison twice (§2.12b and §§2.27–2.28) and the `j_*` description along the cyclotomic tower twice (§3.15a and §3.23), and consumers could cite either copy.

At the head of #3403, §2.12b (README line 612) proves, for `R = Res_{K/F}(A_K)` with `K/F` quadratic, `R(F) ≅ A(K)`, `Sel_n(R/F) ≅ Sel_n(A/K)`, `Ш(R/F) ≅ Ш(A/K)` and the comparison with `A × A^χ`; §3.15a (line 2174) gives the triangle `RΓ(X, j_*T) → RΓ(U, T) → ⊕_{v∈Σ₀} RΓ(G_{k(v)}, H¹(I_v, T))[−1]` and its limit along the cyclotomic tower. The two heads conflict in this README. The description now lists #3403 under this folder with the rule that whichever merges second is rebased onto the first, but its prose paragraph on other open pull requests names #3403 only for PadicMeasuresIwasawaAlgebras, and a rebase alone keeps both copies.

The smallest repair is one sentence in that paragraph: #3403 also adds §§2.12b and 3.15a to SelmerIwasawaCohomology on the objects of §§2.27–2.28 and §3.23, and the second to merge cites the first for what it already states. §§2.27–2.28 and §3.23 are the more general statements (any finite `K/F` and any isogeny; every degree, with specialization), so the natural order would be this pull request first, §2.12b then citing §§2.27–2.28 and §3.15a keeping what §3.23 does not state (an arbitrary `S′`).

## C02 — The closing remark of §3.15's `j_*` target contradicts §3.23

The sentence at line 2188, "so no identification of `RΓ(X, j_*M_U)` with a Selmer complex in all degrees is asserted", was true of the README on `main`. §3.23 now states `RΓ(X, j_*M_U) ≅ Fib(C(G_{F,S}, M) → ⊕_{v∈Σ} Cone(infl_v))` in every degree and calls it the mapping fibre of §2.21. Ending the sentence with "here; §3.23 gives it in every degree" would make it accurate.

## C03 — Untouched text: §3.22 (i) (lines 2329–2341) re-proves a tensor comparison that the pinned Tau Ceti has

The pinned Tau Ceti has, in `TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/BaseChange.lean`, the coefficient map `TauCeti.completedGroupAlgebra.mapRingHom` and the isomorphism `TauCeti.completedGroupAlgebra.baseChangeEquiv : S ⊗[R] R[[Γ]] ≃ₐ[S] S[[Γ]]` for `S` finite and free over `R`. Citing both in (i) and in its *Needs* line (line 2341) would leave as the target the coordinate description, the compatibility with `ι` and `Tw_κ`, and the topology. No statement changes.

## C04 — Untouched text: the third Check of §3.22 (line 2339) shows that finiteness is needed, not freeness

The Check opens "Finite freeness is needed for the tensor comparison", and its example `R′ = ℤ_p⟦Y⟧` is not finite over `ℤ_p`. Freeness is not needed: for `R = ℤ_p⟦T⟧ → R′ = R/(T)`, `R′ ⊗_R R⟦X⟧ = ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧ = R′⟦X⟧`, although `R′` is finite and not free. "Finiteness is needed" would say what the Check shows.

## C05 — Untouched text: §4.30 passes `H²(F, ℤ_p(1))` to an inverse limit without citing §0.10, and the ClassFieldTheory contract credits Layer 5 with an invariant it states only at finite level

The route of §4.30 (from line 3127) uses `lim_cor H²(F_m, ℤ_p(1)) ≅ ℤ_p` through the local invariant. §0.10 asks that every interchange of `H²` with an inverse limit cite it, and the *Needs* line of §4.30 omits §0.10. ClassFieldTheory Layer 5 on `main` gives the invariant on `Br F` and on `H²(F, μ_{p^m})`, nothing with `ℤ_p(1)` coefficients. The repair: add §0.10 to §4.30's *Needs* line, and in the contract sentence write "Layer 5's local invariant on `Br F` and on `H²(F, μ_{p^m})`, which corestriction preserves".

## N01 — The bookkeeping lists do not name what the new sections own or use

The list under "This roadmap owns" (from line 3215) names none of the new objects: the finite-level and `p^∞` comparison (§2.26), the Weil-restriction and quadratic-twist Selmer and Ш comparisons (§§2.27–2.28), the all-degree `j_*` complex and its cyclotomic control (§3.23), the mod-`p` detection (§4.31), the compact ordinary specialization (§4.32). Separately, `### From Mathlib` lacks `ContinuousCohomology.tateShafarevich`, which §2.27 cites as §2.12a already did.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.26 exact sequence | long exact sequence of `E[p^m] → E[p^∞] → E[p^∞]`; `E(F)[p^∞] = ℤ/p²`, `m = 1` | `ker ι_m = E(F)[p^∞]/p^m`, image `H¹(E[p^∞])[p^m]`; `(ℤ/p²)/p = ℤ/p`, order-`p` points in `p·ℤ/p²` | holds | none |
| §2.26 inverse system | levels `m + 1 → m` | `p(σy − y) = σ(py) − py`, `p^m(py) = x`: the level-`m` Kummer class | commutes | none |
| §2.26 Checks 1, 3 | `ℤ/p^k` torsion, `Sel_{p^∞} = 0`; `Sel_{p^∞} = ℚ_p/ℤ_p`, `E(F)[p] = 0` | `(ℤ/p^k)/p^m = ℤ/p^{min(m,k)}`; `Sel_{p^m} = ℤ/p^m`, limit `ℤ_p` | true | none |
| §2.27 (ii)–(iii) | `K = F`; split, inert, ramified `v`; real `v` complex in `K`; elliptic `A` | `#Coind((ℤ/n)²) = n^{2[K:F]}`; split: two factors `ℚ_v`; `H¹(ℝ, Coind M) = H¹(ℂ, M) = 0` | holds | none |
| §2.28 (i) on points | `x ∈ A(F)`, `σy = −y`, `a ∈ A(K)` | `ψ′ψ(x, y) = (2x, 2y)`; `ψψ′(a) = a + σa + a − σa = 2a` | holds | none |
| §2.28 (ii), Check 1 | `y² = x³ − x` over `ℚ`; odd `n` | `(t, t)`, `t ∈ A(ℚ)[2] ≅ (ℤ/2)²`, maps to `2t = 0`; `ker ψ ⊆ ker 2`, `2·coker = 0`; odd `n`: both zero | holds | none |
| §2.28 Check 3 | `ψ′ψ = [2]` in dimension `2g` | `deg [2] = 2^{4g}`, `deg ψ = 2^{2g}` ⇒ `deg ψ′ = 2^{2g}` | true | none |
| §3.23 all degrees | `Cone(infl_v)`; `Σ = ∅` | cone cohomology `0`, `H¹/H¹_ur`, `H²(F_v)`, `0` in degrees 0–3 (`cd_p Ẑ = 1`, `cd_p G_v = 2`); `Σ = ∅`: `C(G_{F,S}, M)` | holds | none |
| §3.23 degrees ≥ 3 | Poitou–Tate at `Σ` | `⊕_{v|p} H²(F_v, M) ↠ H⁰(G_{F,S}, M^∨(1))^∨` (dual of an injection) ⇒ `H²(G_{F,S}) ↠ ⊕_Σ H²` ⇒ `H³(X, j_*) = H³(G_{F,S})` | holds | none |
| §3.23 Check 1 | `F = ℚ`, `p` odd, `Σ = {ℓ}`, `M = μ_p` | `v_ℓ(ℓ) = 1`: cokernel 0; `Br(ℤ[1/pℓ])[p] = ℤ/p ↪ Br(ℚ_ℓ)[p]`; `Br(ℤ[1/p])[p] = (ℤ/2)[p] = 0`; `H²(U, μ_p) = ℤ/p` | true | none |
| §3.23 (a), Check 3 | `p = 2`, `F = ℚ`; `F′ ⊇ ℚ(μ_4)` | `H³(G_{ℚ,S}, ℤ/2) = ℤ/2` from the real place; zero over totally imaginary `F′`; `H⁰_Iw = lim_{×p} T^{G} = 0` | holds | none |
| §3.23 (c), Check 2 | `A` after inverting `p`; `κ = 1`, `T = O` | `O[Δ]⟦X⟧[1/p] = ∏ O′⟦X⟧[1/p]` (index a power of `p`), principal ideal domains; `r = 0`: `0 → 0 → E → Tor₁ → 0` | holds | none |
| §4.31 (i), Checks 1–2 | `ℤ_p ⊕ ℤ/p²`, `x = (0, t)`; `ℤ_p ⊕ ℤ/p`, `x = (p, 0)` | `p^k x̃ = p^{k+1}y` ⇒ `t = x̃ − py ∈ E(F_v)[p^k]`, `x_1 = [t]`; `(0, t mod p) ≠ 0`, image of `⟨pt⟩` is 0; `x_1 = 0` | holds | none |
| §4.31 (ii), Check 3 | `Sel_{p^∞} ≅ ℚ_p/ℤ_p`; `(ℚ_p/ℤ_p)²` | `lim Sel_{p^m} = ℤ_p`, a line, nonzero map injective; a plane needs more | holds | none |
| §4.32 (i)–(ii), Check 2 | `x = (γ−1)y ∈ S_Λ`; `F_v^+T = T`; change `x` by `(γ−1)z` | `(γ−1)b = 0 ⇒ b = 0` (`H⁰(F_v^-T) = 0`); `Q = 0`: `0 → H¹(𝐓)/(γ−1) → H¹(T) → H²(𝐓)[γ−1] → 0`; `b` changes by `loc(z)` | exact | none |
| §4.32 (iv), Check 1 | `q_v = 5`, `a_v = 2`; `u = 1` | `X² − 2X + 5 ≡ X(X − 2) mod 5`, unit root `≡ 2`; `u = 1` ⇒ `#Ẽ(k_v) = 1 − a_v + q_v = 0`, impossible; `6 > 2√5` | `H⁰(K_v, F^-T) = 0` | none |
| §4.32 (iv), `H¹_ord = H¹_f` | `v | p`; `w ∤ p` | unramified part of `H¹(K_v, F^-V)` is `F^-V/(u − 1) = 0`; `h⁰ = h² = 0` ⇒ `H¹(K_w, V) = 0` | holds | none |
| §3.15, last `j_*` remark (affected) | §3.23 | §3.15 says no all-degree identification is asserted; §3.23 asserts it | out of date | C02 |
| §§2.27–2.28, §3.23 against #3403 | quadratic `K/F`; `S′ = {v | p∞}` | §2.12b: `Sel_n`, `Ш`, `A × A^χ`; §3.15a: `R¹j_*` triangle, the cone of `infl_v` by Hochschild–Serre | same objects | C01 |
| §3.22 Check 3 (untouched) | `ℤ_p⟦T⟧ → ℤ_p` | `ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧`: finite, not free, comparison holds | wording | C04 |
| §4.30 route (untouched) | `F = ℚ_p` | `H²(ℚ_p, ℤ_p(1)) = lim Br[p^m] = ℤ_p` needs §0.10 | citation | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.26 | TauCetiRoadmap.EllipticCurves Layer 7 | yes, `main` | yes: `Sel_m`, Kummer sequence, local Kummer maps | — |
| §2.26 | ArithmeticGaloisDuality §R02.1.2 (*Long exact sequences for continuous cohomology*) | yes, `main` | yes | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.30 | yes, `main` | yes: the functor of points and representability | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.31 | yes, `main` | yes: geometric splitting, Galois permuting factors | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.32 | yes, `main` | yes: abelian variety of dimension `[L:K] dim A` | — |
| §2.27 | AbelianSchemesAndArithmeticModuli §A6.33 | yes, `main` | yes for Tate modules; finite level is the route's own step | — |
| §2.28 | AbelianSchemesAndArithmeticModuli §§A6.31, A6.34 | yes, `main` | yes: matrix `[[1, 1], [1, −1]]`, degree `2^{2g}`, composite `[2]`, `±` split | — |
| §3.23 | ArithmeticGaloisDuality §R02.4.3 (*Poitou–Tate duality and the nine-term exact sequence*) | yes, `main` | yes | — |
| §3.23 | ArithmeticGaloisDuality §R02.4.4 (*Cohomological dimension of `G_{K,S}`*) | yes, `main` | yes | — |
| §3.23 | ArithmeticGaloisDuality §D7.3 (*Cochain tensor comparison for profinite groups*) | yes, `main` | yes | over a complete local ring; applied on each local factor of `Λ` |
| §3.23 | ArithmeticGaloisDuality §D7.3 (*Cohomological finiteness and perfect amplitude*) | yes, `main` | yes | — |
| §3.23 | SchemeAndStackFoundations §2.15 | yes, `main` (revised since the merge base; section kept) | yes: `gabber_affine_proper_base_change`, field comparison | — |
| §3.23 | SchemeAndStackFoundations §2.2 | yes, `main` | yes: Leray | — |
| §3.23 | DerivedModuleAlgebra §1.1 (Derived limits of towers) | yes, `main` | yes: *Exactness of the derived limit* | — |
| §3.23 | DerivedModuleAlgebra §1.T.1 | yes, `main` | yes: Mittag-Leffler, Milnor sequence | — |
| §3.23 | TauCetiRoadmap.ProfiniteCohomology Layer 11 | yes, `main` | yes: cohomological dimension | — |
| §4.31 | TauCetiRoadmap.EllipticCurves Layer 7 | yes, `main` | yes | — |
| §4.32 | ArithmeticGaloisDuality §R02.1.2 (long exact sequences; continuous sections) | yes, `main` | yes | — |
| §4.32 | ArithmeticGaloisDuality §R02.1.3 (*Rationalisation of lattice cohomology*) | yes, `main` | yes | — |
| §4.32 | ArithmeticGaloisDuality Layer R02.4 | yes, `main` | yes: local duality at `w ∤ p` | — |
| §4.32 | TauCetiRoadmap.EllipticCurves Layers 1–4 | yes, `main` | yes: formal groups (1), Weil pairing (2), finite fields (3), reduction (4) | — |

- Previous review (this pull request at `329dc8e`): no findings. Its five small corrections and its format note are not repaired, the folder being unchanged since; they are C01–C05 and N01 here, C01 reworded for the description as it now is.
- Source locators: the change adds none. No target of the seeded sample lies in a changed or affected passage; §4.26, which §§4.31–4.32 use, was read for the two Kummer identifications they take from it, and it states both.
- Library declarations opened at the pins, nine: Mathlib `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`), `PowerSeries.exists_isWeierstrassFactorization` (`PowerSeries/WeierstrassPreparation.lean`); Tau Ceti `shapiroIso` and `res_comp_shapiroIso_inv` (`Shapiro/AllDegrees.lean`), `delta_shapiroMap` (`Shapiro/Canonical.lean`), `shapiroMap_comp_corestriction` (`Corestriction/AllDegrees.lean`), `weilRestriction_obj` and `weilRestrictionBasePointsEquiv` (`WeilRestriction/Basic.lean`), `WeierstrassCurve.hasse_bound` (`EllipticCurve/HasseBound.lean`).
- Cross-roadmap citations resolved: 21 (table above), on `main` as it is now.
- Added list lines, ten (three Dependencies, the consumer paragraph, six supplier contracts): each true, none carrying a statement; the four consumer contracts named (CMRankZeroConverse, RankOneConverse twice, RankZeroOneBSDPartII) are on `main`.
- Record: no layer or item of the README at `9c39f15` is removed, retitled or renumbered; six headings are added, and old lines change only by sentences at their end. No file outside the pull request's own folders changes.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`. Automatic checks: all passed. `Suggested.lean` is unchanged; elaborated with `lake env lean`, six `declaration uses sorry` warnings and nothing else.
- Downstream use: not applicable to a review of the change; no headline theorem is added or changed.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjecturesPartII; ArithmeticGaloisDuality supplies the cochains and duality the new sections cite, EulerSystemsAndKolyvaginSystems §8.31 is discrete augmentation control and not §4.32's compact specialization, and the Kato `j_*` complex is consumed, not owned, by the main-conjecture roadmaps; the only shared objects are those of open pull request #3403 in this same roadmap (C01).

Source independence: changed passages only; five passages (§3.23 (a), (c) and the vanishing above degree two; §4.32 (ii); §2.27's Mackey step) set beside Kato 2004 §§8.2, 12.1–12.2 and Nekovář 2006 8.10 as the previous round read them, none shared beyond what the mathematics forces; the change adds no source locator and adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the Selmer complexes and Iwasawa cohomology are those of Nekovář (2006) and Mazur–Rubin (2013); §3.23 is Kato's (2004) `j_*` Iwasawa cohomology with its specialization; §§2.26–2.28 and 4.31–4.32 serve the p-converse theorems of Skinner (2020) and Castella–Grossi–Lee–Skinner through RankOneConverse and RankZeroOneBSDPartII. Rests on the README's references and those consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
