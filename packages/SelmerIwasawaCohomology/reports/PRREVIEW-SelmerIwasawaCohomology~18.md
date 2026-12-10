# Review of SelmerIwasawaCohomology (pull request #5059 at 6e2ba98)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `b1afaa5`. The two added sections were recomputed clause by clause, with every Check. §3.22 covers coefficient change, change of basis and specialization of the multivariable Iwasawa coordinates. §4.30 is Wintenberger's norm control for local units in abelian `ℤ_p^r`-towers; it was rederived from the Iwasawa-cohomology descent of §§0.8, 3.1 and 3.3 and checked against Wintenberger's Lemma 5.2 and the Proposition of §4. The six added list lines were also checked against their suppliers and their consumer. No statement was found false or unsupported, and nothing on `main` is removed or renumbered. Accepted, with three small corrections and no format notes, none blocking; nothing is left for a human to decide.

## C01 — The tensor comparison of §3.22 (i) re-proves an isomorphism the pinned Tau Ceti already has, and the topology it adds is PadicMeasuresIwasawaAlgebras §5.3

An implementer following §3.22 (i) would build the coefficient-change map and the inverse of `R′ ⊗_R R⟦Γ⟧ → R′⟦Γ⟧` from scratch. The pin already has both, for any commutative rings and any `Γ`:

- `TauCeti.completedGroupAlgebra.mapRingHom` is the levelwise coefficient map, and `continuous_mapRingHom` gives its continuity.
- `TauCeti.completedGroupAlgebra.baseChangeEquiv` is the `S`-algebra isomorphism `S ⊗[R] R[[Γ]] ≃ S[[Γ]]` for `S` finite and free over `R`.

Both are in `TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/BaseChange.lean`. What the library lacks is the topology. That is exactly PadicMeasuresIwasawaAlgebras §5.3 (added in this pull request) applied to the system `R[Γ/U]`, together with the agreement of the `𝔪_R`- and `𝔪_{R′}`-adic topologies on `R′` that the route of §3.22 already gives. The route (line 2259, "an `R`-basis of `R′` identifies both sides…") is §5.3's own proof route.

Would the author cite `mapRingHom` and `baseChangeEquiv` in (i) and its route, and add Tau Ceti `TauCeti.completedGroupAlgebra` (`mapRingHom`, `baseChangeEquiv`) and PadicMeasuresIwasawaAlgebras §5.3 to the *Needs* line (line 2267)? The target would then be the coordinate description, the compatibility with `ι` and `Tw_κ`, and the homeomorphism. No statement changes.

## C02 — The third Check of §3.22 shows that finiteness is needed, not freeness

The Check (line 2265) opens "Finite freeness is needed for the tensor comparison". Its example `R′ = ℤ_p⟦Y⟧` is not finite over `ℤ_p`, so it shows that some finiteness is needed, and nothing about freeness. Freeness is in fact not needed. `R⟦X₁,…,X_d⟧` is flat over the Noetherian ring `R`, and `M ⊗_R R⟦X⟧ ≅ M⟦X⟧` for every finitely generated `M`. So the comparison holds for every finite `R′`. For example, `R = ℤ_p⟦T⟧ → R′ = R/(T) = ℤ_p` gives `R′ ⊗_R R⟦X⟧ = ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧ = R′⟦X⟧`, and this `R′` is finite but not free. Writing "Finiteness is needed" makes the Check say what it shows. The statement may keep "finite free", which is what AnticyclotomicLocalUnits §0.5 uses.

## C03 — §4.30 passes `H²(F, ℤ_p(1))` to an inverse limit without citing §0.10, and the new ClassFieldTheory sentence credits Layer 5 with an invariant it states only at finite level

The route of §4.30 (line 3013) uses `lim_cor H²(F_m, ℤ_p(1)) ≅ ℤ_p` "through the local invariant". That needs `H²(F, ℤ_p(1)) = lim_m H²(F, μ_{p^m})`, which is §0.10. §0.10 itself asks that "every interchange of `H²` with an inverse limit" cite it (line 154), but §4.30's *Needs* line (line 3023) does not list it.

The sentence appended to the ClassFieldTheory contract (line 3092) speaks of "Layer 5's local invariant on `H²(F,ℤ_p(1))`". ClassFieldTheory Layer 5 states:

- `invMap` on `Br F`, with `invMap_brCor` for corestriction;
- `H²(F, μ_n) ≅ ℤ/n` (`h2MuEquivZMod`, normalized by `invMap`; `h2MuEquivZMod_mixed` in characteristic zero).

It states no invariant on `ℤ_p(1)`-coefficients. The mathematics is right, and the gap is one citation. Add §0.10 (Which inverse-limit hypotheses hold) to §4.30's *Needs*. In the appended contract sentence, "Layer 5's local invariant on `Br F` and on `H²(F, μ_{p^m})`, which corestriction preserves" would be accurate, the limit to `ℤ_p(1)` being §0.10's.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.22 (i), coefficientwise map in coordinates | `ℤ_p → O` unramified quadratic, `d = 1` | `γ − 1 ↦ γ − 1`, so `Σ a_k X^k ↦ Σ a_k X^k`; `ι(X) = −X + X² − ⋯` and `Tw_κ(X) = u(1+X) − 1` have coefficients in `R`, preserved | holds | none |
| §3.22 (i), tensor comparison | `ℤ_p → O` (`e = 2`); `ℤ_p⟦T⟧ → ℤ_p` (finite, not free) | `O ⊗ ℤ_p⟦X⟧ = ℤ_p⟦X⟧² = O⟦X⟧`; `ℤ_p⟦T,X⟧/(T) = ℤ_p⟦X⟧`, iso without freeness | holds as stated | C01 (library has it), C02 |
| §3.22 (ii), basis change | `A` with `γ′₁ = γ₁γ₂`, `γ′₂ = γ₂`; `d = 1`, `a = −1` | `X′₁ = X₁ + X₂ + X₁X₂`, linear part columns `(1,1)`, `(0,1)` = `A`; `(1+X)^{−1} − 1 = −X + X² − ⋯` | holds | none |
| §3.22 (iii), specialization | `d = 2, k = 1`; `k = d`; basis `γ′` above | `R⟦X₁,X₂⟧/(X₁) = R⟦X₂⟧`; `R⟦Γ₀/Γ₀⟧ = R`; `γ₁γ₂ = 1` gives `X₁ = (1+X₂)^{−1} − 1` | holds | none |
| §3.22 Check 1 | `p = 5, u = 6`; `u = 2` | binomials `6, 15, 20, 15, 6, 1`, `6 ∈ ℤ₅^×`; `(1+X)² − 1 = 2X + X² ≠ 2X` | true | none |
| §3.22 Check 2 | as in (ii) | `X′₁ = X₁ + X₂ + X₁X₂`; quotient `X₁ = −X₂ + X₂² − ⋯` | true | none |
| §3.22 Check 3 | `ℤ_p → ℤ_p⟦Y⟧` | coefficient matrix of `Σ XⁿYⁿ` is the identity, rank `∞`; finite sums `Σ f_k(Y)g_k(X)` have rank ≤ number of terms | computation true | C02 (wording) |
| §4.30 (i), `F` finite | `F = ℚ_5`, cyclotomic and unramified `ℤ_5`-extensions | §3.3 (ii): `H⁰(ℚ₅, ℤ₅(1)) = 0` ⇒ `σ − 1` injective; `H²_Iw = lim_cor ℤ₅ = ℤ₅` (cor preserves inv) ⇒ coker `ℤ₅` | holds | none |
| §4.30 (i), `F` infinite | via §3.3 (iii), `Γ′ = Gal(F′/F)` | `H⁰_Iw(F) = 0`, `H²_Iw(F′) = ℤ_p` trivial ⇒ kernel `(σ−1)Z(F′)`, coker `ℤ_p`; Wintenberger Lemma 5.2 has general `F` | holds | none |
| §4.30 (ii) | `ψ ≠ 1`; `ψ = 1`, `r = 1, 2` | `e_ψH²_Iw = e_ψℤ_p = 0`, `H^{≥3}_Iw = 0` ⇒ `E_{0,−1}` only; `ψ = 1, r = 2`: `E_{2,−2} = ∧²ℤ_p² = ℤ_p` killed (abuts to `H⁰ = 0`) ⇒ kernel `ℤ_p` | holds; trivial-character exclusion needed | C03 (citation) |
| §4.30 Check 1 | `p = 5`, layers of degree `5ⁿ` | cyclotomic norm group `⟨5⟩ × μ₄ × (1+5^{n+1}ℤ₅)`, index `5ⁿ`; image `5^{ℤ₅}`, coker `1+5ℤ₅`; unramified: image `1+5ℤ₅`, coker `5^{ℤ₅}` | true | none |
| §4.30 Check 2 | odd `p`, `ℚ_p(μ_{p^∞})/ℚ_p(μ_p)` | `N(ζ_{p^{n+1}}) = ζ_{p^{n+1}}^p ζ_p^{p(p−1)/2} = ζ_{pⁿ}`; `σ − 1 = p` on `ℤ_p(1)`: injective, image `pℤ_p(1)` | true | none |
| §4.30 Check 3 | `ℚ_p(μ_{p^∞})/ℚ_p`, `r = 1`; general `r = 2` | Lemma 5.2 (ii) coker `ℤ_p` in trivial component; spectral-sequence kernel `ℤ_p` = Wintenberger Prop. §4 (ii) | true | none |
| §0.10 (seeded; used by §4.30) | `K = ℚ_p` | `H¹(K, μ_{pᵐ}) = K^×/p^m` finite ⇒ ML; `H² = lim Br[pᵐ] = lim (p^{−m}ℤ/ℤ, ×p) = ℤ_p` | true | C03 (cite it) |
| §0.8 headline `nonempty_padicKummer_equiv` (used by §4.30) | `K = ℚ₅` | `(ℚ₅^×)^ = 5^{ℤ₅} × (1+5ℤ₅)`, rank 2; Euler char rank `H¹ = 1 + 0 + 1 = 2` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.22 | PadicMeasuresIwasawaAlgebras §4.4 | yes, on `main` | yes: `σ_u(T) = (1+T)^u − 1`, inverse `σ_{u⁻¹}` | the Check 1 attribution is right |
| §3.22 | PadicMeasuresIwasawaAlgebras §4.5 | yes, on `main` | yes: `completedCoordinate`, `O⟦T⟧ ≅ O⟦ℤ_p⟧`, `T ↦ [1] − 1`, for complete local Noetherian `O` of residue characteristic `p` | covers `R = O` in (iii) |
| §3.22 | §3.0 (this roadmap) | yes | yes: coordinates, regular sequence, `ι`, `Tw_κ` | — |
| §4.30 | §0.8, §3.1, §3.3 (this roadmap) | yes | yes: Kummer identification with cor/norm; `lim_cor` description under `(F)`; degenerate `ℤ_p` sequences and descent | §3.3 (iii) also covers infinite `F` |
| §4.30 | ClassFieldTheory Layer 5 | yes, on `main` | at finite level: `invMap`, `invMap_brCor`, `h2MuEquivZMod` | limit to `ℤ_p(1)` is §0.10 (C03) |
| §4.30 | ClassFieldTheory Layer 6 | yes, on `main` | yes: `cohomologicalDimensionAt_absoluteGaloisGroup_eq_two`, characteristic zero | — |

- Previous review: it read another pull request's head (the one adding §§2.12b, 3.15a–3.15b). Its four remarks concern those sections and that pull request's description, none of which is in this head, so none applies here.
- Source locators checked against the text: 3, all in Wintenberger (1980). Lemma 5.2 is on printed pp. 93–94 (`Win80` lines 192–229), the Proposition of §4 (i) and (ii) on printed p. 92 (lines 141–145), and Z(F) is defined in §5.1 (lines 167–177). All lie within the `§4, pp. 91–92; §§5.2–5.5.3, pp. 93–98` ranges that AnticyclotomicLocalUnits gives on `main`, and the bibliographic entry matches the Numdam header.
- Library declarations opened at the Tau Ceti pin: `completedGroupAlgebra.mapRingHom` (BaseChange.lean:195), `continuous_mapRingHom` (:261), `baseChange_bijective` (:362), `baseChangeEquiv` (:369), `charTwist` and `involution` (Twist.lean:130, :180), `invMap_brCor` (Brauer/Invariant.lean:341), `h2MuEquivZMod_mixed` (Brauer/RootsOfUnity.lean:149), `cohomologicalDimensionAt_absoluteGaloisGroup_eq_two` (Local/CohomologicalDimension/AbsoluteGaloisGroup.lean:104).
- Cross-roadmap citations resolved: 4 on `main` (PadicMeasuresIwasawaAlgebras §§4.4, 4.5; ClassFieldTheory Layers 5, 6) and 3 at this head (PadicMeasuresIwasawaAlgebras §5.3; AnticyclotomicLocalUnits §§0.3, 0.5, whose *Needs* lines cite §4.30 and §§3.0, 3.22 as the new consumer paragraph says, with `K = Φ`, `Δ = (O/p)^×` of order `p² − 1`, `Γ ≅ ℤ_p²`, inside §4.30's hypotheses).
- Added list lines: line 2277 (PadicMeasuresIwasawaAlgebras §4.5), line 3035 (ClassFieldTheory Layer 6), line 3045 (consumer), line 3092 (C03), line 3136 (§4.5) and line 3200 (reference). All are true and carry no statement or instruction, line 3092's attribution aside. Record: no layer or item of the README at `b1afaa5` is removed, retitled or renumbered; 2 headings added, 3 old lines grown at their end.
- Dependency check: `depcheck: 34 roadmaps, 164 edges, 0 problem(s)`. AnticyclotomicLocalUnits (merge order 382) is a consumer after this roadmap (93); ClassFieldTheory and PadicMeasuresIwasawaAlgebras are on `main`. No file outside the pull request's folders changes.
- Automatic checks: all passed at this head, including the targeted build. `Suggested.lean` is unchanged; elaborated with `lake env lean`: six `declaration uses sorry` warnings, nothing else.
- Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjectures; nothing shared with §§3.22 or 4.30. No roadmap on `main` or at an open head states Wintenberger's norm control. On `main` the request was addressed to IntegralIwasawaTheory, whose §7 (Coleman maps) does not state it. Multivariable coordinate changes are stated nowhere else. The open revision of EulerSystemsAndKolyvaginSystems was not among the available heads, so ownership against it was checked on `main`'s text only.
- Downstream use: not applicable to a review of the change; no headline theorem is added or changed.

Source independence: changed passages only; 5 passages compared with 1 source (Wintenberger 1980): the statement of §4.30 (i), the definition of `Z(F)`, §4.30 (ii), its proof route and its third Check. None is shared beyond what the mathematics forces. The route argues by Iwasawa-cohomology descent where the source argues by local class field theory. §3.22 cites no source. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the roadmap's Selmer complexes and Iwasawa cohomology are those of Nekovář (2006) and Mazur–Rubin (2013) (README references). §4.30 is Wintenberger's (1980) norm control for local units in `ℤ_p^r`-towers, and §3.22 gives the two-variable coordinates. AnticyclotomicLocalUnits uses both for the signed local units of Burungale–Kobayashi–Ota's work on Rubin's conjecture (its README summary).

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
