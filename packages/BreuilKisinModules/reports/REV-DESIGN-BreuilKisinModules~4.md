<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25376#issuecomment-7439681374 -->
Review (claude) of 7d51232

Verdict: accepted
Conditional on the announced gaps: `bk-twist-frobenius-pole`, `breuil-ast-general-K`

**Source independence:** 12 passages compared with 7 sources (the definitions of 1.1, 3.1, 4.1, 4.6, 5.1, 6.1 and 7.1, the statements of 2.2, 4.5 (b) and 6.3, the routes of 4.3 and 5.5), none shared beyond definitions and formulas that can be written one way (longest run of shared words 8, in the definition of the site in 4.6); largest share DuLiu2026, about 55 of about 165 locators in the layers; contents compared with DuLiu2026: independent (its §§2.2–2.4 ↔ 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3.1 is spread over 3.2 and 3.3, its §§3.2–3.3 over 5.1, 5.2, 5.4 and 5.5, placed after its §4.2 (4.5) and §5 (4.6, 4.7) material; Layers 1, 2, 3 and 6 rest on other sources, and the route of 5.5 is not the source's).

**Research link:** Layers 5 and 7 state the classification of semistable lattices by `(φ, Ĝ)`-modules and by log prismatic F-crystals of Liu (2010) and Du–Liu (2026, Theorems 3.3.3, 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018, §4) to semistable lattices. Rests on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted, conditional on its two declared supplier gaps (`bk-twist-frobenius-pole` and `breuil-ast-general-K`). The one finding of the third round (the false Check of 6.1 on a unit ratio of uniformisers) is repaired, and the repaired Check and its negative control were recomputed and hold; the small correction and the three format notes of that round are applied. The fifteen sampled targets were read against their sources at the locators and each supports the statement as written. There is one small correction and one format note, neither blocking.

## C01 — Du–Liu define and classify log prismatic F-crystals of height `h` only; the general definition of 7.1 is the roadmap's

In 7.1 the definition of a log prismatic F-crystal (an isomorphism `(φ*ℳ)[1/I_Δ] ≅ ℳ[1/I_Δ]`) closes with the locator "Du–Liu, Definition 5.0.17". A reader who opens that definition finds only the effective notion: a crystal with a `φ`-semilinear endomorphism whose linearisation has cokernel killed by `I_Δ^h` (`DuLiu2026` lines 1970–1976), and Theorem 5.0.18 is stated for height `h` and weights between `0` and `h` (lines 1979–1980); only the introduction's Theorem 1.1.3 drops the height (lines 176–178). The statements of 7.1–7.3 are sound as written: a crystal in the sense of 7.1 has a finite free value `𝔐` at the Breuil–Kisin log prism, some `E^b` clears the poles of `φ_𝔐`, and since that prism covers the final object (4.6 (c)) the twist by `O_Δ{−b}` is effective; the route of 7.3 does not even need this, because 5.3 treats every `(φ, Ĝ)`-module. One clause would tell the reader what is the source's and what is added, as 5.4 already does for the `(φ, Ĝ)`-modules: for instance, after the locator in 7.1, "which defines the effective crystals of height `h`; the general notion here is the form of PrismaticCohomologyPartIII §7.4, and the two agree after a twist by `O_Δ{n}`".

## N01 — `χ` is used for the cyclotomic character without being introduced

*Conventions* writes `χ_cyc` and defines `c(g)` by `log[ε(g)] = c(g)·t`; the routes of 4.3 and 4.4, the Check of 5.2 and the route of 5.3 write `χ(g)` (`g(μ) = [ε]^{χ(g)} − 1`, `g(t) = χ(g)t`). Since `c(g)` and `χ(g)` stand side by side in the route of 4.3, a line in *Conventions* saying `χ = χ_cyc` would keep the two exponents apart.

## Repairs of the third round

- **F01 (second Check of 6.1): repaired.** The Check now reads "If `π = [ν̄]π′` for the Teichmüller representative `[ν̄] ∈ W(k)` of some `ν̄ ∈ k^×`, choose `π_n = [ν̄^{1/pⁿ}]π′_n`; then `π♭ = ν̄·π′♭` and `[π♭] = [ν̄][π′♭]` … so `S_π = S_{π′}` and `𝒮_{π,π′} = S_π[1/p]` (Liu 2018, Remark 2.2.2 (1), which asserts this for every `π/π′ ∈ W(k)^×`)", followed by a new negative control: "For `K = ℚ_p`, `p` odd, `π′ = p` and `π = p(1 + p)`, no choice of roots gives `[π♭] = [ν̄][π′♭]` … Nor is `S_π = S_{π′}`". Both recomputed (table below). The plan's tests `teichmuller_ratio` and `non_teichmuller_unit` say the same. The false identity `S_{π,π′} = S_π` (a subring of `A_inf` against a subring of `A_cris`) is gone, and no other passage of the README or the plan uses a unit change of uniformiser (searched for `W(k)^×`, "Teichmüller", `S_π =`, "Remark 2.2.2").
- **C01 (Liu 2008 assumes `p > 2`): applied, and extended to the weight restriction.** The introduction of Layer 3 now says "Liu 2008 fixes `p > 2` at the outset, and Hodge–Tate weights in `[0, p − 2]` from its §2.3 on. Neither restriction is used in the proofs of the statements cited from it in this layer …". Read against the text: `p > 2` at `Liu2008` line 41; Assumption 2.3.1 at line 285; Remark 3.4.4 (2) at lines 675–676; Corollary 5.2.2 is stated with the maps of Theorem 4.3.4 (lines 1188–1191), and Liu 2018, Theorem 2.3.2 (2), states the rational form for "a prime" `p` and weights in `{0, …, r}` with no bound on `r` (`Liu2018` lines 9, 310–321).
- **N01: applied.** The *Needs* line of 1.2 and the *Dependencies* of Layer 1 carry `gap:bk-twist-frobenius-pole`.
- **N02: applied.** 4.1 defines `Fil^i B = B ∩ E^i A^{(2)}_max[1/p]` and 4.2 `Fil^i B = B ∩ E^i A^{(2)}_st,max[1/p]`, as Du–Liu do (`DuLiu2026` lines 471–473 and 786).
- **N03: applied.** CrystallineRepresentationsAndKisinModules is named only under *Downstream consumers*; the sentence added there ("`ℤ_p(1)` has the single jump `−1` there") agrees with that roadmap at its head (its *Hodge–Tate convention*: "So `ℤ_p(1)` has the single jump `−1`").

## Adversarial table

Rows for the passages the repairs changed, the sampled targets, the headline theorems and the sections the third round's table did not cover (1.3, 5.3, 6.3, 7.1, *Conventions*).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 6.1 Check, Teichmüller case (repaired) | `ν̄ = 1`; general `ν̄ ∈ k^×` | `π_n^p = [ν̄^{1/p^{n−1}}]π′_{n−1} = π_{n−1}`; `σ(f)(π′) = f([ν̄]π′) = f(π)`, so `σ(ker(u ↦ π)) = ker(u ↦ π′)` and `E_π([ν̄]u) = [ν̄]^e E_{π′}(u)`; image of `S` generated by `[ν̄][π′♭]` and `[ν̄]^{ei}E_{π′}([π′♭])^i/i!` | `S_π = S_{π′}`, true |
| 6.1 negative control (repaired) | `K = ℚ_p`, `p` odd, `π′ = p`, `π = p(1+p)`; `p = 3` | `θ`: `1 + p = [ν̄]` would be a `(p−1)`-th root of unity; `ℚ_p^×/p = ⟨p⟩ × ⟨1+p⟩`; `Δ = 𝔽_p^×` acts on `μ_p` by a faithful character, `p − 1 ≥ 2`, so `H¹(Gal(F/ℚ_p), μ_p) = 0`; `F(β) ⊆ F(p^{1/p^m})` cyclic, unique degree-`p` subfield `F(p^{1/p})`, which would give `1 + p ∈ p^j F^{×p}`; hence `π_1/π′_1 ∉ K′_∞` for every choice of roots | true for odd `p`, as stated |
| Layer 3 clause (repaired) | `g(u)` under 3.3 (a) for every `p` | `Σ_i γ_i(−ℓ)N^i(u) = Σ_i γ_i(−ℓ)(−1)^i u = exp(ℓ)u = [ε(g)]u` | consistent with `N(u) = −u`, no use of `p > 2` |
| `Fil^i` (repaired, 4.1, 4.2) | `i = 0`; `B = A^{(2)}`, `A^{(2)}_st` | `Fil⁰B = B`; `E^iA^{(2)}` (Corollary 2.2.9); `E^iA^{(2)}_st` (Proposition 2.3.1 (3), read with the misprint below) | consistent |
| *Conventions*, twist and table | `ℤ_p(±1)` | `φ(μ^{−1} ⊗ ε) = φ(μ)^{−1} ⊗ ε = ξ̃^{−1}(μ^{−1} ⊗ ε)`; `θ̃(ι₁(E)) = θ(ι₀(E)) = E(π) = 0`; `φ^{−1}` of `μ^{∓1}(A_inf ⊗ T)` is `φ^{−1}(μ)^{∓1}(A_inf ⊗ T)` | pole order 1 for `𝔖{1}`, true |
| *Conventions*, monodromy | `u ↦ [π♭](1+X)^{−1}` | `N(u) = −[π♭](1+X)^{−2}(1+X) = −u`; `N(log(1+X)) = 1`; PadicHodgeTheory §0.5 has `N(log[p♭]) = −1`, so `N_abs(log[π♭]) = −1/e` and `N = −e·N_abs = N_π` | agrees with §0.6's `N = −N_π/e` |
| 1.1 (sampled) | `ℤ_p(1)`; `u𝔖`; unramified character | `𝔐 ⊗ 𝔖{−n}` has Frobenius times `(c^{−1}E)^n`, effective for `n ≥` pole order; cokernel `u𝔖/u^p𝔖 ≅ 𝔖/u^{p−1}`, `E^m ∉ u^{p−1}𝔖` as `E(0) ≠ 0` (also `p = 2`); `φ(e) = ae`, `a ∈ W^×`, orders `0, 0` | true |
| 1.2 (headline) | weights in `[−a, b]`; `{1, −1}`; rank 0 | `T^∨(b)` has weights in `[0, a+b]`; `E^bφ(𝔐) = φ(𝔑) ⊆ 𝔑`; `E^{a+b}𝔑 ⊆ φ(𝔑)` gives `E^a𝔐 ⊆ φ(𝔐)`; `𝔖{1} ⊕ 𝔖{−1}` has orders `1, 1` | true |
| 1.3 | `ℤ_p(−1)`, `ℤ_p(1)` | `M₀ = φ^{−1}(μ)(A_inf ⊗ T)`: (c) with `h = 1` an equality on the left; `M₀(ℤ_p(1)) = φ^{−1}(μ)^{−1}(A_inf ⊗ T) ⊄ A_inf ⊗ T`; `M₁/M₀` ratio `ξ`, a non-unit | true |
| 1.4 (sampled) | `ℤ_p(1)` | Gao: `HT(χ) = −1`, covariant, non-`φ`-twisted module; module of `χ^{−1}` has height 1 (his §1.4.6); here `ℤ_p(−1) ↔ 𝔖{−1}`, effective of height 1 | dictionary true |
| 2.1 (headline, sampled) | `u^k𝔐`; `𝔐 + v𝔐`; `𝔖(1 + [π♭]^{1/p})`; `𝔖x`, `φ(x) = ax` | `E^mu^k ∉ u^{pk}𝔖`; `1, v` independent (`v` of degree `p` over `Frac 𝔖`), rank `2d`; `(1+u)/(1+u^{1/p}) ∉ Frac 𝔖`; `φ^f(x) = a^fx ≠ x` while `ι₀(𝔖) ∩ W(k̄) = W(k)` | each hypothesis needed, true |
| 2.2 (headline, sampled) | `ℤ_p(1)`: `a/μ^m`; `ℤ_p(−1)` | `φ^n(μ) = μφ(ξ)⋯φ^n(ξ)`, `θ(φ^j(ξ)) = p` for `j ≥ 1`; condition at `n`: `a ∈ φ^{−n}(ξ)^{m−1}A_inf`; the `φ^{−n}(ξ)` are pairwise non-associate primes, so `a ∈ ⋂_r (μ/φ^{−r}(μ))A_inf = μA_inf` for `m = 2`; `φ^{−1}(μ) ⊗ ε^∨ ∈ M₀ ∖ Ξ` | true; (c) starts at `n = 1` |
| 2.2 (b) | pairing | `D_dR(V) × D_dR(V^∨) → B_dR^{G_K} = K` perfect, so `Ξ^∨ = D_dR(V^∨) ⊗ B⁺_dR` and `D_dR(V^∨) = Hom_{G_K}(V, B_dR)` | true |
| 3.1 (sampled) | `S_{K₀}` with constant filtration; essential image | every axiom holds, `f_π(Fil^i) = K` for all `i`; for `𝒟` in the stated image, `Fil^iD_K := f_π(Fil^i𝒟)` is separated and the induction gives `Fil^i𝒟 = Fil^i𝒟(D)` | true; the source's "equivalence" needs the stated image |
| 3.2 (sampled) | `ℤ_p ⊕ ℤ_p(−1)`, `h = 1` | `f = Σ p^{⌊m/2⌋}γ_{p^m}(E)`, `f/E = Σ p^{⌊m/2⌋−m}γ_{p^m−1}(E)`, unbounded denominators, so `Fil¹S_{K₀} ≠ E·S_{K₀}`; coordinates `y = (x₁/E, x₂/c)` | (c) true; `α` not an `S_{K₀}`-basis |
| 4.1 (sampled) | (a)–(d) against Du–Liu | `c = c₀ + E^p/p`, `c^{−1} = c₀^{−1}Σ(−c₀^{−1}E^p/p)^i ∈ O_max`; `A^{(2)}/E ≅ D_z` `ℤ_p`-flat gives `Fil^i = E^iA^{(2)}` | true |
| 4.2 (sampled) | `φ(w)`; `z ↦ xw`; retraction | `((1+𝔶)^p − 1)/(pc) = c^{−1}Σ_{i<p}((p choose i)/p)𝔶^i + c^{−1}E^pw^p/p`; `(y − x)/E = x𝔶/E = xw`; `𝔶, w ↦ 0` respects `Ew = 𝔶` and `φ(𝔶)` | true |
| 4.3 (sampled) | (d); Check 1 | `E(u[ε]^c) = ΣE^{(i)}(u)u^i([ε]^c − 1)^i/i!`; `([ε]^c − 1)/E = w·((1+μ)^c − 1)/μ ∈ w·ℤ_p⟦μ⟧`; `D_w/p` local (the `γ_i(w)` are nilpotent modulo `p`), so a unit of `A_inf` in `A^{(2)}_st` is a unit there; `ι_A(z) = ([ε] − 1)[π♭]/ι₀(E) = ι_st(xw)` | true (the source has the opposite sign for `z`, see *Source issues*) |
| 4.5 (sampled) | `γ ∈ H_K`; direction | `ι^{(2)}_γ ∘ i₁ = ι^{(2)}_γ ∘ i₂`, base change the identity; Du–Liu's (14) sends `i₁` through `γ`, the README `i₂`, so its base change is the inverse linearisation | true |
| 5.2 route | `t/E`; terms `i ≤ h`, `i > h` | `t/E = w·Σ(−𝔶)ⁿ/(n+1)`, `𝔶ⁿ/(n+1) = (E/p)ⁿpⁿn!γ_n(w)/(n+1)`; `(t/E)^i = i!γ_i(w)·v^i → 0` with `v = Σ(−𝔶)ⁿ/(n+1)`; `γ_i(E) ∈ Fil^iS ⊆ Fil^hS` for `i > h` | converges, true |
| 5.3 | sign in (iii) | `τ = exp(−tN)` on `D̄`, `τ(log[π♭]) = log[π♭] + t`: `τ(e₁ + log[π♭]e₀) = e₁ − te₀ + (log[π♭] + t)e₀` | fixed, true |
| 5.4 (headline, sampled) | `T_π` against `ℤ_p(1) ⊕ ℤ_p`; `𝒪_{K₁}` | `χ` has infinite image on `G_∞`, both `Hom_{G_∞}` vanish; `Gal(K₁/K)` acts nontrivially on `W(k) ⊗ T`, axiom (3) fails, `T[1/p]` ramified of finite image | true |
| 5.5 (headline, sampled) | twists; `T_π(−1)` | the action of `τ` on the basis of `𝔖{−1}` is a unit of `A^{(2)}_st` lying in `A^{(2)}`, a unit of `A^{(2)}` since `A^{(2)} → A^{(2)}_st` is local; `t`-coefficient of `(τ − 1)s(y₁)` is `−s(y₀) ≠ 0` | true in every weight |
| 6.2 (headline) | `ℤ_p(1)`; roots only | both sides `μ^{−1}(A_inf ⊗ ℤ_p(1))`; `g` with `g(π♭) = ε^aπ♭` carries `𝔐_{1,π}` to `𝔐′_{1,π′}` | true |
| 6.3 | `ℤ_p`, `ℤ_p(−1)` | `𝒟/I₊𝒟 = K₀ ⊗_{φ,W} 𝔐/u𝔐`, the image of `𝔐/u𝔐` is a `W`-module because `σ` is bijective; `t ⊗ ε^∨` invariant, jump at `1` | true; agrees with Liu 2018, §4.1 |
| 7.1 (sampled) | `O_Δ{1}`; pole clearing | value `𝔖{1}`, pole order 1; `E^bφ(φ*𝔐) ⊆ 𝔐` descends along the faithfully flat cover by the Breuil–Kisin log prism | true; see C01 |
| 7.2 (sampled) | unit; diagonal | finite projective over the local ring `𝔖` is free; cocycle condition pulled back along `A^{(3)}_st → 𝔖` gives `f² = f`, `f` the identity | true |
| 7.3 (headline, sampled) | `T_π`; ramified finite character | semistable and not crystalline, so not a pullback by (c) and PrismaticCohomologyPartIII §7.22; finite image and semistable forces unramified | true |
| gap `bk-twist-frobenius-pole` | §R07.4.15 on main | still reads "`x ↦ c_E Eφ(x)`"; `A_inf{1} = μ^{−1}(A_inf ⊗ ℤ_p(1))` forces `E^{−1}` | precise, minimal, same slug in plan and README |
| gap `breuil-ast-general-K` | §0.6 on main | opens "For finite `K/ℚ_p`"; has `g`, `φ`, `N_π`, `z ↦ [π̄_l](1+X_l)^{−1}`, no filtration | precise, minimal, same slug in plan and README |

## Duplication audit

Searched by object, on main and at the heads of the open roadmap pull requests: `(φ, Ĝ)`-modules occur only in a historical remark of FiniteFlatGroupsAndIntegralPadicHodgeTheory (in its Layer R07.4); `A^{(2)}_st` nowhere; "log prismatic F-crystals" only as a reference title in PrismaticCohomologyPartIV; the dependence on the uniformiser only as the crystalline `A_inf`-statement PrismaticCohomologyPartIII §7.24 (4), which 6.2 cites and refines. PrismaticCohomologyPartIV §8.20 states the integral site, its saturated variant with the strict flat topology and "the strict variant", and records the covering property of the Breuil–Kisin log prism as a Check; 4.6 defines Du–Liu's site as that strict variant and says so, and 4.7 says why 4.7 (d) is not deduced from §8.74. Library declarations cited in the contracts, opened at the pin in the third round and unchanged since (the pins are the same): `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus`, `BDeRham`, `Polynomial.IsEisensteinAt`. No open pull request changes this roadmap, drops an id it cites, or adds a second copy; the README cites no id that only an open revision defines.

Overlap check: read CrystallineRepresentationsAndKisinModules, SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, RationalAnalyticPrismatization, SelmerBoundsForAnticyclotomicTwists, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, CohomologyComparisons; the log prismatic site and Laurent F-crystals on it are PrismaticCohomologyPartIV's (§§8.20, 8.73–8.75), used here in the strict variant; `Â_st` and `B̂⁺_st` are PadicHodgeTheory's (§0.6, with the declared gap); CrystallineRepresentationsAndKisinModules says under "Not owned here" that Breuil–Kisin modules and Kisin's functor are not its own and identifies its `N(L)` with none; SelmerLengthBoundsAndLocalLifting uses values of prismatic F-crystals on a Breuil–Kisin prism without owning them; nothing else shared.

## Supplier-order audit

    candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 238 edges, 0 problem(s)

No UPWARD and no CYCLE line. The nine suppliers are on main, and every cited section was resolved there this round by its heading: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1, R07.4.2, R07.4.5, R07.4.6, R07.4.10–R07.4.13, R07.4.15, R07.4.16, R07.4.18, R07.4.19, R07.4.21, R07.4.26, R07.4.31, R07.4.34, R07.4.35; PrismaticCohomologyPartIII §§7.1, 7.4–7.6, 7.8 (1), (5), 7.12 (3), (5), 7.13, 7.14 (2)–(3), 7.21–7.23, 7.24 (4), 7.25 (1)–(3); PrismaticCohomologyPartIV §§8.7, 8.20, 8.73–8.75; AInfCohomology §§AI.0.2, AI.2.1–AI.2.3, AI.7.1; PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartII §3.9; PadicPeriodRings §§1.5, 3, 4.1–4.3; PadicHodgeTheory §§0.5, 0.6, 3.4, 3.5; PadicLocalLanglandsForGL2Qp §0.2. Read for what the design assumes of them: §R07.4.1 (`K/K₀` finite totally ramified with `k` perfect, so every `K` of *Conventions*; `N(u) = −u`), §R07.4.13 (contravariant, `HT(χ) = +1`), §R07.4.15, §R07.4.16 (`ι₀`, `ι₁`), §7.23 (2)–(3), §7.25 (its Check "`𝔖{−1}` corresponds covariantly to `ℤ_p(−1)`" agrees with the table of *Conventions*), §8.20, §§0.5–0.6. The consumer sections named under *Downstream consumers* exist at their heads (CrystallineRepresentationsAndKisinModules §§5.6, 5.8, 5.9, 7.6; SelmerBoundsForAnticyclotomicTwists §3.3a). Both declared gaps are precise, minimal and declared under the same slug in the plan and in the contracts; the acceptance is conditional on them.

## Headline theorems and downstream use

Headlines, from the *Summary*: 1.2; 2.1 (a) with 2.2 (a); 5.4 with 5.5; 7.3 with 6.2. A design has no Lean file, so there is no padding probe to run, and this lane does not elaborate.

## Copyright, licences and scope

Source independence: 12 passages compared with 7 sources (the definitions of 1.1, 3.1, 4.1, 4.6, 5.1, 6.1 and 7.1, the statements of 2.2, 4.5 (b) and 6.3, the routes of 4.3 and 5.5), none shared beyond definitions and formulas that can be written one way (longest run of shared words 8, in the definition of the site in 4.6); largest share DuLiu2026, about 55 of about 165 locators in the layers; contents compared with DuLiu2026: independent (its §§2.2–2.4 ↔ 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3.1 is spread over 3.2 and 3.3, its §§3.2–3.3 over 5.1, 5.2, 5.4 and 5.5, placed after its §4.2 (4.5) and §5 (4.6, 4.7) material; Layers 1, 2, 3 and 6 rest on other sources, and the route of 5.5 is not the source's).

Research link: Layers 5 and 7 state the classification of semistable lattices by `(φ, Ĝ)`-modules and by log prismatic F-crystals of Liu (2010) and Du–Liu (2026, Theorems 3.3.3, 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018, §4) to semistable lattices. Rests on the sources read.

## Verified sound

- Locators read at their place this round for the fifteen sampled targets, each supporting the statement after the dualisation the README announces: 1.1 (Bhatt–Scholze, Theorem 7.2; Kisin 2006, Proposition 2.1.12; Gao 2023, Definition 1.1.15); 1.4 (Gao 2023, §1.4.6, Definition 1.1.5, Remark 1.1.6, Definition 1.1.15; Bhatt–Morrow–Scholze, Theorem 4.4); 2.1 (Kisin, Proposition 2.1.12; Bhatt–Scholze, Theorem 7.2; Bhatt–Morrow–Scholze, Theorem 4.4); 2.2 (Bhatt–Morrow–Scholze, Proposition 4.34, Remark 4.29, Lemma 3.23, Lemma 4.26; Bhatt–Scholze, Proposition 5.3); 3.1 (Liu 2008, §2.2, Theorem 2.2.1; Liu 2018, §2.3 and Remark 2.3.1); 3.2 (Liu 2008, §3.2 and Proposition 3.2.1; Liu 2018, Theorem 2.3.2 (1); Du–Liu, §3.1 (2)–(3) and the proof of Theorem 3.2.1); 4.1 (Du–Liu, Definition 2.2.1, Lemmas 2.2.2–2.2.3, Remark 2.2.4, Proposition 2.2.8, Corollary 2.2.9, Lemma 2.2.10, Proposition 2.2.13, Lemma 2.3.2); 4.2 (Du–Liu, §2.3, Proposition 2.3.1, Lemmas 2.3.2, 2.3.4); 4.3 (Du–Liu, §2.4, Definition 2.4.1, Remark 2.4.2, Proposition 2.4.3, Lemma 2.4.4, Corollary 2.4.5, Lemma 3.3.1, the proof of Theorem 3.2.1); 4.5 (Du–Liu, Definition 4.2.1, Theorem 4.2.11, diagram (14), Lemma 4.3.3); 5.4 (Du–Liu, Definition 3.3.2, Theorem 3.3.3; Liu 2010, Theorem 2.3.1, as Liu 2018, Theorem 2.1.1, summarises it; Gao 2023, Theorem 1.1.11); 5.5 (Du–Liu, Corollary 3.3.4); 7.1 (Du–Liu, Definition 5.0.17, with C01); 7.2 (Du–Liu, Proposition 5.0.16, Lemma 5.0.12, Corollary 4.1.9); 7.3 (Du–Liu, Theorems 5.0.18 and 1.1.3). Also read: Liu 2010, §4.1 and Example 4.2.1 (the choice of `τ` for `p = 2`, the Check of 5.1); Liu 2018, §§4.1–4.2 and Proposition 4.2.1 (6.3); Du–Liu, Definition 5.0.6, Propositions 5.0.8, Example 5.0.9, Lemma 5.0.10 (4.6). No locator is flagged as unverified by the author.
- 29 rows of computed instances above; the Checks of the 27 targets were read again and none is false.
- The manifest records the 17 cited works (15 certified, Liu2007 and Breuil1997 uncertified); no machine path, extraction line number, pull-request number or process word in the README, the plan or the manifest; the plan (7 layers, 27 targets, 63 tests, 2 gaps) agrees with the README on the statements of 6.1 and its tests, and its `gaps` carry the two slugs of the contracts.
- Downstream use: 2.1 (a) as CrystallineRepresentationsAndKisinModules would apply it (README, *Downstream consumers*), 7 clauses: finite `E`-height → 1.1; `ι₀` → §R07.4.16; `𝔐₀(T)`, `M₀(T)` → 1.3; `W(C♭)`, `A_inf` → Mathlib `PreTilt`, `WittVector`; `G_∞` → §R07.4.1; `φ ⊗ 1` → the Witt Frobenius; pointwise fixedness, rank and Frobenius stability → 2.1 (i)–(iii).
- Downstream use: 5.4 with 5.5 (the target's item on Liu's `(φ, Ĝ)`-modules), 9 clauses: Breuil–Kisin module → *Conventions*, PrismaticCohomologyPartIII §7.4; `A^{(2)}_st`, `A^{(2)}` → 4.2, 4.1; `ι_st`, `I₊`, stability under `G_K` → 4.3; `Ĝ`, `H_K`, `τ` → *Conventions*; `T̂` → 5.1; semistable, crystalline, weights → PadicPeriodRings §§4.2–4.3; quasi-inverse → 5.2 through 3.2 (c), 3.3 (with `Â_st` by the declared gap); semistability of the realisation → 5.3; twists → 1.1 with §R07.4.15 (by the declared gap).
- Downstream use: 7.3 (the target's item on the logarithmic prismatic description), 6 clauses: the site → 4.6 with PrismaticCohomologyPartIV §§8.7, 8.20; crystals, `O_Δ{n}` → 7.1 with PrismaticCohomologyPartIII §7.5; evaluation and descent → 7.2; self-product → 4.7; lattices → 5.4; crystalline compatibility → PrismaticCohomologyPartIII §7.22.

## Not verifiable

- Breuil 1997 (§6, Proposition 6.2.1.1) and Liu 2007 (Lemmas 7.1.2, 7.1.3, 7.3.1): uncertified, texts not available; read only as Liu 2008, 2010 and 2018 quote them.
- Whether `S_π[1/p] ∩ A_inf` is the image of `𝔖` in the Teichmüller case (the rest of Liu 2018, Remark 2.2.2 (1)): not computed; the README does not claim it.
- Elaboration: not available in this lane; the design has no Lean file.
- Ownership against open pull requests was checked by searching their heads for the objects and by reading the roadmaps named in the overlap line, not every folder.

## Source issues

- **Error** in Liu2018 at Remark 2.2.2 (1): the source says that for `π/π′` any unit of `W(k)` the roots can be arranged so that the two Teichmüller elements differ by `[ν̄]`; it should require `π/π′` to be a Teichmüller representative; affects nothing.
- **Misprint** in Liu2018 at §2.2, Remark 2.2.2 and Remark 2.3.1: the source defines `ν` by `π′ = νπ` in the first place and by `π = νπ′` in the other two; it should use one convention; affects nothing.
- **Gap** in Liu2018 at §2.3 (and Liu2008, Theorem 2.2.1): the source says positive filtered `(φ, N)`-modules and Breuil modules as defined are equivalent; it should exclude objects such as `S[1/p]` with constant filtration; affects a stated result.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1 (§3.2): the source says the vectors `(e*)B` are also a basis of `Fil^h` of the Breuil module over `S[1/p]`; it should give the coordinate criterion with coefficients in `E^{−h}Fil^hS[1/p]`; affects the proof.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3): the source says the intersection of `A^{(2)}_st` with `E^i` times the larger ring is `E·A^{(2)}_st`; it should be `E^i·A^{(2)}_st`; affects nothing.
- **Misprint** in DuLiu2026 at §2.4, before Remark 2.4.2: the source sends `z = (y − x)/E` to `(u − v)/E` with `x ↦ u`, `y ↦ v`; it should be `(v − u)/E`; affects nothing.
- **Misprint** in DuLiu2026 at the proof of Lemma 3.3.1 (1): the source writes the action of `g` on `[ε] − 1` with the Kummer exponent `a(g)`; it should be the cyclotomic character; affects nothing.
- **Misprint** in BMS2018 at Example 4.2: the source says the Frobenius of `𝔖{1}` is a unit times `E` times `φ`; it should be a unit times `E^{−1}` times `φ`, as its Example 4.24 for `A_inf{1}` gives; affects nothing.

## For the human reviewers

- **Not tested.** Breuil1997 and Liu2007 are uncertified; the recovery statement of 3.1 and the lemmas behind 4.4 (c) and 5.3 (ii) were read only as later papers quote them.
- **Scope.** The target text lists Gao's Breuil–Kisin `G_K`-modules and Gee's finite-height theorem among its items; the design leaves both out (README, *Not planned in this roadmap*), giving as reason that they need overconvergent `(φ, τ)`-modules.
- **Scope.** The gap `bk-twist-frobenius-pole` asks a roadmap on main to correct the sign of an exponent in its §R07.4.15; whether that is a supplier gap or a direct correction is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7d51232815b7457e6d3b7ac24a56979d1a3f0903", "job": "REV-DESIGN-BreuilKisinModules~4", "model": "fable", "worker": "chris-x29"} -->
