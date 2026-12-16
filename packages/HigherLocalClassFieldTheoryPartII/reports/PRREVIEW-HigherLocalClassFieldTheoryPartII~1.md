# Review of HigherLocalClassFieldTheoryPartII (pull request #1813 at 921ff7c)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. Corestriction is taken from open-subgroup corestriction, for which `cor ∘ res = [k' : k]` and `inv_F ∘ cor = inv_L` fail on inseparable extensions; a Check of §1.4 is false for `n = 0`; Kato's group in characteristic two is already defined on main by differential forms, a presentation this README uses without stating or citing it; and the targets of §§4.1–4.4 are named by the source's lemma numbers in terms the README never defines, one of them false without its hypothesis. There are four small corrections and four format notes, none blocking. One point is left for the human reviewers (how closely Layers 3–5 run beside the one paper that proves them).

## R01 (P2) — With corestriction taken from open subgroups of `G_k`, `cor ∘ res = [k' : k]` and `inv_F ∘ cor_{L/F} = inv_L` are false for inseparable extensions.

§0.4 (line 163) defines `cor` for every finite `k'/k` "from ProfiniteCohomology §10.5 through the description of §0.3" and asserts `cor ∘ res = [k' : k]` and the projection formula with Kato's norm; §1.4 and §2.1 then use `inv_F ∘ cor_{L/F} = inv_L` and `Ψ_F ∘ N_{E/F}` for every finite extension, and the norm groups of §4.1 run over all finite extensions. ProfiniteCohomology §10.5 gives `cor ∘ res = (G : U)`, which is the separable degree. For `k = 𝔽_2(t)`, `k' = k(√t)`, `G_{k'} = G_k`, restriction is the identity on `H^1(k, ℤ/3)`, the index is 1, so `cor(res χ) = χ`, while `[k' : k]·χ = 2χ ≠ χ`. Likewise for `F = 𝔽_2((t))`, `L = F(√t)`: `inv_L ∘ res = 2·inv_F`, so with the index-one corestriction `inv_F ∘ cor = inv_L/2` on the 3-torsion of `Br`. On the `p`-part the description of §0.3 gives no corestriction at all for a purely inseparable step, since the module `W_iΩ^{q−1}_{k^sep,log}` changes with the field. Higher local fields of characteristic `p` have such extensions (case (ii) of §2.2 produces them in the residue field).

The smallest change: in §0.4 define `cor_{k'/k}` as the corestriction of §10.5 for the separable closure `k_s` of `k` in `k'`, composed with a stated map for the purely inseparable step `k'/k_s`: on the part prime to `p`, `[k' : k_s]` times the inverse of `res` (an isomorphism there); on the `p`-part, the map the sources use, with its locator. Then the three identities hold as written.

## R02 (P2) — The Check "`H^{n+2}(F) = 0` though `K_{n+2}(F) ≠ 0`" of §1.4 is false for `n = 0`.

§1.4 is stated for every `n ≥ 0` (its normalization starts at `n = 0`), and for `F = 𝔽_q` the Check (line 310) asserts `K_2(𝔽_q) ≠ 0`. Milnor `K_2` of a finite field vanishes; the pinned Tau Ceti proves it as `TauCeti.MilnorK.finiteField_vanishing` (TauCeti/FieldTheory/MilnorK/FiniteField.lean). The smallest change is to restrict the Check to `n ≥ 1` and give a locator for the non-vanishing (I did not find one in the sources I could read, so for `n ≥ 2` this is also a question), or to keep only the vanishing of `H^{n+2}(F)`.

## R03 (P2) — Kato's group in characteristic two is already defined on main, by the differential presentation that this README uses without stating it.

QuadraticFormInvariantsPartII §3.1 (on main) defines Kato's group `H₂ⁿ(F) = Ω^{n−1}_F/(dΩ^{n−2}_F + ℘Ω^{n−1}_F)` for `char F = 2`, with `℘(a·dlog b) = (a² − a)·dlog b`. This roadmap claims Kato's groups "for every field" and defines `H^q_p(k)` by the Witt presentation, so for `p = 2` the object has two owners and no stated comparison. The same presentation is used here unnamed: `δ : Ω^{r−1}_K → H^r_p(K)`, "the canonical projection" (§1.5, line 323, and every pairing formula after it); the source `Ω^{d−1}_k/((F − 1)Ω^{d−1}_k + dΩ^{d−2}_k)` of the surjection in §2.2; and the vanishing "since then `Ω^{q−1}_k = 0`" in §0.4. With the definition of §0.1 a projection from `Ω^{q−1}_k` exists only through the isomorphism `[w, b_1, …, b_{q−1}] ↦ w·dlog b_1 ∧ ⋯ ∧ dlog b_{q−1}`, which no section states (in Kato 2000, Definition 14, it is a projection because the group is defined as a cokernel on forms).

The smallest change: add to §0.3 the target `H^q_p(k) ≅ Ω^{q−1}_k/((F − 1)Ω^{q−1}_k + dΩ^{q−2}_k)` with that formula, name `δ` there, and say that for `p = 2` this is the group of QuadraticFormInvariantsPartII §3.1 with the same `℘`; list that section under the supplier contracts and in the scope.

## R04 (P2) — The targets of §§4.1–4.4 are given by the source's lemma numbers in terms the README never defines, and the one that is paraphrased is false without its hypothesis.

An implementer cannot state these targets from the README. §4.1 defines `N_q(w, R)` and `L_q(w, R)` as "the subgroups of `Γ_q(R)` defined by the trees of Definition 6" and lists "the admissible collections of Definition 8"; §4.2 states Lemma 11, Proposition 5, Proposition 1 and its Corollary in terms of `N_{1,K}`, `N_{q,K}`, `L_{q,K}` and the conditions `(N^r_q, K)`, none of which is defined (the last carries the clause `[k : k^p] ≤ p^{q+r}`, which changes what the Corollary says); §4.4 lists "standard elements", "the groups `G_{i,q}`" and "Lemmas 15–20". Where §4.4 does paraphrase, "Lemma 14 (after an extension of degree prime to `p`, a ramified class becomes standard)" (line 633), the source assumes `[k : k^p] = p^{r−1}` (Kato2000 line 707, p. 184). Without it the sentence fails: for `r = 1`, `K = 𝔽_p(u)((t))` and `χ` the character of `y^p − y = u t^{−p}`, the residue extension is `k(u^{1/p})`, purely inseparable, and stays so after any extension of degree prime to `p`, while a standard class with `r = 1` must be totally ramified.

The smallest change: state each of these as mathematics in the README's own words (the tree condition defining `N_q(w, R)` and `L_q(w, R)`, the categories `N_{q,k}`, `N_{q,K}`, `L_{q,K}`, the condition `(N^r_q, k)`, a standard class), give Lemma 14 its hypothesis, and keep the lemma numbers as locators. Lemmas 15–20 are steps of a proof route and can be a sentence naming the route.

## C01 — The module docstring and the description say Milnor K-groups have no declaration at the pins; the pinned Tau Ceti has them.

`Suggested.lean` (docstring, lines 20–23) and the description ("Galois cohomology of `ℤ/m(j)` and Milnor K-groups have no carrier at the pins") give this as the reason the isomorphism theorem is not stated. At the pin, `TauCeti.MilnorK` (TauCeti/RingTheory/MilnorK/Basic.lean) is the graded ring, with `MilnorK.degree`, symbols, residues and the Bass–Tate sequence. What is missing for the reciprocity statements is Kato's norm `N_{L/F}` and the groups `H^q` away from `p`. Say that instead, in both places.

## C02 — Two citations point at a section that does not hold what is used.

§2.1 (line 365) and the supplier contracts take "the degree map `v_F`" from HigherLocalClassFieldTheory §0.3; that section is the rank-`n` valuation `𝐯 : Fˣ → ℤⁿ`, and the degree map `K_n(F) → ℤ` is in that roadmap's Conventions and §2.2. §2.3 (line 407) takes `U^0/U^1 = K_n(k) ⊕ K_{n−1}(k)` from §1.1, which is the statement modulo `p`; the index count for `ℓ ≠ p` needs it integrally or modulo `ℓ`, which is K2SymbolsBrauer §9.11 (specialisation and residue) with §9.17.

## C03 — In §1.2 the definition of `i_K^k` on the `p`-part in equal characteristic reads "the same", that is, inflation.

Inflation along `G_K → G_k` does not act on the presentation `W_i(k) ⊗ (kˣ)^{⊗(q−1)}/J`. What is meant is `[w, b_1, …] ↦ [w̃, b̃_1, …]` for lifts `w̃ ∈ W_i(𝒪_K)`, `b̃_j ∈ 𝒪_Kˣ`; independence of the lifts is then part of the first target, as in mixed characteristic.

## C04 — The Layer 3 example on `K_2(𝔽_q((t)))` points at norm groups that Layer 4 does not define.

"those of `K_2(F)` are `mK_2(F)` and the norm groups (Layer 4)": for `n = 1` and `q = 2` the norm groups of §4.5 would need `r = 0`, which it excludes. By §5.3 with `r = 0`, the open subgroups of finite index are exactly the `mK_2(F)`, `m ∣ q − 1`; saying that would make the example checkable.

## N01 — `IsKatoOpen` and `IsKatoContinuous` (§3.4, "`Lean`:") are in code font and declared nowhere; say they are proposed names.

## N02 — `Suggested.lean` imports all of Mathlib and the `Suggested` module of HigherLocalClassFieldTheory (for `IsHigherLocalField`), so the last statement is tested against another roadmap's file and not against the pins alone; the project's form asks for the Mathlib and `TauCeti.*` modules the file needs.

## N03 — `katoHp_zero_equiv` and `katoHp_top_equiv` conclude `Nonempty (… ≃+ …)`, so neither fixes the map (the Artin–Schreier–Witt map; the residue normalization). Name them `nonempty_…`, or state the map.

## N04 — The `*Needs:*` line of §0.4 omits KTheoryFiniteLocalFields §3.0a, which the torsion statement away from `p` uses (injectivity of `H^q(k, ℤ/m(q − 1)) → H^q(k, ℚ/ℤ(q − 1))` needs the norm residue isomorphism in degree `q − 1`).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 Definition | `k = 𝔽_q`, `q = 1, 2`; `i = 0`; `q = 0` | `H^1_p = 𝔽_q/(F−1) ≅ ℤ/p`; `𝔽_q ⊗ 𝔽_qˣ = 0`; `W_0 = 0`; `H^0_{p^i} = 0` matches Kato2000 Def. 9 (`C^r = 0`, `r < 0`) | sound; presentation is Kurihara §5.1 | none |
| 0.2 Products | `w ∈ W_1`, `a ∈ kˣ`; `a ∈ mK_r` | `[w, a]` is the cyclic algebra class; `{w, ma'} = m{w, a'} = 0` | sound (Kato2000 §4.2) | none |
| 0.3 Low degrees, logarithmic description | `char p`, `p^i`-power map on `(k^sep)ˣ`; `k = 𝔽_q((t))`, `χ` unramified | map injective, so `H^1(k^sepˣ/p^i) = Br[p^i]`; `inv{χ, t} = χ(Frob)` = ClassFieldTheory §5.1 `v(a)·χ(Frob)` | sound; differential presentation missing | R03 |
| 0.4 Functoriality, torsion, `p`-dimension | `k' = 𝔽_2(√t)/𝔽_2(t)`, `ℓ = 3`; `[k:k^p] = p^d`, `q = d + 2` | index-one `cor`: `cor res χ = χ`, claimed `2χ`; `Ω^{d+1} = 0` gives `H^{d+2}_p = 0` | `cor` identities fail for inseparable | R01, N04 |
| 1.1 Graded quotients | `char K = p`, `q = 1`; `q = d + 2` | `p ∣ m`: `k/k^p`; `p ∤ m`: `k`; all pieces below `e'` zero, top of order `p` if `μ_p ⊂ K` | sound (Kato2000 §5.1 (1)–(5)) | none |
| 1.2 Residue theorem | `K = ℚ_p`, `q = 2`; `𝔽_p((t))`, `y^p − y = 1/t` | `0 ⊕ ℚ/ℤ`; ramified character outside the image | sound (Kurihara §5.1) | C03 |
| 1.4 Invariant | `n = 0`; `𝔽_p((t₁))((t₂))`; units `u` | `K_2(𝔽_q) = 0`; `inv[1, t_1, t_2] = 1/p`, swapped `−1/p`; `{i(b), u} ∈ i(H^{n+1}(k)) = 0` | third Check false at `n = 0` | R02 |
| 1.5 Filtration | `i = 0`; `p ∣ i`; `i = e'` | `T_0 = H^r_{p,ur}(K)`; pairing `δ(dw_1∧v_2 + dw_2∧v_1)`; `ν_s(a, k)` as Kato2000 Lemma 22 | sound; `δ` unnamed | R03 |
| 2.1 Reciprocity map | `n = 2`, `{t_2, t_1}`; inseparable `E/F` | `Frob^{−1}`; functoriality needs `inv_F ∘ cor = inv_E` | sound once `cor` is fixed | R01, C02 |
| 2.2 Norms, prime degree | `ℚ_2(i)/ℚ_2`, `h = 1 + i` | `a = −1 − i`, `b = 2`, `t = 1`; `N(1 + xa) = 1 + 2(x² − x)`; `5 = N(1 + 2i)`; `Tr(𝔪_L^i) ⊆ 𝔪_K^{i+1}` iff `i < t` | sound (Kato2000 Lemma 17) | none |
| 2.3 Isomorphism theorem | `L = F(√t)` over `ℚ_2{{t}}`; `ℓ ≠ p` | `N(√t) = −t`; `K_{n+1}(k)/ℓ = 0` since `cd_ℓ k = n` | sound (Kurihara §5.2) | C02 |
| 2.4 Dimension one | pinned declarations opened | `artinMap : Kˣ →* G_K^ab`; both lemmas exist at the pin | sound | none |
| 3.2 Ring objects | compared with Kato2000 Prop. 2 (1)–(4) | hypotheses `pR = 0`, Frobenius-free of finite rank, `I^i/I^{i+1}` free: all present | sound | none |
| 3.3 Ring object of `F` | `char K_{n−1} = 0` | section `s_n : K_{n−1} → 𝒪_F` (source prints `s_{n−1}`) | sound | none |
| 4.4 Standard elements | `r = 1`, `K = 𝔽_p(u)((t))`, `y^p − y = u t^{−p}` | residue extension `k(u^{1/p})`, not standard; source assumes `[k:k^p] = p^{r−1}` | hypothesis missing; terms undefined | R04 |
| 4.5 Openness of norm groups | `n = 1`, `r = 2` | reduced norms of a division algebra: `Fˣ` | sound (Kato2000 Thm 3) | none |
| 5.2 Characters of prime order | `n = 0`, `r = 0, 1` | `H^1_p(𝔽_q) ≅ ℤ/p` = characters of `ℤ` of order `p`; `H^0_ℓ ≠ 0` iff `ℓ ∣ q − 1` = characters of `𝔽_qˣ` | sound (Kato2000 §5.1, Lemma 23) | none |
| 5.3 Duality | `r = n + 1`; `r = 0`, `char p` | `ℚ/ℤ` = finite-order characters of `ℤ`; `H^0_{p^i} = 0`, `K_{n+1}` `p`-divisible | sound (Kato2000 Thm 2, Prop. 7) | none |
| 5.4 Existence theorem | `ℚ_2{{t}}`, index 2; `ℓ ≠ p` | 8 square classes of `ℚ_2`, 7 nontrivial; `|K_n(F)/ℓ| = |H^1_ℓ(F)|` | sound (Kato2000 Thm 1) | none |
| `katoHp_zero_equiv` | `r = 0`, `i = 0` | relation families 1, 2 empty over `Fin 0`; quotient `W_i/(F − 1)`; `i = 0` both sides trivial | sound; `simp` does not close | N03 |
| `katoHp_subsingleton_of_rank_lt` | `d = 0` perfect, `r = 1` | `W_i(k)` is `p^i`-torsion and `kˣ` is `p`-divisible, so `W_i(k) ⊗ kˣ = 0`; README `q > d + 1` ⟺ `r > d` | sound; `simp`, `infer_instance` do not close | none |
| `katoHp_top_equiv` | `n = 0` | `W_i(𝔽_q)/(F − 1) ≅ ℤ/p^i` | sound; `simp` does not close | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | finite Tate twists |
| Conventions, 0.1 | SchemeAndStackFoundations §2.15 | yes | yes | heading read only |
| 0.1, 4.5 | ProfiniteCohomology Layer 10 | yes | yes | |
| 0.2, 2.3, 1.2, 1.5 | KTheoryFiniteLocalFields §3.0a | yes | yes | norm-residue comparison, transfers |
| 0.2 | ProfiniteCohomology Layer 12 | yes | yes | |
| 0.2, 1.1, 3.4 | K2SymbolsBrauer §5.4 | yes | yes | |
| 0.3, 1.2, 2.3 | FunctionFieldArithmetic §3.1 | yes (main) | yes | `aswQuotient`, `artinSchreierWitt_galois` |
| 0.3 | ProfiniteCohomology Layer 9 | yes | yes | |
| 0.3 | CrystallineCohomology §CR.4.8 | yes | yes | regular `𝔽_p`-schemes |
| 0.3, 0.4, 1.1, 1.5 | KTheoryFiniteLocalFields §3.0 | yes | yes | differential symbol, `W_νΩ_log` |
| 0.3, 1.4 | ClassFieldTheory §5.1 | yes | yes | `invMap`, `v(a)·χ(Frob)` |
| 0.4 | ProfiniteCohomology §10.5 | yes | no | `cor ∘ res = (G : U)` only: R01 |
| 0.4, 2.1, 2.2, 4.1 | K2SymbolsBrauer §10.24 | yes | yes | every finite extension |
| 0.4, 1.1, 1.5 | DerivedDeRhamCohomology §0.23 | yes | yes | |
| 1.1 | HigherLocalClassFieldTheory §2.8 | yes (this pull request) | yes | (1)–(3), (5) |
| 1.2, 4.2 | LocalFieldsRamificationPartII §2.2 | yes | yes | `D/I ≅ Gal(κˢ/κ)` |
| 1.3 | LocalFieldsRamificationPartII §1.2 | yes | yes | |
| 1.4, 3.3 | HigherLocalClassFieldTheory §0.1 | yes | yes | |
| 2.1 | HigherLocalClassFieldTheory §0.3 | yes | no | degree map is in Conventions and §2.2: C02 |
| 2.1, 2.3 | HigherLocalClassFieldTheory §0.6 | yes | yes | |
| 2.1 | K2SymbolsBrauer §10.26 | yes | yes | |
| 2.2 | HigherLocalClassFieldTheory §0.5 | yes | yes | inseparable included |
| 2.4 | ClassFieldTheory Layer 7; HigherLocalClassFieldTheory §4.7 | yes | yes | |
| 3.1 | AdicSpacesPartII §R0.19.9 | yes | yes | `Pro.mk`, `Pro.homEquiv` |
| 5.2 | K2SymbolsBrauer §9.17 | yes | yes | complete, `q` prime to `char k` |
| Conventions | ClassFieldTheory Conventions C.6; K2SymbolsBrauer §9.11 | yes | yes | arithmetic Frobenius; uniformizer last |

- Source locators checked against the text: 31 (Kato 2000: §0, Definitions 1–14, Lemmas 1–23, Propositions 1–7, Theorems 1–3; Kurihara 2000: §§5.1, 5.2).
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.invMap` (Brauer/Invariant.lean), `brauerGroupEquivBr` (Brauer/CentralSimple/Basic.lean), `artinMap`, `exists_openSubgroup_artinMap_mem_iff` (Local/ArtinMap.lean), `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer` (Local/Unramified.lean), `TauCeti.MilnorK`, `MilnorK.finiteField_vanishing`; Mathlib `CategoryTheory.Ind`, `PontryaginDual`, `Field.absoluteGaloisGroupAbelianization`.
- Cross-roadmap citations resolved: 26 rows above, 24 state what is used.
- Dependency check: `depcheck: 38 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Targeted build of the module: succeeded, `sorry` the only warning (3 declarations). `#check @name` run for all seven declarations: the four definitions lose `[CharP k p]` (their types do not mention it; the definition makes sense without it); the three theorems keep every binder. No `set_option`, no sorried data.
- One-tactic probe: `simp` and `infer_instance` close none of the three theorems.
- Headline theorems: vanishing above `n + 1` and `inv_F`; the isomorphism theorem; openness of norm groups; Kato's duality; the existence theorem. Stated: the `p`-part of the first in characteristic `p`. The others need Kato's norm, `H^q` away from `p`, or the categories `F_n`, none at the pins; the docstring's reason for Milnor K-groups is wrong (C01).
- Downstream use: existence theorem (§5.4), 6 clauses: `n`-dimensional local field → HigherLocalClassFieldTheory §0.1; finite abelian `L` in `AlgebraicClosure F` → Mathlib; `K_n(F)` → K2SymbolsBrauer §5.4 (`TauCeti.MilnorK.degree` at the pin); `N_{L/F}` → K2SymbolsBrauer §10.24; open → §3.4; bijection → §§5.3, 2.3.
- Downstream use: isomorphism theorem (§2.3), 5 clauses: `Ψ_{L/F}` → §2.1; `inv_F` → §1.4; `{χ, α}` → §0.2; `N_{L/F}` → K2SymbolsBrauer §10.24; `cor` for every finite extension → §0.4 as repaired by R01.
- Downstream use: Kato's duality (§5.3), 4 clauses: `H^r(F)` → §0.1; continuous character → §3.4; `Φ^r_F` → §5.1; `0 ≤ r ≤ n + 1` → §1.4.

Overlap check: read LocalExplicitReciprocity, QuadraticFormInvariantsPartII, K2SymbolsBrauerPartII (main) and LocalAnabelianGeometryPartII, KTheoryFiniteLocalFields (open); Kato's group `H^n_2` in characteristic two is shared with QuadraticFormInvariantsPartII §3.1, owner QuadraticFormInvariantsPartII (R03); nothing else shared.

Source independence: 9 passages compared with 2 sources (Kato 2000 Propositions 2, 4, Definitions 1, 2, 6, 14, Lemma 17, Theorem 3; Kurihara 2000 §5.1), none shared beyond standard phrases of at most 9 words; largest share Kato 2000, 25 of about 40 bracketed locators; contents compared with Kato 2000: Layers 0–2 independent; §§3.2, 3.3, 3.5, 3.6, 4.4, 5.2, 5.3 pair in order with its §§1.1, 1.2, 2, 3, 4.2, 5.1, 5.2, an order the `*Needs:*` lines force (3.6 needs 3.3 and 3.5; 4.1 needs 3.4 and 3.6; 5.1 needs 4.3 and 4.5; 5.2 needs 3.5 and 3.6); §§4.1–4.4 raised in R04. Kato 1980 and Kato 1982 were not read.

Research link: Layers 0–2 are Kato's class field theory of higher local fields (Kato 1979–1982), Layers 3–5 his existence theorem and duality (Kato 2000, Theorems 1–3); the pull request names higher-dimensional anabelian geometry of local fields as the consumer. Rests on the README's references and on Kato 2000, Kurihara 2000 as read.

## Not verifiable

- Kato 1980 (§1, §2.2, §3, p. 669) and Kato 1982 (§1, Theorem 3, Lemma 2): not read (the second is in a Springer Lecture Notes volume); checked only through what Kato 2000 and Kurihara 2000 cite from them.
- Bloch–Kato 1986 §§4–5, Graham 1972 Lemma 6, Deligne 1966, Serre *Local Fields* V §3 and XII §3: not opened; none is in the sample except as a second locator.
- `K_{n+2}(F) ≠ 0` for `n ≥ 1` (§1.4): no locator in the README, none found in the texts read.
- The definition of corestriction on the `p`-part for a purely inseparable extension (R01): it is in Kato 1980, which was not read.

Automatic checks set aside as false positives: the report of TeX syntax outside code at lines 330–331, where one code span runs over a line break and was read as two pieces of plain text.

## Source issues

- **Misprint** in Kurihara 2000 at §5.2, p. 58: the source sets `i` to the valuation of `b − 1`; it should be `v_K(b) = i`, since `b = N(a)` is not a unit; affects nothing.
- **Misprint** in Kurihara 2000 at §5.2, p. 56: the source says the invariant is defined on `H^d(K)`; it should be `H^{d+1}(K)`; affects nothing.
- **Misprint** in Kato 2000 at §1.2, p. 170: the source calls the section used for `𝒪_K/𝔪^r` `s_{n−1}`; it should be `s_n : k_{n−1} → 𝒪_{k_n}` by the indexing fixed on the same page; affects nothing.
- **Misprint** in Kato 2000 at §5.1, p. 189: the source writes the decomposition of `K_q(K)/p` with `K_q(k)/p` twice; it should be `K_q(k)/p ⊕ K_{q−1}(k)/p`; affects nothing.
- **Misprint** in Kato 2000 at Lemma 22 (1), p. 190: the source writes `T_0 = H^r_{p,ur}(k)`; it should be `H^r_{p,ur}(K)`; affects nothing.
- **Misprint** in Kato 2000 at §5.1, p. 190: the source says `H^{r+1}_p(K) ≅ H^{q+r−1}_p(k)`; it should be `H^{q+r}_p(K)`, as in Lemma 22; affects nothing.

## For the human reviewers

- **Arrangement.** Sections 3.2, 3.3, 3.5, 3.6, 4.4, 5.2, 5.3 of `TauCetiRoadmap/HigherLocalClassFieldTheoryPartII/README.md` pair in order with §§1.1, 1.2, 2, 3, 4.2, 5.1, 5.2 of Kato 2000, the only source for these results; the dependency lines force the order.
- **Not tested.** Kato 1980 and Kato 1982, cited for §§0.3, 0.4, 1.1, 1.2, 1.4, 2.2, 2.3, were not read; wording and statements were compared only with Kato 2000 and Kurihara 2000.
