<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25376#issuecomment-7439068658 -->
Review (claude) of fd97f9c

Verdict: needs_changes

**Source independence:** 12 passages compared with 6 sources (the definitions of 3.1, 4.6, 5.1, 6.1 and 7.1, the statements of 4.2, 4.4 and 4.5 (b), the routes of 1.2, 2.2, 3.3 and 5.5), none shared beyond definitions and formulas that can be written one way; largest share DuLiu2026, about 40 of about 120 locators in the reference list; contents compared with DuLiu2026: independent (its §§2.2–2.4 ↔ 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3 is spread over 5.1, 5.2, 5.4, 5.5 and placed after its §4.2 and §5 material; Layers 1–3 and 6 rest on other sources; the route of 5.5 is not the source's).

**Research link:** Layers 5 and 7 state the classification of semistable lattices of Liu (2010) and Du–Liu (2026, Theorems 3.3.3, 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018, §4) to semistable lattices. Rests on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 6.1 is false when `π/π′` is a unit of `W(k)` that is not a Teichmüller representative

   An implementer who uses this Check as the test of 6.1 is asked to verify a statement that fails, and a reader takes from it that a change of uniformiser by any unit of `W(k)` leaves `S_π` unchanged. The Check (`design/README.md`, 6.1, *Checks*, second bullet) reads: "If `π/π′ ∈ W(k)^×` the roots can be chosen with `[π♭] = [ν̄][π′♭]`, `ν̄ ∈ k^×`, and then `S_{π,π′} = S_π = S_{π′}` (Liu 2018, Remark 2.2.2 (1))". The plan's test `unit_ratio` of 6.1 says the same.

   Take `K = ℚ_p`, `π′ = p`, `π = p(1 + p)`, so `π/π′ = 1 + p ∈ W(k)^×`. If `[π♭] = [ν̄][π′♭]` with `ν̄ ∈ k^×`, apply `θ`: `π = [ν̄]·π′` with `[ν̄] ∈ W(k)` the Teichmüller representative, so `1 + p` would be a root of unity of order prime to `p`. It is not, for any `p` (for `p = 2`, `3 ≠ 1`). So no choice of roots gives the displayed relation. The conclusion fails as well, for odd `p`: `p` and `1 + p` are independent in `ℚ_p^×/(ℚ_p^×)^p`, and `ℚ_p^×/p → ℚ_p(ζ_{p^m})^×/p` is injective (`H¹` of `Gal(ℚ_p(ζ_{p^m})/ℚ_p)` in `μ_p` vanishes, the prime-to-`p` part acting on `μ_p` by a nontrivial character), so `(1 + p)^{1/p} ∉ ℚ_p(p^{1/p^∞})`. Hence some `g ∈ G_{K′_∞}` moves `π♭`, while `G_{K′_∞}` fixes `S_{π′}` pointwise: `[π♭] ∈ S_π ∖ S_{π′}`. The source's remark has the same error (`Liu2018` lines 223–224: it arranges the roots so that `[π] = [ν̄][π′]` for every `ν ∈ W(k)^×`); it is recorded under *Source issues*. Statements 6.1 (a)–(c) and 6.2 do not use the Check and are unaffected.

   The relation holds exactly when `π/π′` is a Teichmüller representative: for `π = [ν̄]π′` put `π_n = [ν̄^{1/pⁿ}]π′_n`, a compatible system with `π_0 = π`, so `π♭ = ν̄·π′♭` and `u ↦ [ν̄]u` is a `W(k)`-linear change of variable. The smallest change: "If `π/π′` is the Teichmüller representative `[ν̄]` of some `ν̄ ∈ k^×`, the roots can be chosen with `[π♭] = [ν̄][π′♭]`, and then `S_π = S_{π′}` and `𝒮_{π,π′} = S_π[1/p]` (Liu 2018, Remark 2.2.2 (1), which states this for every unit of `W(k)`; for `π/π′ = 1 + p` no such choice exists, since `θ` would give `1 + p = [ν̄]`)." On the instance above the repaired Check asserts nothing, as it should, and the instance itself is a negative control worth keeping. The plan's test `unit_ratio` needs the same hypothesis. Two further remarks on the wording, both settled by the sentence proposed: as the README defines them, `S_π` is the image of Breuil's `S` in `A_cris` and `S_{π,π′}` lies in `A_inf`, so "`S_{π,π′} = S_π`" cannot hold even in the Teichmüller case (`E([π♭])^p/p! ∈ S_π` is not in `A_inf`); and I did not verify that `S_π[1/p] ∩ A_inf` is the image of `𝔖`, which is what the source's remark asserts there, so the proposed sentence does not claim it.

**Summary.** The two findings and the corrections of the second round are repaired, and the repaired passages were recomputed and hold. One point still needs a change: the second Check of 6.1 is false. It says that whenever `π/π′` is a unit of `W(k)` the roots can be chosen with `[π♭] = [ν̄][π′♭]` and the two images of `S` coincide; for `π/π′ = 1 + p` neither holds. The sentence comes from a remark of the source, which has the same error. There is one small correction and three format notes, none blocking.

## C01 — Liu 2008 assumes `p > 2` throughout, and Layer 3 cites it for every `p`

The Summary allows every prime, and 3.1–3.3 cite Liu 2008 (Proposition 3.2.1, Lemma 3.2.2, Corollary 3.2.3, Lemma 3.4.3, Lemma 5.1.1, Lemma 5.2.1, Corollary 5.2.2) with no restriction. That paper fixes `k` of characteristic `p > 2` in its first paragraph (`Liu2008` line 41), so a reader who opens the locators finds a hypothesis the targets drop. I read the proofs at these places: none uses `p` odd (the convergence `γ_i(log[ε(g)]) → 0` holds for `p = 2` too, where `t/2 ∈ A_cris` and `v_2(2^i/i!) → ∞`), and Liu 2010 (§3.1, §§4.2–4.3) and Liu 2018 (Theorem 2.3.2) use the same statements with `p = 2` allowed. One clause in the Layer 3 introduction would settle it: "Liu 2008 assumes `p > 2`; the results cited from it are proved there without using it, and Liu 2010 and Liu 2018 apply them for every `p`."

## N01 — The *Needs* line of 1.2 does not carry its gap

The plan lists `gap:bk-twist-frobenius-pole` among the prerequisites of 1.2, and the contracts say "Needed by 1.2", but the *Needs* line of 1.2 names only §R07.4.15; 3.1 and 3.3 carry their gap on the line.

## N02 — `Fil^i` on `A^{(2)}_st` and `A^{(2)}_st,max` is used before it is defined

4.2 (a) writes "`Fil^i = E^i A^{(2)}_st`" and 4.3 (a) "`Fil^i A^{(2)}_st,max`"; the definition `Fil^i B = B ∩ E^i A^{(2)}_st,max[1/p]` (Du–Liu, §2.3) is not stated.

## N03 — CrystallineRepresentationsAndKisinModules is named in *Conventions* and in 1.4

Its convention for jumps is stated in *Conventions*, in the table and in the Check of 1.4. It is a consumer at the head of an open pull request, not a roadmap on main; the dictionary would sit more safely under *Downstream consumers* alone, where the same roadmap is already described.

## Repairs of the second round

- **F01 (3.2 (c)): repaired.** "the vectors `α = (1 ⊗ e)B` form an `𝔖`-basis of `Fil^h(𝔖 ⊗_{φ,𝔖} 𝔐)` … and lie in `Fil^h 𝒟_𝔐`; every `x ∈ 𝒟_𝔐` is uniquely `Σ_j y_j α_j` with `y_j ∈ E^{−h}S_{K₀}`, and `x` lies in `Fil^h 𝒟_𝔐` if and only if every `y_j` lies in `E^{−h}Fil^h S_{K₀}`". Recomputed: `x = (1 ⊗ e)v` has `y = E^{−h}Av`, and `(1 ⊗ φ_𝔐)(x) = eAv`. The repair differs from the one the second round proposed, rightly: the proposed direct sum contains `(f/E)e₂ ∉ 𝒟_𝔐` on the instance `ℤ_p ⊕ ℤ_p(−1)`.
- **F02 (1.1): repaired.** "in the contravariant sense of … §R07.4.12 it says that `T(−n)^∨ = V_𝔖(𝔑)` has finite `E`-height. So `ℤ_p(1) = T(𝔖{1})` has finite `E`-height here but not in Gao's effective sense, while in the sense of §R07.4.12 it is `ℤ_p(1) = V_𝔖(𝔖{−1})` that has `E`-height `1`." Read against the supplier's Check of §R07.4.12 (lattices of `ℚ_p(1)`, all of `E`-height `1`) and Gao, Definition 1.1.15 (`Gao2023` lines 216–219).
- **C01 (4.5 (b)): applied**, and consistently in 5.2 (iii), 7.3 (b) and the route of 7.3: the base change of `c` is "the inverse of the linearisation `a ⊗ m ↦ a·γ(m)`". Du–Liu's diagram (14) sends `i₁` to `ι_γ` (`DuLiu2026` lines 1586–1592), as the added clause says.
- **C02 (route of 5.2 (i)): applied**, with a uniform bound the second round had not asked for; recomputed below.
- **N01, N02: applied. N03: checked**: the pins in the contract headings are those of the manifest (`1b1ccf4b…`, `2fd255d9…`).
- The pattern of F01 (a claim taken from inside a source's proof and false there) was looked for in the rest of the design: R01 is one more instance, in a Check.

## Adversarial table

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 3.2 (c), repaired | `ℤ_p ⊕ ℤ_p(−1)`, `h = 1`; `𝔖{−1}`, `h = 2` | `y = (x₁/E, x₂/c)`: `Fil¹ = Fil¹S_{K₀}e₁ ⊕ S_{K₀}e₂`; `y = s/(cE) ∈ E^{−2}Fil² ⟺ s ∈ Fil¹` | true, agrees with both Checks |
| 3.2 Check 2 | `f = Σ p^{⌊m/2⌋}γ_{p^m}(E)` | `E·c_jγ_j(E) = (j+1)c_jγ_{j+1}(E)`, so `c_{p^m−1} = p^{⌊m/2⌋−m}` | `f ∈ Fil¹S ∖ E·S_{K₀}`, true |
| 5.2 route (i), repaired | terms `i ≤ h`, `i > h` | `γ_i(−ℓ)N^i = γ_i(−ℓ/E)E^iN^i = (−ℓ/E)^iγ_i(E)N^i`; `v_p(p^{j−h}/j!) ≥ 1 − h`; `t/E = w·Σ(−𝔶)ⁿ/(n+1)`, `𝔶ⁿ/(n+1) = (E/p)ⁿpⁿn!γ_n(w)/(n+1)`; `S/Fil^hS` torsion-free, so `Fil^hS_{K₀} ∩ p^{−c}S = p^{−c}Fil^hS` | converges, true |
| 4.5 (b), repaired | `γ ∈ H_K`; `γ = τ` | identity; `(aγ(s)) ⊗ m ↦ aγ(sm)`, defined on `W ⊗_{γι₀} M → W ⊗_{ι₀} M` | inverse directions match |
| 1.1 clause, repaired | `ℤ_p(±1)` | `V_𝔖(𝔖{−1}) = T(𝔖{−1})^∨ = ℤ_p(1)` | true |
| 1.2 (headline) | weights `{1}`, `{−1, 1}`; route | `T^∨(b)` has weights `b − w ∈ [0, a+b]`; `E^bφ(𝔐) = φ(𝔑) ⊆ 𝔑`; least zero order `= max jump − b = −w_min`, least pole order `= b − min jump = w_max` | true |
| 2.1 (a), (b) | `u^k𝔐`; `𝔐 + v𝔐`; `ι₀(𝔖)(1 + [π♭]^{1/p})` | `E^m𝔐 ⊆ u^{(p−1)k}φ(𝔐)` impossible; `1, v` independent, rank `2d`, `φ(v) = u`; `φ` of the generator `= 1 + [π♭] ∉` its `𝔖[1/E]`-line | true |
| 2.2 (a)–(c) (headline) | `ℤ_p(1)`: `μ^{−1}`, `(μφ^{−1}(μ))^{−1}`; `ℤ_p(−1)`; induction | valuations in `B_dR`: `−1` for all `n`; `−1` at `n = 0`, `−2` at `n = 1`; `φ^{−1}(μ)` a unit, not in `ξB⁺_dR`; `μ^{1−m}M ⊗ B⁺_dR = ξ^{1−m}Ξ ⊇ Ξ`, `φ^j(ξ)` units for `j ≥ 1` | true |
| 3.1 Checks | jump at `1`; rank two | `Fil³ = {se : s ∈ Fil¹, N(s) ∈ Fil¹} = Fil²S·e` since `N(E)(π) = −πE′(π) ≠ 0`; `N(u ⊗ e₁) = −u ⊗ e₁ + u ⊗ e₀` | true |
| 3.3 (a) | well defined over `S` | `g(s) = Σγ_j(−ℓ)N^j(s)`, Leibniz: `Σ_iγ_i(−ℓ)N^i(sx) = g(s)·Σ_kγ_k(−ℓ)N^k(x)`; `g(u) = u·exp(ℓ) = [ε(g)]u` | true, sign right |
| 4.2 | `φ(w)`; retraction | `((1+𝔶)^p − 1)/(pc) = c^{−1}Σ_{i<p}((p choose i)/p)𝔶^i + c^{−1}E^pw^p/p`; `𝔶, w ↦ 0` respects `φ(𝔶)` and `Ew = 𝔶` | true |
| 4.1 Check 2 | `O_max/p = k⟦u⟧[T]/(u^e)` | `c ≡ δ(E)`, `(E/p)^p ≡ T^p`; `δ(E) − T^p ≠ 0` | true |
| 4.3 (d) | Taylor | `E(u[ε]^c) = ΣE^{(i)}(u)/i!·u^i([ε]^c − 1)^i`; `A^{(2)}_st/(p, E)` local with residue field `k`, so `g(E)` is distinguished in `A^{(2)}_st` | true, no circle with (b) |
| 4.4 (d), Checks | `φ(w)`; `t^n/n!` | `ν^{−1}μΣ((p choose i)/p)μ^{i−1}`; `v_p(p^qq!/n!) = (q − r − s_p(q) + s_p(n))/(p−1) → ∞`, `= n` for `p = 2` | true |
| 4.7 (a) | `M₂` | `(1,−1) ↦ x/(x(1+𝔶))`; `(m, n) = (m+n)(1,0) + n(−1,1)` | true |
| 5.1 Check 2 | `K = ℚ_p(ζ_p)`, `𝒪_{K₁}` | `H_K` trivial on `K₁ ⊂ K_∞`: (2) holds; action on `W(k) ⊗ T` nontrivial | true |
| 5.4 (headline) | `T_π` against `ℤ_p(1) ⊕ ℤ_p` | same `𝔖{1} ⊕ 𝔖`; `χ` nontrivial on `G_∞`, both `Hom_{G_∞}` vanish | true |
| 5.5 (headline) | route; twists; `T_π(−1)` | `X_τ − 1 ∈ A^{(2)} ∩ I₊`; `N(f) = −uf′ ∈ uS`; `(τ−1)s(y) = Σ_{i≥1}γ_i(−t)s(N^iy)`, `uR_{K₀} ∩ K₀⟦t⟧ = 0`; `A^{(2)}/(p,E) → A^{(2)}_st/(p,E)` local, so the criterion passes to `𝔖{n}`; `t`-coefficient `−s(y₀)` | true |
| 6.1 (c) | `a = 1/p`, `μ^{p−1}/p`, `t/μ` | `μ/p`, `μ^p/p ∉ A_inf`; `t ∉ A_inf`; proof: `φⁿ(μa) ∈ ker θ` for all `n`, so `μa ∈ μA_inf` | true |
| 6.1 route | `π♭ = νπ′♭` | `exp(−log[π♭]N) = exp(−log[π′♭]N)exp(−log[ν]N)` | true |
| 6.1 Check 2 | `π′ = p`, `π = p(1+p)` | `θ`: `1 + p = [ν̄]`, impossible; `[π♭]` moved by `G_{K′_∞}` | false: R01 |
| 6.2 (headline) | `ℤ_p(±1)` | `S̃φ(𝔱) = S̃φ(𝔱′)` gives a unit ratio, so the twist is compatible; both sides `μ^{−1}(A_inf ⊗ ℤ_p(1))` | true |
| 7.2 | unit; diagonal | finite projective over the local ring `𝔖` is free; cocycle condition gives the identity on the diagonal | true |
| 7.3 (headline) | `O_Δ{1}`; ramified finite character | value `𝔖{1}`, `T(𝔖{1}) = ℤ_p(1)`; finite image and semistable forces unramified | true |
| gap `bk-twist-frobenius-pole` | §R07.4.15 at main | reads "`x ↦ c_E Eφ(x)`"; `φ(μ^{−1}) = ξ̃^{−1}μ^{−1}` on `A_inf{1}` | precise, minimal |
| gap `breuil-ast-general-K` | §0.6 at main | "For finite `K/ℚ_p`"; `N_π(z) = −z`, `N = −N_π/e`, no filtration | precise, minimal |

## Duplication audit

Searched by object over the roadmaps on main and at the open heads: `(φ, Ĝ)`-modules occur only in a historical remark of FiniteFlatGroupsAndIntegralPadicHodgeTheory; `A^{(2)}_st` nowhere; "log prismatic F-crystals" only as a reference title in PrismaticCohomologyPartIV; Liu's compatibility only as the crystalline `A_inf`-statement PrismaticCohomologyPartIII §7.24 (4), which 6.2 cites and refines. Library declarations opened at the pin: `PreTilt` (`Mathlib/RingTheory/Perfection.lean`), `WittVector.fontaineTheta` (`Mathlib/RingTheory/Perfectoid/FontaineTheta.lean`), `BDeRhamPlus`, `BDeRham` (`Mathlib/RingTheory/Perfectoid/BDeRham.lean`), `Polynomial.IsEisensteinAt` (`Mathlib/RingTheory/Polynomial/Eisenstein/Basic.lean`); the pinned Tau Ceti has no file on Kisin or Breuil modules. PrismaticCohomologyPartIV §8.20 names a strict variant of its integral site and records the covering property of the Breuil–Kisin log prism; 4.6 defines the site of Du–Liu's Definition 5.0.6 as that variant with the strict flat topology and says so. No open pull request changes this roadmap, drops an id it cites, or adds a second copy.

Overlap check: read CrystallineRepresentationsAndKisinModules, SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, RationalAnalyticPrismatization, SelmerBoundsForAnticyclotomicTwists, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, CohomologyComparisons; the log prismatic site and Laurent F-crystals on it are PrismaticCohomologyPartIV's (§§8.20, 8.73–8.75), used here in the strict variant; `Â_st` and `B̂⁺_st` are PadicHodgeTheory's (§0.6, with the gap); CrystallineRepresentationsAndKisinModules states in its scope that it does not own Breuil–Kisin modules and compares its `N(L)` with none; nothing else shared.

## Supplier-order audit

    candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 240 edges, 0 problem(s)

No UPWARD and no CYCLE line. All nine suppliers are on main, and every cited section was resolved there this round: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1, R07.4.2, R07.4.5, R07.4.6, R07.4.10–R07.4.13, R07.4.15, R07.4.16, R07.4.18, R07.4.19, R07.4.21, R07.4.26, R07.4.31, R07.4.34, R07.4.35; PrismaticCohomologyPartIII §§7.1, 7.4–7.6, 7.8, 7.12–7.14, 7.21–7.25; PrismaticCohomologyPartIV §§8.7, 8.20, 8.73–8.75; AInfCohomology §§AI.0.2, AI.2.1–AI.2.3, AI.7.1; PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartII §3.9; PadicPeriodRings §§1.5, 3, 4.1–4.3; PadicHodgeTheory §§0.5, 0.6, 3.4, 3.5; PadicLocalLanglandsForGL2Qp §0.2. Read in full for what the design assumes of them: §R07.4.12 (contravariant `V_𝔖`, the Check on `ℚ_p(1)`), §R07.4.13 (b), §R07.4.15 (the sentence the gap corrects), §R07.4.16 (`ι₀`, `ι₁`, the two Tate lattices), §7.23 (2)–(3), §7.24 (4), §7.25 (1)–(3), §0.6. Both declared gaps are precise, minimal and declared under the same slug in the plan and in the contracts.

## Headline theorems and downstream use

Headlines, from the *Summary*: 1.2; 2.1 (a) with 2.2 (a); 5.4 with 5.5; 7.3 with 6.2. A design has no Lean file, and this lane does not elaborate.

## Copyright, licences and scope

Source independence: 12 passages compared with 6 sources (the definitions of 3.1, 4.6, 5.1, 6.1 and 7.1, the statements of 4.2, 4.4 and 4.5 (b), the routes of 1.2, 2.2, 3.3 and 5.5), none shared beyond definitions and formulas that can be written one way; largest share DuLiu2026, about 40 of about 120 locators in the reference list; contents compared with DuLiu2026: independent (its §§2.2–2.4 ↔ 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3 is spread over 5.1, 5.2, 5.4, 5.5 and placed after its §4.2 and §5 material; Layers 1–3 and 6 rest on other sources; the route of 5.5 is not the source's).

Research link: Layers 5 and 7 state the classification of semistable lattices of Liu (2010) and Du–Liu (2026, Theorems 3.3.3, 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018, §4) to semistable lattices. Rests on the sources read.

## Verified sound

- Locators read at their place this round for all fifteen sampled targets: 1.2 (Kisin 2006, Proposition 2.1.5, Lemmas 2.1.15, 1.2.2; Liu 2010, Theorem 2.1.1; Gao 2023, §7.1); 2.1 (Kisin, Proposition 2.1.12, Lemma 2.1.15; Bhatt–Scholze, Theorem 7.2; Bhatt–Morrow–Scholze, Theorem 4.4); 2.2 (Bhatt–Morrow–Scholze, Proposition 4.34, Remark 4.29, Lemma 3.23; Bhatt–Scholze, Proposition 5.3); 3.1 (Liu 2008, §2.2, Theorem 2.2.1; Liu 2018, §2.3, proof of Lemma 3.1.1); 3.2 (Liu 2008, Proposition 3.2.1, Lemma 3.2.2, Corollary 3.2.3, (3.1.1); Liu 2018, Theorem 2.3.2 (1); Du–Liu, §3.1, proof of Theorem 3.2.1); 3.3 (Liu 2008, Lemmas 3.4.3, 5.1.1, 5.2.1, Corollary 5.2.2; Liu 2018, (2.3.1), Theorem 2.3.2, (3.1.2); Liu 2010, (3.2.1); Du–Liu, §3.1 (5)–(6)); 4.2 (Du–Liu, §2.3, Proposition 2.3.1, Lemmas 2.3.2, 2.3.4); 4.5 (Du–Liu, Definition 4.2.1, Theorem 4.2.11, diagram (14)); 5.1 (Du–Liu, Definition 3.3.2, Lemma 3.3.1; Liu 2010, Definition 2.2.3, Lemma 3.1.1); 5.4 (Du–Liu, Theorem 3.3.3; Liu 2010, Theorem 2.3.1; Gao 2023, Theorem 1.1.11 and its footnote); 5.5 (Du–Liu, Corollary 3.3.4); 6.1 (Liu 2018, §2.2, Lemma 3.1.1, Corollary 3.1.2, Lemma 3.1.3; Liu 2010, Lemma 3.2.2); 6.2 (Liu 2018, Theorems 1.0.1, 2.2.1); 7.2 (Du–Liu, Proposition 5.0.16, Lemma 5.0.12, Corollary 4.1.9); 7.3 (Du–Liu, Theorems 5.0.18, 1.1.3, Definition 5.0.17). Each supports the statement as written, after the dualisation the README announces; the one exception is the remark behind R01. No locator is flagged as unverified by the author.
- 26 rows of computed instances above; the Checks of the 27 targets were read and one is false (R01).
- The manifest records the 17 cited works; no machine path, pull-request number or process word in the README, the plan or the manifest; the plan's statements of 1.1, 3.2, 4.5, 5.2 and 7.3 agree with the README.
- Downstream use: 2.1 (a) as CrystallineRepresentationsAndKisinModules would apply it (README, *Downstream consumers*), 7 clauses: finite `E`-height → 1.1; `ι₀` → §R07.4.16; `𝔐₀(T)`, `M₀(T)` → 1.3; `W(C♭)`, `A_inf` → Mathlib `PreTilt`, `WittVector`; `G_∞` → §R07.4.1; `φ ⊗ 1` → the Witt Frobenius; pointwise fixedness, rank and Frobenius stability → 2.1 (i)–(iii).
- Downstream use: 5.4 with 5.5 (the target issue's first item), 9 clauses: Breuil–Kisin module → *Conventions*, PrismaticCohomologyPartIII §7.4; `A^{(2)}_st`, `A^{(2)}` → 4.2, 4.1; `ι_st`, `I₊`, stability under `G_K` → 4.3; `Ĝ`, `H_K`, `τ` → *Conventions*; `T̂` → 5.1; semistable, crystalline, weights → PadicPeriodRings §§4.2–4.3; quasi-inverse → 5.2 through 3.2 (c), 3.3 (with `Â_st` by the declared gap); semistability of the realisation → 5.3; twists → 1.1 with §R07.4.15 (by the declared gap).
- Downstream use: 7.3 (the target issue's third item), 6 clauses: the site → 4.6 with PrismaticCohomologyPartIV §§8.7, 8.20; crystals, `O_Δ{n}` → 7.1; evaluation and descent → 7.2; self-product → 4.7; lattices → 5.4; crystalline compatibility → PrismaticCohomologyPartIII §7.22.

## Not verifiable

- Breuil 1997 (§6, Proposition 6.2.1.1) and Liu 2007 (Lemmas 7.1.2, 7.1.3, 7.3.1): uncertified, texts not available; read only as Liu 2008, 2010 and 2018 quote them.
- Whether `S_π[1/p] ∩ A_inf` is the image of `𝔖` (the remaining claim of Liu 2018, Remark 2.2.2 (1), in the Teichmüller case): not computed; the repair of R01 does not use it.
- Elaboration: not available in this lane; the design has no Lean file.
- Ownership against open pull requests was checked by searching their heads for the objects and by reading the roadmaps named in the overlap line, not every folder.

## Source issues

- **Error** in Liu2018 at Remark 2.2.2 (1): the source says that for `π/π′` any unit of `W(k)` the roots can be arranged so that the two Teichmüller elements differ by `[ν̄]`; it should require `π/π′` to be a Teichmüller representative; affects nothing.
- **Misprint** in Liu2018 at §2.2 and the proof of Lemma 3.1.1: the source defines `ν` by `π′ = νπ` in the first place and by `π = νπ′` in the second; it should use one convention; affects nothing.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1 (§3.2): the source says the vectors `(e*)B` are also a basis of `Fil^h` of the Breuil module over `S[1/p]`; it should give the coordinate criterion with coefficients in `E^{−h}Fil^hS[1/p]`; affects the proof.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3): the source says the intersection of `A^{(2)}_st` with `E^i` times the larger ring is `E·A^{(2)}_st`; it should be `E^i·A^{(2)}_st`; affects nothing.
- **Misprint** in DuLiu2026 at the proof of Lemma 3.3.1 (1): the source writes the action of `g` on `[ε] − 1` with the Kummer exponent `a(g)`; it should be the cyclotomic character; affects nothing.
- **Gap** in Liu2008 at Theorem 2.2.1 with the definition of §2.2: the source says the functor to filtered modules over `S_{K₀}` is an equivalence; it should exclude objects such as `S_{K₀}` with constant filtration; affects a stated result.
- **Misprint** in BMS2018 at Example 4.2: the source says the Frobenius of `𝔖{1}` is a unit times `E` times `φ`; it should be a unit times `E^{−1}` times `φ`, as its Example 4.24 for `A_inf{1}` gives; affects nothing.

## For the human reviewers

- **Not tested.** Breuil1997 and Liu2007 are uncertified; the recovery statement of 3.1 and the lemmas behind 4.4 (c) were read only as later papers quote them.
- **Scope.** The target text lists Gao's Breuil–Kisin `G_K`-modules and Gee's finite-height theorem among its items; the design leaves both out (README, *Not planned in this roadmap*), giving as reason that they need overconvergent `(φ, τ)`-modules.
- **Scope.** The gap `bk-twist-frobenius-pole` asks a roadmap on main to correct the sign of an exponent in its §R07.4.15; whether that is a supplier gap or a direct correction is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fd97f9c12d6b5fa66890ea9a7df67650a0cd1d32", "job": "REV-DESIGN-BreuilKisinModules~3", "model": "fable", "worker": "chris-x26"} -->
