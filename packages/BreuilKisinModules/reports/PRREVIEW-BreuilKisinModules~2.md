# Review of BreuilKisinModules (pull request #4056 at 5d9d6fe)

**Verdict:** accepted

**Summary.** The roadmap is ready for human approval: an independent second reading at the same head found nothing that makes a stated result false, unsupported or unowned. Every sampled locator says what the README claims, the conventions (covariance, `HT(χ_cyc) = +1`, the simple pole of `𝔖{1}`, the sign and scale of the monodromy, the branch `log π = 0`) agree across the layers and with the suppliers on main, and the Checks I recomputed hold. There are six small corrections and no format notes; the four of the previous review still stand, since the head and the description have not changed, and two are new (the choice of `τ` for `p > 2`, and a gloss in the Check of 4.2). Nothing is left for a human to decide.

## C01 — The description's validation and dependency paragraphs do not describe this head

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the build succeeds "with `sorry` as the only warning". `Suggested.lean` declares nothing (its docstring says why none of the six headline theorems is statable at the pins), and elaboration prints no warning. The paragraph beginning "Dependencies (the roadmaps the README cites by name and section, …)" lists no roadmap; the prose names four suppliers and omits PadicHodgeTheory, PadicPeriodRings, PadicLocalLanglandsForGL2Qp, PrismaticCohomology and PrismaticCohomologyPartII, and it does not mention the two declared supplier gaps.

A text that would be right: "`Suggested.lean` states no declarations; its docstring names the headline theorems of 1.2, 2.1, 2.2, 5.4–5.5, 6.2 and 7.3 and the carriers each lacks at the pins. Suppliers, all on main: FiniteFlatGroupsAndIntegralPadicHodgeTheory, PrismaticCohomology and its Parts II–IV, AInfCohomology, PadicPeriodRings, PadicHodgeTheory, PadicLocalLanglandsForGL2Qp. Declared gaps: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15 (the simple pole of the Frobenius of `𝔖{1}`) and PadicHodgeTheory §0.6 (Breuil's `Â_st` for every `K`)."

## C02 — The proof route of 5.5 compares coefficients in a basis it does not fix

In the route of 5.5 (line 947) `s(y)` is "written in an `S_{K₀}`-basis of `𝒟`", and two lines later `Σ_{i≥1} γ_i(−t) s(N^i y)` is said to have "coefficients in `K₀⟦t⟧`". The second statement holds only in a basis `s(d_1), …, s(d_r)` coming from a `K₀`-basis of `D`: in the basis `1 ⊗ e_j` from `𝔐` the coordinates of `s(N^i y)` lie in `S_{K₀}`, and 4.4 (c) no longer separates the two sides. The first statement survives the change of basis, since for `P ∈ GL_d(S_{K₀})` both `τ(P) − P` and `P^{−1}(τ − 1)(1 ⊗ e)` have entries in `u·R_{K₀}`. Smallest repair: "written in the basis `s(d_j)` of `𝒟` given by a `K₀`-basis `d_j` of `D` (3.3 (d))".

## C03 — Du–Liu §5 does not state 7.3 (c)

The locator of 7.3, "(Du–Liu, Theorem 5.0.18 and §5; Theorem 1.1.3 of the introduction)" (line 1116), stands before all three clauses. Theorem 5.0.18 and §5 give the equivalence, (a) and (b). Nowhere in §5 is the log crystal of a crystalline lattice compared with the pullback of its Bhatt–Scholze crystal (the nearest text, Remark 4.3.5, compares the non-logarithmic crystals). Clause (c) is proved by the roadmap's own route, from 1.4, the crystalline case of 5.2 and 4.5 (b), and is true as stated. A clause such as "(c) is proved here; Du–Liu do not state it" would keep a reader from searching §5 for it.

## C04 — Two glosses of 3.3 apply the formula for vectors of `D` to vectors that are not in `D`

The Example of Layer 3 (lines 576–578) says that 3.3 (c) "shows that `τ` moves the corresponding vector of `𝔖 ⊗_{φ,𝔖} 𝔐` by `−log[ε(τ)]·N`". Formula (c) is `τ(x) − x = Σ_{i≥1} γ_i(−t) N^i(x)`, and the higher terms do not vanish on `𝔖 ⊗_{φ,𝔖} 𝔐`: already for `T = ℤ_p` and `x = u ⊗ 1`, `N^i(x) = (−1)^i x` and `τ(x) − x = ([ε] − 1)x`, not `t·x`. What is true is `(τ − 1)s(y₁) = −t·s(y₀)` for the section vector `s(y₁) = −f₁ ⊗ t` of 3.3 (d), which lies in `𝒟` and not in general in `𝔖 ⊗_{φ,𝔖} 𝔐`. Repair: "3.3 (a) and (d) show that `τ` moves `s(y₁)` by `−t·s(y₀)`".

The second Check of 3.3 (line 566) has the same slip: "for crystalline `V` (`N = 0`), (a) reads `g(a ⊗ x) = g(a) ⊗ x`". In (a), `x` ranges over `𝒟(D)`, whose monodromy `N ⊗ 1 + 1 ⊗ N_D` is not zero when `N_D = 0`: `g(1 ⊗ u·d) = [ε(g)]u ⊗ d`. Adding "for `x ∈ 1 ⊗ D`" makes it true; the conclusion drawn, that `D` is fixed by `G_K`, is right.

## C05 — For `p > 2` the conditions of *Conventions* do not make `τ` a generator of `Gal(L/K(μ_{p^∞}))`

*Conventions* (lines 66–70) fixes `τ ∈ Ĝ` by two conditions (it generates `Ĝ` with `H_K`, and `τ(π_n) = ζ_{pⁿ}π_n`) and continues "for `p > 2` … `τ` generates `Gal(L/K(μ_{p^∞})) ≅ ℤ_p`". The conditions do not imply this: for `h ∈ H_K`, `h ≠ 1`, the element `τh` satisfies both and acts on `μ_{p^∞}` through `χ(h) ≠ 1`. The stated results do not notice the difference (`τh(𝔐) = τ(𝔐)` in 5.5, and `ι_A` depends only on `τ([π♭])`), but step (iii) of 5.3 uses `gτg^{−1} = τ^{χ(g)}` for `g ∈ H_K`, which needs `τ` in the normal subgroup `Gal(L/K(μ_{p^∞}))`. Du–Liu (§3.2) and Liu 2010 (§4.1) take `τ` to be a topological generator of that subgroup. Repair: "for `p > 2` take `τ` to be the topological generator of `Gal(L/K(μ_{p^∞})) ≅ ℤ_p` with `τ(π♭) = ε π♭`".

## C06 — The retraction of 4.2, *Checks*, does not correspond to `μ ↦ 0` under `ι_st`

The first Check of 4.2 (line 644) ends "Under `ι_st` it corresponds to `μ ↦ 0`". The retraction sends `w` to `0`, and `ι_st(w) = μ/ι₀(E)` is not zero modulo `μ·A_inf` (that would make `ι₀(E)` a unit), so the square with `A_inf → A_inf/μ` does not commute. The ideal that works is the one generated by `ι_st(w)`, that is by `φ^{−1}(μ)`: it is stable under `φ` and `δ` and contains `μ`. Either drop the sentence or write "it corresponds to `φ^{−1}(μ) ↦ 0`".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions: `𝔖{1}`, table | `ℤ_p(1)`, `ℤ_p(−1)` | `φ(a) = aE/c_E` solved by `a ~ φ^{−1}(μ)` since `μ = ξφ^{−1}(μ)`; so `M₀(ℤ_p(1)) = φ^{−1}(μ)^{−1}(A_inf ⊗ T)`; supplier §R07.4.15 prints `c_E Eφ(x)` | holds; gap real |
| Conventions: Kummer cocycle | `g, h ∈ G_K` | `ε(gh) = g(ε(h))ε(g) = ε^{χ(g)c(h)+c(g)}`; zero exactly on `G_∞` | holds |
| Conventions: `τ` (C05) | `τh`, `h ∈ H_K ∖ {1}`, `p > 2` | `τh(π_n) = ζ_{pⁿ}π_n`; `τh` acts on `μ_{p^∞}` by `χ(h) ≠ 1` | wording, C05 |
| 1.1 Check (`u𝔖`) | basis `u` | `φ(u) = u^{p−1}·u`; cokernel `𝔖/u^{p−1}`, `E ≡ E(0) ≠ 0` mod `u` | holds |
| 1.2 orders (headline) | `V = 0`; `ℤ_p(1) ⊕ ℤ_p(−1)`; `ℤ_p(2)`; Tate curve | `(0,0)`; `(1,1)`; `(0,2)`; `(0,1)`; route: `E^{a+b}𝔑 ⊆ φ(𝔑) ⊆ 𝔑` gives `E^a𝔐 ⊆ φ(𝔐)`, `E^bφ(𝔐) ⊆ 𝔐` | holds |
| 1.2 optimality | jumps of `T^∨(b)` | largest `a + b` when `w_min = −a`; least `b − w_max = 0`, so `φ(𝔑) ⊄ E𝔑` | holds |
| 1.3 (sampled) | `ℤ_p(−1)`, `ℤ_p`, `ℤ_p(1)` | `M₀ = φ^{−1}(μ)(A_inf ⊗ T)`, `θ(φ^{−1}μ) = ζ_p − 1 ≠ 0`; equality; `M₀ ⊄ A_inf ⊗ T`; BMS Lemma 4.26 first step gives `T ⊂ M` when `φ^{−1}` preserves `M` | holds |
| 2.1 (headline) | four Checks; both `ι` | `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐` impossible; `1, v` free over `W⟦v^p⟧`; `(1+v^p)/(1+v)` has a `v¹` term for every `p`; `φ^f x = a^f x ≠ x` on `W(k)` | holds |
| 2.1 route | `D ⊂ W(C♭) ⊗ T` étale, `G_∞`-fixed | identity over `W(K̂_∞♭)` descends by full faithfulness of base change, so `D = D(T)` | holds |
| 2.2 (sampled; headline) | `ℤ_p`, `ℤ_p(1)`, `ℤ_p(−1)`; general free `M₁` | `φ^n(μ)` has valuation `1`; `μφ^{−1}(μ)`: `1` at `n=0`, `φ(μ)μ`: `2` at `n=1`; `M₁ ∩ ξ^m(M₁ ⊗ B⁺_dR) = ξ^mM₁`; coordinates in `φ^{−n}(ξ)^mA_inf` for all `n` | holds |
| 3.1 | jump at `1`; `S_{K₀}` with constant filtration | `Fil² = Fil¹S·e`; second object meets every axiom, `f_π(Fil^i) = K` for all `i` | holds |
| 3.2 (a) | identity (3.2.2) | `E(0)λ/(Eφ(λ)) = 1`; matches Liu 2008 (3.2.2) with `pc₀ = E(0)` | holds |
| 3.2 (c) | `ℤ_p ⊕ ℤ_p(−1)`, `h = 1` | `Av ∈ E^h𝔖^d ⟺ v ∈ B𝔖^d`; `f/E` has coefficient `p^{⌊m/2⌋−m}` at `j = p^m − 1` | holds |
| 3.2 branch Check | `K = ℚ_p`, `π = p(1+p)`, `T_π(−1)` | `g(y₁) = y₁`, `φ(y₁) = py₁`, `N(y₁) = y₀`; other branch shifts by `log(1+p) ≠ 0` | holds |
| 3.3 (sampled; C04) | `f(u) = u`; `T_π(−1)`; `T = ℤ_p`, `x = u ⊗ 1` | `Σγ_i(−ℓ)(−1)^iu = [ε(g)]u`; `g(s(y₁)) = s(y₁) − ℓ_g s(y₀)`; `τ(x) − x = μx ≠ tx` | (a)–(d) hold; glosses C04 |
| 4.1 (sampled) | Du–Liu 2.2.1–2.2.13 | `η = δ(E) + p^{p−1}(E/p)^p`, a unit; items match 2.2.8 (2)–(5), 2.2.9, 2.2.10, 2.2.13, 2.3.2 | holds |
| 4.2 (sampled; C06) | `φ(w)`; retraction | `φ(w) = η^{−1}Σ_{i<p}((p choose i)/p)𝔶^i + η^{−1}E^pw^p/p`; `y ↦ x(1+𝔶)` gives `z = xw`; `ι_st(w) ∉ μA_inf` | holds; gloss C06 |
| 4.3 (sampled) | `ι_st`, `g(w)`, `g(E)/E` | `x(1+𝔶) ↦ [ε][π♭] = τ[π♭]`; `g(w) = (E/g(E))([ε]^{χ(g)} − 1)/E`; `δ(xw) = x^pδ(w)` | holds |
| 4.4 (sampled) | `μ = exp(t) − 1`; `p = 2` | `v_p(p^q q!/n!) = (q − s(q) − r + s(n))/(p−1) ≥ 0` since `s(n) ≡ r` mod `p−1`; `μ ≡ ξ²` mod `2`, so `t/2 ∈ A_cris` | holds |
| 4.5 (sampled) | Du–Liu (14) against Remark 2.4.2 | (14): `i₁ ↦ ι_γ`; README: `i₂ ↦ γ∘ι₀`; base change `W ⊗_{ι₀} M → W ⊗_{γι₀} M` inverts `a ⊗ m ↦ aγ(m)` | holds |
| 4.7 (a) | `M₂` | `(1,−1) ↦ u/v = (1+𝔶)^{−1}`, as Du–Liu Lemma 5.0.12 | holds |
| 5.1 (sampled) | Du–Liu Def. 3.3.2; `K = ℚ_p(ζ_p)`, `T = 𝒪_{K₁}` | three axioms agree; (1), (2) hold, (3) fails; Liu 2010 Thm 4.2.2 with `m = 1` | holds |
| 5.2 (sampled) | relation of `X_g`, `Y_g` | `Y_g = B^{−1}φ(X_g)g(B)`, hence `X_g = r^{−h}Y_g`; `v_p(p^{j−h}/j!) ≥ 1 − h`; `(t/E)^i = w^iU^i → 0` | holds |
| 5.3 sign Check | `N(e₁) = e₀` | `exp(−tN)`: `e₁ + ℓe₀` fixed; `+tN`: moves by `2t e₀` | holds |
| 5.4 (headline) | `T_π` against `ℤ_p(1) ⊕ ℤ_p`; rank 0 | same `𝔐`; `Hom_{G_∞}(ℤ_p, ℤ_p(±1)) = 0`; `τ` preserves the splitting only for the split lattice | holds |
| 5.5 (headline; C02) | `T_π(−1)`; crystalline `T`; `τh` | `t`-coefficient `−s(y₀) ≠ 0`; `N = 0` gives `τs(y) = s(y)`; `τh(𝔐) = τ(𝔐)` | holds; route C02 |
| 6.1 (sampled) | (c) with `a = t/μ`, `μ^{p−1}/p`; three Checks | `μa ∉ A_inf` in both, no counterexample; `A_inf ∩ μB⁺_cris = μA_inf`; `H¹(Gal(F/ℚ_p), μ_p) = 0` for `p` odd | holds |
| 6.2 (headline) | `ℤ_p(1)`; `G_K`-stability | both sides `μ^{−1}(A_inf ⊗ ℤ_p(1))`; `g(𝔐₀) ⊆ A_inf𝔐₀` by 5.2 | holds |
| 6.3 (sampled) | change of uniformiser | `ι_{π′}(log[π♭]) = ι_π(log[π♭]) + log(π/π′)`; lattices in `D_K` differ by `exp(−log(π/π′)N)` | holds |
| 7.1–7.3 (sampled; headline; C03) | Du–Liu 5.0.6–5.0.18; `T_π`; finite-order ramified character | definitions agree; value at `𝔖` free (`𝔖` local); not a pullback; no crystal | holds; (c) not in Du–Liu |

- Downstream use: 2.1 (a) for CrystallineRepresentationsAndKisinModules (*Downstream consumers*), 6 clauses: lattice of finite `E`-height → 1.1; `W(C♭) ⊗ T` with `G_∞` → PrismaticCohomologyPartIII §§7.8, 7.23 (3); `ι₀, ι₁` → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16; `𝔐_ι(T)` → 1.3; `A_inf`-span → Mathlib `Submodule.span`; conclusion → 2.1.
- Downstream use: 5.4 (Summary), 7 clauses: Breuil–Kisin module → PrismaticCohomologyPartIII §7.4; `A^{(2)}_st` → 4.2; `Ĝ, H_K, τ` → Conventions; `I₊` → 4.3 (c); `Ĝ` preserving `M̂[1/E]` → 4.3 (d); semistable predicate → PadicPeriodRings §4.3; `T̂` → 5.1.
- Downstream use: 7.3 (Summary), 7 clauses: site → 4.6 on PrismaticCohomologyPartIV §§8.7, 8.20; crystals → 7.1; `O_Δ{n}` → PrismaticCohomologyPartIII §7.5; evaluation → 7.2; descent datum at `τ` → 4.7 (d); `(φ, Ĝ)`-module of `T` → 5.4; crystalline pullback → PrismaticCohomologyPartIII §7.22.
- Source locators read at the text: about 75, in DuLiu2026 (about 40: §§2.1–2.4, 3.1–3.3, 4.2–4.3, 5), Liu2008 (10), Liu2018 (10), Liu2010 (9), BMS2018 (7), Kisin2006 (2), Gao2023 (2), BhattScholze2023 (1).
- Library declarations opened at the pin: Mathlib `PreTilt` (`RingTheory/Perfection.lean`), `WittVector.fontaineTheta` (`RingTheory/Perfectoid/FontaineTheta.lean`), `BDeRhamPlus`, `BDeRham` (`RingTheory/Perfectoid/BDeRham.lean`), the `p`-adic completeness instance of `WittVector` (`RingTheory/WittVector/Complete.lean`). Neither pinned library has prisms, δ-rings, `A_cris`, a semistable or crystalline predicate, a Galois action on `PreTilt` or Breuil–Kisin modules, so the docstring's six "not statable" claims hold.
- Cross-roadmap citations resolved on main: about 45 (FiniteFlatGroupsAndIntegralPadicHodgeTheory 17 sections, PrismaticCohomologyPartIII 12, PrismaticCohomologyPartIV 5, AInfCohomology 4, PadicHodgeTheory 4, PadicPeriodRings 2, PrismaticCohomology 3, PrismaticCohomologyPartII 1, PadicLocalLanglandsForGL2Qp 1, and the consumer sections of CrystallineRepresentationsAndKisinModules and SelmerBoundsForAnticyclotomicTwists). Each supplier of period rings and filtered modules states its objects for every `K` of *Conventions*, except the two places the declared gaps name. Both gaps carry the same slug in the plan and the README, name a supplier and section, and ask for what main lacks (§R07.4.15 prints `c_E Eφ(x)`; §0.6 begins "for finite `K/ℚ_p`").
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` exits 0 with no output. The file has no declarations, so the `#check` comparison and the one-tactic probe have nothing to test.
- Previous review: it had no findings; its four small corrections are unrepaired because the head and the description are unchanged, and are C01–C04 above (C04 extended by the Check of 3.3).
- Overlap check: read PrismaticCohomologyPartIII, PrismaticCohomologyPartIV and CohomologyComparisons (main) and CrystallineRepresentationsAndKisinModules (main and its open revision); nothing shared. The crystalline equivalence and the `A_inf` independence of the uniformiser are PrismaticCohomologyPartIII §§7.22, 7.24 (4), cited; log prisms, the log sites and Laurent F-crystals on the saturated site are PrismaticCohomologyPartIV §§8.7, 8.20, 8.73–8.74, cited; CrystallineRepresentationsAndKisinModules §5.6 states that it does not identify its modules with Breuil–Kisin modules. A search of every roadmap for `(φ, Ĝ)`-modules, `A^{(2)}_st` and log prismatic F-crystals found no second owner.

Source independence: 20 passages compared (the 15 sampled targets, and 3.1 against Liu 2008 §2.2, 3.2 against Liu 2008 §3.2, 5.5 against the proof of Du–Liu Corollary 3.3.4, the Galois-tower convention against Du–Liu §3.2, the docstring of `Suggested.lean`) with 8 sources; nothing shared beyond definitions and formulas the mathematics forces. Largest share DuLiu2026, 30 of 98 citations. Contents compared with DuLiu2026 (§§2–5): independent; Layers 4, 5 and 7 draw on its §§2, 3 and 5 mixed with Liu 2010 and the suppliers, its §4 has no layer, Layers 1–3 and 6 have no counterpart in it, and the order of 4, 5, 7 is forced by the *Needs:* lines of 5.2 (on 4.1–4.3, 4.5, 4.7) and 7.3 (on 4.5–4.7, 5.2–5.4).

Research link: Layers 5 and 7 are Liu's classification of semistable lattices by `(φ, Ĝ)`-modules (Liu 2010) in Du–Liu's prismatic form, and Du–Liu's log-prismatic F-crystal equivalence (2026), the semistable analogue of Bhatt–Scholze (2023); Layer 6 is Liu's independence of the uniformiser (2018). Rests on the README Summary and DuLiu2026 §1.

## Not verifiable

- Breuil1997 (§6, Proposition 6.2.1.1, cited in 3.1): recorded as uncertified, not opened. Liu 2018, proof of Lemma 3.1.1, cites the same proposition for the same statement.
- Liu2007 (Lemmas 7.1.2, 7.1.3, 7.3.1, cited through Liu 2010): recorded as uncertified, not opened. Liu 2010, Remark 2.2.2 and §3.1, cite them as the README says.
- Breuil1998, Proposition 4.1.1.2: not opened in this round; Liu 2018 §2.3 cites it for the statement used in 3.1.
- The journal versions of DuLiu2026, Liu2018 and BMS2018 were not opened; locators were checked against the arXiv versions the References name, and against the author's versions of Liu2008, Liu2010 and Kisin2006.

## Source issues

- **Misprint** in DuLiu2026 at Theorem 1.1.2, p. 3: the source says the `(φ, Ĝ)`-module theorem is Theorem 5.0.18; it should be Theorem 3.3.3 (5.0.18 is the logarithmic F-crystal theorem); affects nothing.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3) and (7), p. 15: the source says the intersection with `E^i` times the max ring is `E·A^{(2)}_st`, and swaps the two rings in (7); it should be `E^i·A^{(2)}_st`, and (7) replaces `A^{(2)}_max`, `A^{(2)}` by `A^{(2)}_st,max`, `A^{(2)}_st`; affects nothing.
- **Misprint** in DuLiu2026 at §2.4, p. 17: the source says the image of `z = (y − x)/E` is `(u − v)/E`; it should be `(v − u)/E`, since `x ↦ u`, `y ↦ v`; affects nothing.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1, p. 20: the source says the vectors `(e*)B` are an `S[1/p]`-basis of `Fil^h` of the Breuil module; it should say coordinates on them lie in `E^{−h}Fil^h S[1/p]` (for `ℤ_p ⊕ ℤ_p(−1)`, `Fil¹S[1/p] ≠ E·S[1/p]`); affects the proof.
- **Misprint** in DuLiu2026 at the proof of Theorem 3.2.1, p. 21: the source says Proposition 2.3.1 (5), the closedness statement, removes the denominators up to `p`; it should cite item (7), the analogue of Proposition 2.2.13; affects nothing.
- **Error** in Liu2018 at Remark 2.2.2 (1), p. 5: the source says roots can be arranged with `[π♭] = [ν̄][π′♭]` whenever `π/π′ ∈ W(k)^×`; it should require `π/π′` to be a Teichmüller representative (apply `θ`; `K = ℚ_p`, `π = p(1+p)`, `π′ = p` fails); affects nothing.
- **Misprint** in Liu2018 at §2.2, p. 5: the source says `π′ = νπ`, while Remark 2.2.2 and the proof of Lemma 3.1.1 (p. 9) use `π = νπ′`; one orientation should be used; affects nothing.
- **Misprint** in Liu2018 at the References, p. 21: the source lists [Bre97a] and [Bre97b] with the same title as separate items; they should be one entry or carry distinct data; affects nothing.
- **Error** in Liu2008 at Theorem 2.2.1, p. 6: the source says `D ↦ S ⊗ D` is an equivalence onto the category of §2.2 as defined; it should be onto the objects whose filtration is the inductive one with `f_π(Fil^i) = 0` for large `i` (`S_{K₀}` with constant filtration is excluded); affects a stated result.
- **Error** in Liu2018 at §2.3, p. 6: the source says positive filtered `(φ, N)`-modules and Breuil modules as defined there are equivalent; it should restrict to the same essential image; affects a stated result.
- **Misprint** in BMS2018 at Example 4.2, p. 31: the source says the Frobenius of the twist is a unit times `E·φ(x)`; it should be a unit times `E^{−1}φ(x)`, as the map `Eφ` constructed there and Corollary 4.33 show; affects nothing.

## For the human reviewers

- none
