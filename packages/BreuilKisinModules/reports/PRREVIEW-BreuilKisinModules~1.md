# Review of BreuilKisinModules (pull request #4056 at 5d9d6fe)

**Verdict:** accepted

**Summary.** The roadmap is ready for human approval. I found nothing blocking: every sampled locator says what the README claims, the conventions (covariance, `HT(χ_cyc) = +1`, the simple pole of `𝔖{1}`, the sign of the monodromy formula, the `log π = 0` branch) agree across the layers and with the suppliers, and every Check I recomputed holds. There are four small corrections: the pull-request description, one under-specified basis in the proof route of 5.5, a locator in 7.3 that covers more than the source states, and an imprecise vector in the Example of Layer 3. There are no format notes and nothing for a human to decide. Several of the sources contain mistakes, listed under Source issues; the README already works around the ones that matter.

## C01 — The description's validation and dependency paragraphs do not describe this head

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the build succeeds "with `sorry` as the only warning". In fact `Suggested.lean` declares nothing: its docstring explains why none of the six headline theorems can be stated at the pins, and elaboration prints no warning at all. The paragraph that begins "Dependencies (the roadmaps the README cites by name and section, …)" is followed by no list. It does not name PadicHodgeTheory, PadicPeriodRings, PadicLocalLanglandsForGL2Qp, PrismaticCohomology or PrismaticCohomologyPartII, and it does not mention the two declared supplier gaps. A text that would be right: "`Suggested.lean` states no declarations; its docstring names the headline theorems of 1.2, 2.1, 2.2, 5.4–5.5, 6.2 and 7.3 and the carriers each lacks at the pins. Suppliers, all on main: FiniteFlatGroupsAndIntegralPadicHodgeTheory, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, AInfCohomology, PadicPeriodRings, PadicHodgeTheory, PadicLocalLanglandsForGL2Qp. Declared gaps: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15 (the simple pole of the Frobenius of `𝔖{1}`) and PadicHodgeTheory §0.6 (Breuil's `Â_st` for every `K`)."

## C02 — The proof route of 5.5 needs the basis of `𝒟` to come from `D`, not an arbitrary `S_{K₀}`-basis

In the proof route of 5.5 (line 947), `s(y)` is "written in an `S_{K₀}`-basis of `𝒟`". The second half of the argument then says that `Σ_{i≥1} γ_i(−t) s(N^i y)` has "coefficients in `K₀⟦t⟧`". That holds only when the basis is a `K₀`-basis of `1 ⊗ D ⊂ 𝒟(D)`, which is `s(D)` by 3.3 (d). In the basis `1 ⊗ e_j` coming from `𝔐`, which is where the first half naturally lands, the coefficients of `s(N^i y)` are in `S_{K₀}`, and the comparison with `u·R_{K₀}` through 4.4 (c) no longer applies. The first half survives a change of basis by a matrix `P` over `S_{K₀}`, because `P^{−1}(φ(X_τ) − 1)τ(P) + P^{−1}(τ(P) − P)` has entries in `u·R_{K₀}`. The smallest repair is to say "written in a `K₀`-basis of `D`, which is an `S_{K₀}`-basis of `𝒟` through `ι_S`".

## C03 — Du–Liu §5 does not state 7.3 (c)

The locator of 7.3, "(Du–Liu, Theorem 5.0.18 and §5; Theorem 1.1.3 of the introduction)" (line 1116), is attached to all three clauses. Theorem 5.0.18 and the construction in §5 give the equivalence and clauses (a) and (b). Nowhere in §5 do Du and Liu compare the log crystal of a crystalline lattice with the pullback of its Bhatt–Scholze crystal. Clause (c) is proved in the roadmap's own route, from 1.4, 5.2 and the evaluations of 4.5 (b), and is true as stated. Would "(c) is proved here; Du–Liu do not state it" next to (c) suit the author? That keeps a reader from searching §5 for it.

## C04 — The Example of Layer 3 names a vector that is not in `𝔖 ⊗_{φ,𝔖} 𝔐` and drops terms

The Example (lines 576–578) says that 3.3 (c) "shows that `τ` moves the corresponding vector of `𝔖 ⊗_{φ,𝔖} 𝔐` by `−log[ε(τ)]·N`". Formula (c) gives `τ(x) − x = Σ_{i≥1} γ_i(−t) N^i(x)`, and the higher terms do not vanish on `𝔖 ⊗_{φ,𝔖} 𝔐`. For instance `x = u ⊗ 1` (already for `T = ℤ_p`) has `N^i(x) = (−1)^i x`, so `τ(x) − x = ([ε] − 1)x`, not `t·x`. The statement holds for the vector `s(y₁)` of 3.3 (d), which has `N²s(y₁) = 0` and `(τ − 1)s(y₁) = −t·s(y₀)`. That vector is a section vector of `𝒟`, not in general an element of `𝔖 ⊗_{φ,𝔖} 𝔐`. Repair: "3.3 (a) and (d) show that `τ` moves `s(y₁)` by `−t·s(y₀)`".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions: `𝔖{1}` has a simple pole | `ℤ_p(1)` over `A_inf` via `ι₁` | `φ(μ^{−1}⊗ε) = φ(μ)^{−1}⊗ε = ξ̃^{−1}(μ^{−1}⊗ε)`; BMS Cor. 4.33 agrees; §R07.4.15 on main says `c_E E φ(x)` (declared gap) | holds |
| Conventions: Kummer cocycle | `g, h ∈ G_K` | `ε(gh) = g(ε(h))ε(g) = ε^{χ(g)c(h)+c(g)}`; zero exactly on `G_∞` | holds |
| 1.1 Check (`u𝔖`) | `T = ℤ_p` | cokernel `u𝔖/u^p𝔖 ≅ 𝔖/u^{p−1}`; `E ≡ E(0) ∈ pW^×` mod `u`, so no `E^n` kills it | holds |
| 1.2 orders (sampled; headline) | `V = 0`; `ℤ_p(1)⊕ℤ_p(−1)`; `ℤ_p(2)`; Tate curve | `(0,0)`; `(1,1)`; `(0,2)`; `(0,1)`; formula `max(0,−w_min), max(0,w_max)` matches each; twist route `E^{a+b}𝔑 ⊆ φ(𝔑)` gives both bounds | holds |
| 1.2 optimality | Kisin Lemma 1.2.2 | jumps of `D_st(V(−b))` are `b − w`; largest `b − w_min = a + b` when `w_min = −a` | holds |
| 1.3 (b)–(c) (sampled) | `ℤ_p(−1)`, `h = 1`; `ℤ_p`, `h = 0`; `ℤ_p(1)` | `M₀ = φ^{−1}(μ)(A_inf⊗T)`, `θ(φ^{−1}μ) = ζ_p − 1` non-unit; equalities; `M₀ ⊄ A_inf⊗T` | holds |
| 1.3 duality step | `𝔐(T^∨(−h))` | `φ^{−1}(μ)^h M₀^∨ ⊆ L^∨ ⟺ φ^{−1}(μ)^h L ⊆ M₀` for finite free lattices | holds |
| 2.1 (a)–(b) (headline) | four Checks | `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐` impossible (`E(0) ≠ 0`); `1, [π♭]^{1/p}` independent over `𝔖`; `(1+x)^{p−1}` has an `x^1` term; `x ∈ W(k)` contradicts `φ^f x = a^f x` | holds |
| 2.1 intersection | `𝒪_ℰ ∩ A_inf` | mod `p`: `k((u)) ∩ 𝒪_{C♭} = k⟦u⟧` since `v(π♭) > 0`; lift by `p`-torsion-freeness of `W(C♭)/A_inf` | holds |
| 2.2 (a)–(c) (sampled; headline) | `ℤ_p(1)`, `ℤ_p(−1)` | `v(φ^n μ) = 1` for all `n`; `(μφ^{−1}μ)^{−1}`: `v = 1` at `n=0`, `2` at `n=1`; `φ^{−1}(μ)⊗ε^∨ ∉ ξB⁺_dR` | holds |
| 2.2 (b) | dual lattice | `Ξ` is the `B⁺_dR`-dual of `D_dR(V^∨)⊗B⁺_dR` and `D_dR(V^∨) = Hom_{G_K}(V, B_dR)` | holds |
| 3.1 (sampled) | `D = K₀e`, jump 1; the object `S_{K₀}` with every `Fil^i = 𝒟` | `Fil^i𝒟 = Fil^{i−1}S·e`; second object meets every axiom, `f_π(Fil^i) = K ≠ 0` for all `i` | holds; recovery `exp(ℓN_D)v` with `N(ℓ) = −1` checked |
| 3.2 (c) (sampled) | `ℤ_p(−1)`, `h = 2`; `ℤ_p⊕ℤ_p(−1)`, `h = 1` | `α = c_E E(1⊗e)`; `f = Σ p^{⌊m/2⌋}E^{p^m}/(p^m)!` has `f/E` coefficient `p^{⌊m/2⌋−m}` at `j = p^m − 1`, unbounded | holds |
| 3.2 branch Check | `K = ℚ_p`, `π = p(1+p)`, `T_π(−1)` | `y₁ = f₀⊗log[π♭] − f₁⊗t` is `G_K`-fixed; other branch shifts by `log(1+p) ≠ 0`; `φ = p` eigenline forced | holds |
| 3.3 (a) sign (touched by C04) | `y` with `N²y = 0`; `T = ℤ_p`, `x = u⊗1` | `g(y − ℓN y)` has `i = 1` term `−log[ε(g)]N y`; `τ(x) − x = ([ε]−1)x ≠ t·x` | (a) holds; Example imprecise |
| 4.4 (sampled) | `μ = exp(t) − 1` | `v_p(p^q q!/n!) = (q − s(q) − r + s(n))/(p−1) ≥ 0` and tends to `∞`; `t ∉ A_inf` | holds |
| 4.4 (d) | `φ(w)` | `η^{−1}μΣ_{i=1}^p ((p choose i)/p)μ^{i−1}`; `i = p` term `(p−1)!γ_p(μ)`; Du–Liu Lemma 3.3.1 (4) the same | holds |
| 4.3 (d) | Taylor expansion | `g(E)/E = 1 + Σ_{i≥1}(E^{(i)}/i!)u^i(...)^{i−1}·w·ℤ_p⟦μ⟧` | holds |
| 4.5 (b) (sampled) | Du–Liu diagram (14) vs Remark 2.4.2 | (14): `i₁ ↦ ι_γ`, `i₂ ↦ ι`; Remark 2.4.2 puts `u ↦ [π♭]` first; inverse-linearisation reading consistent | holds |
| 4.7 (a) (sampled) | `M₂ = {m+n ≥ 0}` | generated by `(1,0),(0,1),(±1,∓1)`; `(1,−1) ↦ u/v = (1+𝔶)^{−1}` as in Du–Liu Lemma 5.0.13 | holds |
| 5.1 Check (sampled) | `K = ℚ_p(ζ_p)`, `π = ζ_p − 1`, `T = 𝒪_{K₁}` | (1), (2) hold; `Gal(K₁/K)` acts nontrivially on `W(k)⊗T`; semistable only over `K₁` (Liu 2010 Thm 4.2.2, `m = 1`) | holds |
| 5.2 coordinate bound | `E^{−h}Fil^hS` | `E^{j−h}/j! = (E/p)^{j−h}p^{j−h}/j!`, `v_p ≥ −h` since `v_p(j!) ≤ j − 1` | holds |
| 5.3 Check (sign) | `N(e₁) = e₀` | `exp(−tN)`: `τ(e₁ + ℓe₀) = e₁ + ℓe₀`; with `+tN`: `e₁ + (ℓ + 2t)e₀` | holds |
| 5.4 (sampled; headline) | `T_π` vs `ℤ_p(1)⊕ℤ_p`; rank 0 | same `𝔐 = 𝔖{1}⊕𝔖`; decomposition canonical since `ℤ_p(±1)^{G_∞} = 0`; `τ` preserves it only for the split lattice | holds |
| 5.5 (sampled; headline; touched by C02) | `T_π(−1)`; crystalline `T` | `t`-coefficient of `(τ−1)s(y₁)` is `−s(y₀) ≠ 0`; `N = 0` gives `τ s(y) = s(y)`; basis must come from `D` | holds; route needs C02 |
| 6.1 Checks (sampled) | roots change; Teichmüller ratio; `ℚ_p`, `π = p(1+p)`, `π′ = p` | `log[ν] = −at`; `log[ν] = 0`, `S_π = S_{π′}`; `θ` gives `1+p = [ν̄]`, impossible; `H¹(Gal(F/ℚ_p), μ_p) = 0` | holds |
| 6.2 (sampled; headline) | `ℤ_p(1)` | both sides `μ^{−1}(A_inf⊗ℤ_p(1))`; Liu 2018 Thm 2.2.1 via `ι̂ = ι₁` | holds |
| 6.3 change of uniformiser | `ι_{π′}(log[π♭])` | `= ι_π(log[π♭]) + log(π/π′)`, so identification for `π′` is `π`'s composed with `exp(log(π/π′)N)` | holds |
| 7.2 (sampled) | unit; diagonal `A^{(2)}_st → 𝔖` | `(𝔖, φ, id)`; diagonal respects `φ(𝔶) = (1+𝔶)^p − 1`, `Ew = 𝔶`; cocycle gives identity | holds |
| 7.3 (sampled; headline; touched by C03) | `T_π`; ramified finite-order character | log crystal not a pullback (§7.22, (c)); character not semistable, no crystal | holds; (c) not in Du–Liu |

- Downstream use: 2.1 (a) as used by CrystallineRepresentationsAndKisinModules (plan consumers), 6 clauses: finite-`E`-height lattice → 1.1; `W(C♭) ⊗ T` with `G_∞` → PrismaticCohomologyPartIII §7.8 (5), §7.12 (4); `ι₀, ι₁` → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16; `𝔐_ι(T)` → 1.3; `A_inf`-span → Mathlib `Submodule.span`; conclusion → 2.1.
- Downstream use: 5.4, 7 clauses: Breuil–Kisin module → PrismaticCohomologyPartIII §7.4; `A^{(2)}_st` → 4.2; `Ĝ, H_K, τ` → Conventions; `I₊` → 4.3 (c); `Ĝ` preserving `M̂[1/E]` → 4.3 (d); semistable predicate → PadicPeriodRings §4.3; `T̂` → 5.1 with `ι_st` of 4.3.
- Downstream use: 7.3, 7 clauses: site → 4.6 on PrismaticCohomologyPartIV §§8.7, 8.20; crystals → 7.1; `O_Δ{n}` → PrismaticCohomologyPartIII §7.5; evaluation → 7.2; descent datum at `τ` → 4.7 (d); `(φ, Ĝ)`-module of `T` → 5.4; crystalline pullback → PrismaticCohomologyPartIII §7.22.
- Source locators checked against the text: about 110, in DuLiu2026 (about 50), Liu2010 (15), Liu2008 (12), Liu2018 (10), BMS2018 (9), Kisin2006 (6), Gao2023 (6), BhattScholze2023 (2), Breuil1998 (1).
- Library declarations opened at the pin: Mathlib `PreTilt` (`RingTheory/Perfection.lean`), `WittVector.fontaineTheta` (`RingTheory/Perfectoid/FontaineTheta.lean`), `BDeRhamPlus` and `BDeRham` (`RingTheory/Perfectoid/BDeRham.lean`), `WittVector.teichmuller`, `WittVector.frobenius`, `Polynomial.IsEisensteinAt`. The pinned Mathlib and Tau Ceti have no δ-rings, prisms, crystalline or semistable predicate, Galois action on `PreTilt` or Breuil–Kisin modules, so the Lean docstring's claims hold.
- Cross-roadmap citations resolved on main: about 60 (FiniteFlatGroupsAndIntegralPadicHodgeTheory 18 sections, PrismaticCohomologyPartIII 14, PrismaticCohomologyPartIV 5, AInfCohomology 5, PadicPeriodRings 5, PadicHodgeTheory 4, PrismaticCohomology 3, PrismaticCohomologyPartII 1, PadicLocalLanglandsForGL2Qp 1, consumers 5). Both declared gaps carry the same slug in the plan and the README, name a supplier, and ask for nothing already provided.
- Automatic checks: all scanners zero; dependency check `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declarations, so the `#check` comparison and the one-tactic probe have nothing to test.
- Overlap check: read CrystallineRepresentationsAndKisinModules, SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, RationalAnalyticPrismatization, PadicComparisonForFunctorCohomology (open revisions), PrismaticCohomologyPartIII, CohomologyComparisons, PrismaticCohomologyPartIV (main). Nothing is shared. The crystalline equivalence and the uniformiser dependence over `A_inf` are owned by PrismaticCohomologyPartIII and are cited. Log prisms and the log sites are owned by PrismaticCohomologyPartIV and are cited. Identifying `N(L)` with `𝔐₀(L)` is left to CrystallineRepresentationsAndKisinModules. No open revision drops an id this README cites.

Source independence: 23 passages compared (the 15 sampled locators, plus 5.1 against Du–Liu Def. 3.3.2, 4.6 against Def. 5.0.6, 3.1 against Liu 2008 §2.2, 6.1 against Liu 2018 §2.2, 2.2's route against BMS Remark 4.29, 4.4 against Liu 2010 §2.2, the Galois-tower convention against Du–Liu §3.2, and the Lean docstring) with 9 sources; nothing shared beyond definitions the mathematics forces. Largest share DuLiu2026, about 59 of 162 locators. Contents compared with DuLiu2026 (§§2–5): independent. Layers 4, 5 and 7 draw on its §§2, 3 and 5, but each mixes in Liu 2010 or other sources, its §4 has no counterpart, and the order is forced by the *Needs:* lines of 5.2 (on 4.1–4.3, 4.5, 4.7) and of 7.1–7.3 (on 4.6, 4.7, 5.2–5.4).

Research link: Layers 5 and 7 are Liu's classification of semistable lattices by `(φ, Ĝ)`-modules (Liu 2010) in Du–Liu's prismatic form, and Du–Liu's (2026) log-prismatic F-crystal equivalence, the semistable analogue of Bhatt–Scholze (2023). Layer 6 is Liu's (2018) independence of the uniformiser. This rests on the README Summary and DuLiu2026 §1.

## Not verifiable

- Breuil1997 (§6, Proposition 6.2.1.1, cited in 3.1): recorded as uncertified (paywalled), so it was not opened. Liu 2018's proof of Lemma 3.1.1 cites the same proposition for the same statement.
- Liu2007 (Lemmas 7.1.2, 7.1.3, 7.3.1, cited through Liu 2010): recorded as uncertified, so it was not opened. Liu 2010 Remark 2.2.2 and §3.1 cite them as the README says.
- Published (journal) versions of DuLiu2026, Liu2018 and BMS2018 were not opened. Locators were checked against the arXiv versions the References name, and against the author's versions of Liu2008, Liu2010 and Kisin2006.

## Source issues

- **Misprint** in DuLiu2026 at Theorem 1.1.2, p. 3: the source says the theorem is Theorem 5.0.18; it should be Theorem 3.3.3 with Corollary 3.3.4 (5.0.18 is the logarithmic F-crystal theorem); affects nothing.
- **Misprint** in DuLiu2026 at §2.4, p. 17: the source says the image of `z = (y−x)/E` is `(u−v)/E` with `u − v = u(ε−1)`; it should be `v − u` in both places; affects nothing.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1, p. 20: the source says `(e*)B` is an `S[1/p]`-basis of `Fil^h D`; it should say coordinates on `(e*)B` lie in `E^{−h}Fil^h S[1/p]` (for `ℤ_p ⊕ ℤ_p(−1)`, `Fil¹S[1/p] ≠ E·S[1/p]`); affects the proof.
- **Error** in Liu2018 at Remark 2.2.2 (1), p. 5: the source says roots can be chosen with `[π♭] = [ν̄][π′♭]` whenever `π/π′ ∈ W(k)^×`; it should require `π/π′` Teichmüller (applying `θ` forces it; `K = ℚ_p`, `π = p(1+p)`, `π′ = p` fails); affects nothing.
- **Misprint** in Liu2018 at §2.2, p. 5: the source says `π′ = νπ`, while the proof of Lemma 3.1.1 (p. 9) uses `π = νπ′`; one orientation should be used throughout; affects nothing.
- **Misprint** in Liu2018 at the References, p. 21: the source lists [Bre97a] and [Bre97b] as separate items; they are the same Math. Ann. 307 paper and should be one entry; affects nothing.
- **Error** in Liu2008 at Theorem 2.2.1, p. 6: the source says `D ↦ S ⊗ D` is an equivalence onto the category of §2.2 as defined; it should be onto the objects with `f_π(Fil^i) = 0` for large `i` and the inductive filtration (`S_{K₀}` with every `Fil^i` equal to it is excluded); affects a stated result.
- **Error** in Liu2018 at §2.3, pp. 6–7: the source says positive filtered `(φ, N)`-modules and Breuil modules as defined there are equivalent; it should restrict to the same essential image as above; affects a stated result.
- **Misprint** in BMS2018 at Example 4.2, p. 31: the source says `φ_{𝔖{1}}(x) = uEφ(x)`; it should be `uE^{−1}φ(x)`, as the map `Eφ_{𝔖{1}}` constructed there and Corollary 4.33 show; affects nothing.

## For the human reviewers

- none
