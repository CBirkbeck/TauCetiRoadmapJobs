# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 00c9248)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the proof of Lemma 4.5 in §9.5 bounds one piece of the prime sum by a quantity that is not a bound for it (an instance over `ℚ(i)` gives `1/2` against the stated `0`), although the lemma itself is true and the repair is two sentences. All six findings of the previous review are repaired, and Theorem A, Theorem B and their proofs otherwise check against the sources and the suppliers. There are four small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — In the proof of Lemma 4.5 (§9.5), the primes above `C ∖ P_{S^s}` are not bounded by `(n − 1)(1/[K̃ : ℚ] − δ_sup(P_{S^s}))`

An implementer who follows the proof termwise is asked to prove a false bound, and Thm. 5.8 rests on this lemma. The proof (lines 1342–1345) says of the primes of `S` above `C ∖ P_{S^s}`: "These contribute at most `(n − 1)(1/[K̃ : ℚ] − δ_sup(P_{S^s}))`", and then adds this to the upper density `n δ_sup(P_{S^s})` of `S^{s,ff}`.

Take `K = ℚ(i)`, so `n = 2` and `C` is the set of primes `≡ 1 mod 4`, of density `1/2`. Choose `A ⊆ C` with `δ_inf(A) = 0` and `δ_sup(A) = 1/2`, and let `S` consist of both primes above each `ℓ ∈ A` and one prime above each `ℓ ∈ C ∖ A`. Then `P_{S^s} = A`, and the primes of `S` above `C ∖ P_{S^s}` have the prime sums of `C ∖ A`, of upper density `1/2 − δ_inf(A) = 1/2`. The stated bound is `1 · (1/2 − 1/2) = 0`. (The lemma holds here: both sides are `1`.) Upper densities of the two pieces cannot be added with `δ_sup(P_{S^s})` in both, because the piece above `C ∖ P_{S^s}` is large exactly where `P_{S^s}` is small.

The bound is true pointwise in `s`, and that is all the lemma needs. With `f(s)` and `g(s)` the normalized sums over `P_{S^s}` and over `C ∖ P_{S^s}`, the primes of `S` inside `C(K)` contribute at most `n f(s) + (n − 1) g(s) = f(s) + (n − 1)(f(s) + g(s))`, and `f(s) + g(s) → 1/[K̃ : ℚ]`. Taking `lim sup` (resp. `lim inf`) gives `δ_sup(P_{S^s}) + (n − 1)/[K̃ : ℚ]`, which with the first term `1 − n/[K̃ : ℚ]` is the lemma. Replace the two sentences by this.

## C01 — In §9.6, "The conditions on complex places and on Galois closures are not used" is unclear, and the proof does use that `K_i/ℚ` is Galois

The proof two lines above takes `N = K_i` in the cases of Cor. 5.6 and Thm. 5.7 and says "it is Galois over `ℚ`" (line 1382). That is needed: for a non-Galois cubic `K_i` and `T₀` the rational primes with one prime of degree one and one of degree two above them, `δ(T₀(K_i)) = 1/2` while `T₀ ∩ cs(K_i/ℚ) = ∅`. What the reduction does not use is the complex-place and totally-imaginary conditions, and that `K_{3−i}/ℚ` is Galois. Say that.

## C02 — The module docstring of `Suggested.lean` does not name §9.6, and gives a reason for `(⋆_l)` that is not the one that applies

The Summary lists the theorems of §9.6 under Theorem B; the "Not stated here" paragraph (lines 37–43) names the forms of §9.3 and §9.5 only. §9.6 is not statable for the same reason as §9.3 (its hypothesis (c) is `(⋆_l)`); add it. The paragraph says `(⋆_l)` "needs the modules of IntegralIwasawaTheory §2.3", but `(⋆_l)` is condition (F) for every `ℤ_l`-extension, which speaks of Frobenius elements in `Gal(K_∞K_{∞,0}/K)` and of no Iwasawa module. What the pin lacks is the cyclotomic `ℤ_l`-extension of a number field and Frobenius elements in an infinite abelian extension (Tau Ceti has `ZpExtension` in `TauCeti/FieldTheory/Galois/ZpExtension.lean`, and nothing more).

## C03 — Riemann's existence theorem for `S ⊇ S_l` is a target without an id, and the text does not say where it belongs

§7.1 now states it with its hypotheses and with `⊕'` defined (lines 795–805), and says "No roadmap states it, so it is a target here"; I found it in no roadmap on main and in no open one. It is a general theorem of [NSW, §10.5], not special to this roadmap, and as a bold paragraph inside §7.1 it cannot be cited by a section number, nor scheduled apart from the inertia modules. It would help to give it a number of its own at the end of Layer 7 (§7.1 then needs that section, which creates no cycle) and one sentence saying that by subject it belongs with ArithmeticGaloisDuality Layer R02.7, beside Neumann's theorem.

## C04 — The `*Needs:*` lines of §§8.1 and 8.2 omit sections their text uses

§8.1 now extends §0.4 to `p = 2` and cites DecompositionGroupsOfNumberFields §2.2 for `dim H¹(G_F, 𝔽_2) = 2 + [F : ℚ_2]` (lines 1056–1058); its `*Needs:*` line (line 1083) lists §§0.1–0.3 and neither §0.4 nor that section. The last step of §8.2(ii) cites §0.3 (line 1108), which its `*Needs:*` line (line 1111) omits. Add them.

## N01 — LocalFieldsRamification is cited without a layer

In the `*Needs:*` lines of §§0.3, 0.5 and 9.2, "LocalFieldsRamification (the tame frame)" names a whole roadmap; its Layers 0–2 are about ramification breaks, and the tame quotient is in the library catalogue it describes. The Tau Ceti names already on those lines (`TauCeti.tameQuotientEquiv`, `TauCeti.isProP_wildInertiaSubgroup`) say what is used; the roadmap citation could go, or name the place.

## Previous findings

- R01 (step 6 of §7.5, infinite classes in `I''`) — repaired. Steps 3–5 now read "Let `I'` be those with also `T_i` finite", "Let `I''` be those with also `T_i` finite", and step 5 treats an infinite `T_i` by "`J'_{T_i} ∩ M_J` is not finitely generated, hence not contained in the finitely generated `J⁰`". Step 3 says the `a_i` need not be prime for `l = 2`.
- R02 (`l = 2` in §8.3) — repaired. §8.1: "§0.2(iv) holds for every Demushkin group … §0.4 holds for `p = 2` with the same proof"; §8.2(i): "Let `p ∈ P_S` be odd, or `p = 2` with `μ_4 ⊆ K`"; §8.3 cites "§0.4 (for `l = 2`, as extended in §8.1)". The `*Needs:*` line did not follow (C04).
- R03 (false Check of §8.1) — repaired. The Check now says the group with `u = ℓ`, `ℓ ≡ 3 mod 4`, "is a faithful semidirect product … and is excluded only because §8.1 uses the classification for `q ≠ 2`"; `q = 2` is computed from `ℤ_2/(ℓ − 1) × ℤ_2`.
- R04 (`J[l^∞] = J^{cd}`) — repaired: "`J[l^∞] = (J^{cd})[l^∞]` … It need not be all of `J^{cd}`, since the `t_𝔭` may be unbounded".
- R05 (`(⋆_l)` passing to `L_i`) — repaired: the clause is gone, and the proof of §9.1 uses `P_{S_i(L_i)} = P_{S_i}` with §8.2(ii) and §2.1.
- R06 (Theorem B absent from `Suggested.lean`) — repaired: `ratPrimesBelow`, `splitRatPrimes` and `nonempty_ringEquiv_of_continuousMulEquiv_of_ratPrimesBelow` state §9.4, with `*Lean:*` in §9.4; the docstring names §9.3 and §9.5 (and not §9.6: C02).
- C01–C05, N01, N02 of the previous review — all taken up: §4.1 says its hypothesis is stronger than Shimizu's; §9.6 writes `δ_sup(·) > 0`; the fields of step 2 of §5.1 are `E₁, E₂`; the Check of §8.2 is corrected; Riemann's existence theorem has its statement in §7.1 (see C03); the symbols `(†)`, `(†′)`, `(∗)` are named; the layer titles carry no locators.

## The pull request's text

Read against the head: the title, both theorem statements, the ten layer bullets, the list of eleven declarations of `Suggested.lean`, the supplier list, the exclusions, the five deviations and the source lists agree with the files. The description says the pull request is stacked on the one that adds SelfDualAutomorphicRepresentationsWithPrescribedRamification, which is so. No remark.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| 0.1 primes of `K_S` | `ℚ`, `S = cs(ℚ(i)/ℚ)`; primes `5`, `3` | `5 ∈ S`: supplier §3.8 gives `⊥`, `D ≅ G_{ℚ_5}`; `3 ∉ S`: completion `ℚ_3^{nr}`, `D ≅ Ẑ` | true | none |
| 0.2 (iii), (v) | `x^a y^b`, `b ≠ 0`; `u = 4`, `p = 3`; `p = 2`, `u = −1` | `[x, x^a y^b] = x^{1−u^b} ≠ 1`; `v_3(63) = 2`, `q = 9`; `b²` central, `⟨a, b²⟩ ≅ ℤ_2²` | true | none |
| 0.5 Lemma 2.4 | `κ' = ℚ_p^{nr}`; `μ_l ⊄ κ''` | open subgroups of `Ẑ` procyclic; `G_{κ''}(l) ≅ ℤ_l`; Frobenius of `κ(μ_l)` acts by `p^{nf}` | matches Shimizu 2022 Lemma 2.4 | none |
| 1.4 Cor. 3.6 | `S = cs(ℚ(i)/ℚ)`, `p = 3`, primes `5`, `13` | `⟨5⟩ = −5`, `v_3(−6) = 1`; `v_3(12) = 1`; (TC) index divisible by `[L^R_{V,S}(p) : L_V]` | matches Ivanov 2017 Cor. 3.6 | none |
| 2.4 primes below `S` | `ℚ`, `M = ℚ(i)`; `ℓ ∈ cs(M̃/ℚ) ∖ P_S` | degree-one prime of `cs(M/K) ∖ S` of norm `ℓ`; `δ_inf ≥ 1/[M̃ : ℚ]`; `P_S = S`, density `1/2` | true | none |
| 3.2 Leopoldt defect | `ℚ ⊂ ℚ(√2)` | kernel for `L` inside kernel for `L'`; `0 ≤ 0`, unit of infinite order in `∏ Û_w` | true; NSW not opened | none |
| 4.1 Frobenius comparison | `ℚ(i)`, `σ` conj. by `c̃`; `ker φ_τ` | `c̃` and `c̃⁻¹` agree on `Γ` (`c̃²` inner); `τ = 1` fails, `−1` on anticyclotomic line; rank `< r_l(L)`, Haar-null | true; stronger hypothesis than Prop. 3.3, said so | none |
| 4.2 Lemma 3.4, Prop. 3.5 | `ℚ`, `ℚ(√2)`, `L = ℚ(√2)` | `r_l = 1` both, equal towers, fields differ; with complex place `r_l(K₁∩K₂) = r_l(K₁)` forces equality | matches source | none |
| 5.1 Theorem A | `S = ∅`; `ℚ` vs `ℚ(i)`; step 2 | `√5 < 2.24 < (π/4)·16/√24 = 2.565`; degrees `1 ≠ 2`; `Gal(K₁L₀L₀'/K₁) = Gal(L₀) × Gal(L₀')` so `L₁∩L₁' = K₁` | proof steps 1–4 hold | none |
| 6.1 fullness | `S = {2,3}`; `p, ℓ ∈ P_S` | `Kℚ_{p,ℓ} ⊆ K_S`; `D_Q(G_K) ∩ Gal(K̄/K_S) ⊆ D_Q(G_ℚ) ∩ Gal(ℚ̄/ℚ_{p,ℓ}) = 1` | follows from supplier §7.5; Ivanov 2014 Cor. 2.6 | none |
| 7.1 inertia modules | `ℚ`, `S = {l, ℓ}`, `ℓ ≡ 1` and `≢ 1 mod l`; `F_𝔭` | `J_ℓ` free of rank `l^m`; `J_ℓ = 0`; `F_𝔭(l) = K_𝔭(l)`, so `H¹(F_𝔭) = H¹(I_𝔭(l))`; `J⁰` image of `H_2(H')` | consistent; NSW 10.5.1, 10.5.4, 11.3.5 not opened | C03 |
| 7.2 completely decomposed | `ℚ(√−3)`, `l = 3`, anticyclotomic | `t_𝔭` unbounded; `(1,1,…)` not torsion; `⊕ Λ/l^{t_𝔭}` f.g. only if finitely many | true as now written | none |
| 7.5 Prop. 1.15 | `T_i` finite, infinite; `N = J⁰ ∩ J^{fd}` | finite: `J'_{T_i}` infinite, `(J/M_J)[a_i]` finite; infinite: `J'_{T_i} ∩ M_J` not f.g.; complement finite | holds without weak Leopoldt | none |
| 7.6 transport | non-cyclotomic `K_∞`, `L' = L(μ_l̃)` | `K_∞L' ≠ K_{∞,0}L'` (rank 2); (W) from (W′) with `μ_l ⊆ L'`; (F) from Lemma 1.17; `A_M = ∅` | true | none |
| 7.7 density gives `(⋆_l)` | `T` cofinite in `S ∖ S_l`; `ℚ`, density-zero `S` | `δ_sup(T) = δ_sup(S) > 0`, `μ(C) > 0`, `C` open; `ℚ` has one `ℤ_l`-extension | matches Prop. 1.20 | none |
| 8.1 Lemma 2.3, Prop. 2.4 | `ℓ ≡ 3 mod 4`; `L(π^{1/p^n})` | `ℤ_2/(ℓ−1) = ℤ/2`, `q = 2`; `ℓ² ≡ 1 mod 8`; ramification `p^n` at `v`, none at `v'`; `I_𝔓 ∩ I_𝔔 = 1` | matches Ivanov 2014 | C04 |
| 8.2 distinct groups | `S = {2,3}`; `P_S = {p}` | `dim H¹` unbounded in open subgroups of `G_{ℚ_2}`; pro-`p` subgroups of `ℓ`-adic group 2-generated | true | C04 |
| 8.3 localization | `K` totally imaginary; `T` finite | `Cl_S/l^n` under multiplication by `l`: colimit `0`; `Br[l^n] ↪ Br` at each `v`; one `v₀ ∈ S∖T` absorbs the sum | true | none |
| 9.2 Lemma 2.3, Prop. 2.8 | `l = 2`; `Ω₁ = κ̄₁` | index-2 subgroup contains `⟨x², y²⟩`, `u² ∈ 1+8ℤ_2`; `#H¹ = p^{n(d+1)} #μ_{p^n}`; `d₂ ≤ d₁` | true | none |
| 9.3 Theorem B | `ℚ`, `cs(ℚ(i)/ℚ)` vs `ℚ(i)` | (a) infinite, (b) `1/2`, (c) `δ(S₂) = 1`; degrees `1 ≠ 2`, so not isomorphic | matches Thm. 5.1 | none |
| 9.4 symmetric form; Lean | primes `≡ 2 mod 3`; `ratPrimesBelow`, `splitRatPrimes` | density `1/2`; `cs(M(√−3)/ℚ) ∩ S₁ = ∅`; Lean: all `v | w` in `S`; norm equal and `w ⊄ v²` | README and Lean agree | none |
| 9.5 Lemma 4.5, Thm. 5.8 | `ℚ(i)`, `A ⊆ C` oscillating; `ℚ` vs `ℚ(i)` | piece above `C∖A`: `1/2`, stated bound `0`; lemma: `1 ≤ 1`; `1/2 + 1 = 3/2 = 2 − 1/2` | lemma true, proof sentence false | R01 |
| 9.6 `K_{i,0} = ℚ` | `N = K̃₁K̃₂`, `K_i`; cubic non-Galois | `δ_sup(T₀(N)) = [N:ℚ] δ_sup(T₀ ∩ cs(N/ℚ))`; cubic: `1/2` against `∅` | reduces to §9.3; needs `K_i` Galois | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DecompositionGroupsOfNumberFields §§0.3–0.4 | yes | yes | headings read |
| 0.1 | ArithmeticGaloisRepresentations §2.1 | yes | yes | *Absolute-value places* is in §2.1 |
| 0.1 | StableSetsOfPrimes §§3.1, 3.8 | yes | yes | §3.8 with `R = ∅` |
| 0.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 0.2 | ProfiniteProPGroups Layers 7 and 9 | yes | yes | `isDemushkin_marked_of_q_ne_two` at the pin |
| 0.2 | ProfiniteCohomology Layer 11 | yes | yes | cohomological dimension |
| 0.3, 0.5, 9.2 | LocalFieldsRamification | yes | yes | no layer named (N01) |
| 0.3, 1.3, 1.4 | ProfiniteProPGroups Layer 2 | yes | yes | Sylow theory |
| 0.4 | DecompositionGroupsOfNumberFields §§2.1–2.3 | yes | yes | `dim H¹ = 1 + δ + [κ : ℚ_p]` |
| 0.4 | LocalGaloisGroups Layers 1, 2 and 4 | yes | yes | headings read |
| 1.1 | StableSetsOfPrimes §§1.3–1.4, 3.1, 3.7 | yes | yes | (A) with `R` finite, `𝔭 ∉ R` |
| 1.2 | DecompositionGroupsOfNumberFields §2.1 | yes | yes | |
| 1.2 | StableSetsOfPrimes §3.7 | yes | yes | |
| 1.2, 1.4, 8.4 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | spaces of primes |
| 1.2, 3.3 | ProfiniteCohomology Layer 5 | yes | yes | heading read |
| 1.3 | StableSetsOfPrimes §4.3 | yes | yes | (ii), both stability hypotheses |
| 1.4 | StableSetsOfPrimes §§1.4, 3.6, 3.7 | yes | yes | §3.6: `S ∩ cs(K(μ_p)/K)` infinite |
| 1.5 | StableSetsOfPrimes §§1.3, 1.5 | yes | yes | §1.3(iv) with `L₀ = M ∩ N` |
| 2.2 | DecompositionGroupsOfNumberFields §4.2 | yes | yes | Frobenius lifts preserved |
| 2.2 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 2.4 | StableSetsOfPrimes §0.1 | yes | yes | |
| 2.5, 5.1, 9.3, 9.4, 9.5, 9.6 | StableSetsOfPrimes §0.3 | yes | yes | Shimizu's Lemma 4.1 |
| 3.1 | IntegralIwasawaTheory §§2.2, 2.7a | yes | yes | rank `r₂ + 1 + δ` |
| 3.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 3.2 | IntegralIwasawaTheory §2.2 | yes | yes | `leopoldtDefect` |
| 4.1, 7.7 | ArithmeticGaloisRepresentations §5.9 | yes | yes | closed `C`: upper density `≤ μ(C)` |
| 4.3 | Chebotarev Layers 2 and 10 | yes | yes | headings read |
| 6.1 | SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5 | yes, in this pull request | yes | every `S ∋ p, ℓ`, finite or not |
| 6.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 6.1 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 7.1 | ArithmeticGaloisDuality §§R02.3.1, R02.4.4, R02.7.1–R02.7.2 | yes | yes | Neumann, inflation |
| 7.1 | IntegralIwasawaTheory §§2.3, 2.4a, 2.6 | yes | yes | cyclotomic tower only, as the contract says |
| 7.1 | PadicMeasuresIwasawaAlgebras §5.2 | yes | yes | heading read |
| 7.1 | ClassFieldTheory Layers 7 and 13 | yes | yes | headings read |
| 7.2, 7.3, 7.5 | PadicMeasuresIwasawaAlgebras §§4.2–4.3 | yes | yes | headings read |
| 8.1 | ProfiniteProPGroups Layer 9 | yes | yes | |
| 8.1 | ClassFieldTheory §13.1 | yes | yes | `isPrincipal_map_hilbertClassField`, an open target there |
| 8.2 | DecompositionGroupsOfNumberFields §2.2 | yes | yes | |
| 8.3 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | possibly infinite `S` |
| 8.3 | DecompositionGroupsOfNumberFields §§2.1, 4.2 | yes | yes | |
| 9.2 | ClassFieldTheory Layer 7 | yes | yes | heading read |

- Source locators checked against the text this round: 55 (Shimizu 2022 in arXiv:2009.10431v4: Notations, Prop. 1.1, Lemmas 1.2–1.3, 1.5–1.7, Defs. 1.4, 1.9, 1.12, 1.16, Rems. 1.8, 1.13, Lemma 1.14, Prop. 1.15, Lemma 1.17, Thm. 1.18, Prop. 1.20, Props. 2.1–2.2, Lemmas 2.3–2.4, Thm. 2.6, Rem. 2.7, Prop. 2.8, Lemmas 3.1–3.2, Prop. 3.3, Lemma 3.4, Props. 3.5–3.6, Lemmas 4.1–4.2, Prop. 4.3, Def. 4.4, Lemmas 4.5–4.6, Thms. 5.1, 5.5, 5.7, 5.8, Cors. 5.2, 5.6; Ivanov 2017 in arXiv:1309.3046v1: Lemmas 3.3–3.4, Thm. 3.5, Cor. 3.6; Ivanov 2014 in arXiv:1309.2801v1: Lemma 2.2 proof, Lemma 2.3, Prop. 2.4, Thm. 2.5, Cors. 2.6–2.7; Chenevier–Clozel in arXiv:0706.3336v2: Thm. 5.1, Rem. 5.3).
- Library declarations opened at the pin: `NumberField.Set.IsUpperDirichletDensityBound` and `IsLowerDirichletDensityBound` (`TauCeti/NumberTheory/NumberField/DirichletDensityBounds.lean`; "not an upper bound `0`" is `δ_sup > 0`), `TauCeti.isDemushkin_marked_of_q_ne_two` (`TauCeti/Topology/Algebra/Group/Profinite/Demushkin/NormalForm/Marked.lean`), `ZpExtension` (`TauCeti/FieldTheory/Galois/ZpExtension.lean`).
- Cross-roadmap citations resolved: the 41 rows above, on main or in this pull request; NeukirchUchida §3.4 and DecompositionGroupsOfNumberFields §§1.2, 3.1, 4.1 (Checks only) also read.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1169 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9e733795ea9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No change outside the two roadmap folders of the pull request.
- Elaboration: `Suggested.lean` gives six `sorry` warnings and nothing else. With `first | rfl | simp_all | infer_instance | trivial` in place of each `sorry`, all six theorems fail. The eleven elaborated types were compared with §§0.2–0.4, 1.5, 5.1, 9.4 and Conventions; no binder is lost.
- Downstream use: Theorem A, 8 clauses: number fields → Mathlib; `S_i` → `HeightOneSpectrum`; `M_i/K_i` finite Galois → Mathlib; `cs` → `frobeniusPrimeSet … 1`; `⊂~` → `AlmostSubset`; `G_{K,S}` → `galoisGroupS`; `≃ₜ*` → Mathlib; conclusion → §5.1, in Lean.
- Downstream use: Theorem B (symmetric form), 7 clauses: fields, `S_i`, `G_{K,S}` as above; `P_S` → `ratPrimesBelow`; `cs(K_i/ℚ)` → `splitRatPrimes`; `δ_sup > 0` → `IsUpperDirichletDensityBound`; conclusion → §9.4, in Lean. The forms of §§9.3, 9.5, 9.6 are not statable at the pins (C02).
- Filed text: none found.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida (main) and SelfDualAutomorphicRepresentationsWithPrescribedRamification, ArithmeticGaloisDuality (open); nothing shared. StableSetsOfPrimes hands the recognition of decomposition groups in `G_{K,S}` to its anabelian consumers; fullness over `ℚ` is owned by the stacked supplier; `AlmostSubset` is restated in this roadmap's own namespace; Riemann's existence theorem for `S ⊇ S_l` has no other owner (C03).

Source independence: 12 passages compared with 4 sources (Shimizu 2022, Ivanov 2017, Ivanov 2014, Chenevier–Clozel 2009), none shared beyond formulas and standard phrases; largest share Shimizu 2022, 57 of 137 source citations; contents compared with Shimizu 2022: independent (its §1 is Layer 7, after its §3 in Layers 3–4; its §§2, 4, 5 are divided among Layers 2, 5, 8 and 9).

Research link: Theorem B is Shimizu (2022), Thm. 5.1, Cor. 5.2, Thm. 5.8; Theorem A combines Ivanov (2017), Cor. 3.6, with Ivanov's (2016) stable sets; fullness is Chenevier–Clozel (2009), Thm. 5.1. It extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022); Ivanov, Mosc. Math. J. 17 (2017) and Manuscripta Math. 144 (2014); Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009). First two verified in Crossref in an earlier round, the others from Shimizu's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- [NSW] (every cited number, among them Thm. 10.5.1, Cor. 10.5.4 and Thm. 11.3.5 for §7.1, and Prop. 10.3.20, Cors. 10.3.7 and 10.3.11 for Layer 3): the sources service returned the authors' download page and not the book, so the claim that Thm. 10.5.1 and Cor. 10.5.4 allow infinite sets was not checked against the text.
- Labute 1967, Thm. 1, Ivanov 2016 and Ivanov's 2013 thesis were not opened; [Shimizu 2023+] was fetched (arXiv:2303.02931v2) but its extraction could not be searched for Def. 2.2 and Lemma 2.3.
- Shimizu 2022 was read in arXiv:2009.10431v4, not in the published version the README names; the numbering agrees for every item cited, the printed pages were not compared.

## Source issues

- **Gap** in Ivanov 2017 at Thm. 3.5, proof, p. 6 of arXiv:1309.3046v1: the source passes to an open subgroup of `H` over a finite extension without showing that it still satisfies the technical condition; it should derive that condition or assume stability at every finite level; affects the proof.
- **Gap** in Shimizu 2022 at Lemma 1.2, p. 7 of arXiv:2009.10431v4: the source says weak Leopoldt is equivalent to vanishing of `H²(Gal(K_S/K_∞), ℚ_l/ℤ_l)` for every `S` containing the primes above `l`; it should restrict the converse to finite `S`, since for `S` all primes the group always vanishes; affects the proof.
- **Error** in Ivanov 2014 at Lemma 2.2, proof of (i), p. 5 of arXiv:1309.2801v1: the source says a homomorphism `ℤ_p → Aut(ℤ_p)` is trivial or injective for every `p`; it should exclude `p = 2`, where the image can be `{±1}`; affects a stated result.

## For the human reviewers

- none
