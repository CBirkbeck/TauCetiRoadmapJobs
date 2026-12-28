# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 9e1f4db)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings. Section 2.1 asserts that a local correspondence restricts to every open subgroup, which the reason given does not prove and which the cited remark of Shimizu states only under further hypotheses; and Theorem A is a special case of the published Shimizu 2022, Cor. 5.2, chosen so that the route avoids Chenevier–Clozel, while the published theorem is left out of the plan. The proofs of Layers 0, 1, 3, 4 and of 5.1 were recomputed and hold as written. There are three small corrections and three format notes, none blocking, and one question for the maintainers (whether the roadmap may stop short of the published generality).

## R01 (P2) — In 2.1 the restriction of a local correspondence to an open subgroup does not follow from `D_𝔓(K_S/L) = D_𝔓 ∩ U`, and the cited remark of Shimizu assumes more

Section 2.1 defines a local correspondence to include "distinct primes of `T_i(K_{i,S_i})` have distinct decomposition groups", and then states, for arbitrary `T_i`, that "the restriction `σ|_{U₁}` satisfies the local correspondence between `T₁(L₁)` and `T₂(L₂)`, because `D_𝔓(K_S/L) = D_𝔓 ∩ U`" (line 431). For `σ|_{U₁}` the definition asks that `D_𝔓 ∩ U₁ ≠ D_𝔔 ∩ U₁` for `𝔓 ≠ 𝔔`, and that is not a consequence of `D_𝔓 ≠ D_𝔔`: a group acting with pairwise distinct stabilizers can have an open subgroup meeting two of them in the same subgroup (two distinct subgroups of order 2 of the Klein four-group, `U = 1`). An implementer cannot prove the sentence as it stands.

The source does not state it at this generality either. Shimizu 2022, Rem. 2.7, opens "with the notations as in Theorem 2.6" and derives the restriction from Theorem 2.6 and Ivanov 2014, Prop. 2.4, that is, under hypotheses that give distinct decomposition groups at every level (Shimizu2022 lines 693–700). Nothing later is damaged: 2.2 and 2.3 use only `σ(D_𝔓 ∩ U₁) = D_{σ_*𝔓} ∩ U₂` and the descended bijection, which do hold, and in 5.1 distinctness at each level comes from 1.1 because `S_L` satisfies `(⋄_p)` over `L`.

Smallest change: add the hypothesis to that sentence ("if moreover distinct primes of `T_i(K_{i,S_i})` have distinct decomposition groups in `U_i`, as under `(⋄_p)` by §1.1, then `σ|_{U₁}` satisfies …"), and add §1.1 to the needs of 2.1; or keep the sentence to what is proved, the descended bijection and `σ(D_𝔓(K_{1,S₁}/L₁)) = D_{σ_*𝔓}(K_{2,S₂}/L₂)`.

## R02 (P2) — Theorem A is a special case of Shimizu 2022, Cor. 5.2, and the published theorem is left out of the plan because of the input it needs

The headline is cited as "after Shimizu 2022, Thm. 5.1", and the opening says the roadmap works "without the automorphic input of Chenevier–Clozel that the published theorems with density hypotheses use". Under Theorem A's hypothesis the README's own 2.4 gives `cs(M̃_i/ℚ) ⊂~ P_{S_i}`, hence `δ_inf(P_{S_i} ∩ cs(K_i/ℚ)) ≥ 1/[M̃_i : ℚ] > 0` for both `i`, and `P_{S₁} ∩ P_{S₂}` almost contains `cs(M̃₁M̃₂/ℚ)`, of density `1/[M̃₁M̃₂ : ℚ] > 0`, so it is nonempty. Those are exactly hypotheses (a) and (b) of Shimizu 2022, Cor. 5.2 (Shimizu2022 lines 1149–1155), whose conclusion is that of Theorem A. So the headline is a proper special case of a published theorem, restricted to the sets for which fullness can be had without Chenevier–Clozel; the general statements (Thm. 5.1, Cor. 5.2) are listed under "It does not own" with "No Tau Ceti roadmap supplies that theorem; it is outside this roadmap". A roadmap states the general theorem and does not narrow a statement to the cases one route reaches; a reader of the Summary is also not told that the headline is contained in Cor. 5.2.

The route of Layers 0–1 is worth keeping: it is a second proof of the case `cs(M/K) ⊂~ S` and gives the local correspondence on all of `S`, which Shimizu's Theorem 2.6 route does not need fullness for but obtains by other means. Smallest change: state Shimizu's Theorem 5.1 and Cor. 5.2 as targets of Layer 5 with their hypotheses, and state what they need beyond Layers 2–4 as targets with locators, each in a section of its own that says where it belongs: fullness of the decomposition groups above `P_T` (Shimizu 2022, Prop. 2.2, from Chenevier–Clozel 2009, Rem. 5.3) and the local correspondence under condition `(⋆_l)` (Shimizu 2022, Prop. 2.1 and Thm. 2.6, with §1 there). Theorem A stays as it is, said to be the case of Cor. 5.2 that Layers 0–1 prove without either input; the Summary and the description then say so.

## C01 — In the proof of 4.1 the prime `(τ'w)|_{K₂}` fits the inverse of the map the statement calls `τ|_{K₂}`

The statement takes `τ|_{K₂}` to be the induced isomorphism `Γ_{τ(K₂),l} → Γ_{K₂,l}` (line 559), which on Galois groups is `g ↦ τ̃⁻¹ g τ̃`. It sends the Frobenius at a prime `𝔮` of `τ(K₂)` to the Frobenius at `τ⁻¹𝔮`, so `(τ|_{K₂}) ∘ π_{L/τ(K₂)}` sends `Frob_w` to `Frob_{(τ⁻¹w)|_{K₂}}`. The proof chooses `τ'` with `σ_{*,K₁}(w₁) = (τ'w)|_{K₂}` (line 568), which puts `Frob_w` in `ker φ_{τ'⁻¹}`, not `ker φ_{τ'}`. The statement, an existence of `τ`, is unaffected. Write `(τ'⁻¹w)|_{K₂}`, or say in one clause which conjugation "induced" means and add the two-term Check `K₁ = K₂ = ℚ(i)`, `σ` = conjugation by complex conjugation, `w` over `2 + i`.

## C02 — 1.2(ii) cites the space of primes for a field that need not be Galois

The compactness step of 1.2(ii) uses "the profinite space of primes of `M` above `w` (ArithmeticGaloisDuality §R02.7.1)" with `M = K_S^H`, and `H` is not normal in `U`. The cited section defines `T(𝓛)` for `𝓛` Galois over `K`. What is used follows from it in one step: the primes of `M` above `w` are the `H`-orbits on the primes of `K_S` above `w`, a quotient of the profinite space of §R02.7.1 for `𝓛 = K_S` by a closed subgroup. Say so, so that the needs line covers the step.

## C03 — The Summary attributes Cor. 3.6 to Ivanov without its second hypothesis

The Summary says that "when `S` is sharply `p`-stable, the maximal such subgroups … are exactly the `p`-Sylow subgroups of the decomposition groups at the primes of `S` not above `p`". Ivanov 2017, Cor. 3.6, and §1.4 here also assume `μ_p ⊆ (K_S)_𝔓` for every `𝔓` above `S`, without which a `p`-Sylow subgroup of `D_𝔓` may be procyclic, and both work only in small enough open subgroups (or under `(⋄_p)`). Add "and `μ_p` lies in the completions of `K_S` at `S`", as 1.4 has it.

## N01 — "This layer follows Ivanov 2017, §3.2" (line 268)

A roadmap does not say it follows a source; the sections of Layer 1 already carry their locators, and Lemmas 3.2–3.4 stand in §3.1 of that paper, not §3.2. Drop the sentence.

## N02 — The Lean names are not in the README

`IsOfDecompositionType`, `PrimesOver`, `AlmostSubset` and the five theorem names of `Suggested.lean` appear nowhere in the README, so a prose statement cannot be matched to its formal one. Name each at its section (0.2, 0.3, 0.4, 1.5, 5.1).

## N03 — `letI` inside the hypotheses `h₁`, `h₂`

`existsUnique_equiv_map_stabilizer` and `nonempty_ringEquiv_of_continuousMulEquiv` install `NumberField.of_module_finite` with `letI` inside a hypothesis. It is harmless here, since `NumberField` is a proposition and the elaborated type shows the instance inlined; an instance binder `[NumberField M_i]` would read more plainly.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| 0.2 structure, (i)–(v) | `u = 4`, `p = 3`; `ℤ_p × ℤ_p`; `p = 2` inversion | `v_3(3) = 1`, `q = 3`; `u^3 = 64`, `v_3(63) = 2`, `q = 9`; `[x, x^a y^b] = x^{1−u^b} ≠ 1` | holds; abelian and `p = 2` cases excluded | none |
| 0.3(a),(b) | `κ = ℚ_2`, `p = 3`; `p = ℓ` | `ω(2) = −1`, `⟨2⟩ = −2`, `m = 2`, `v_3(2² − 1) = 1`; `dim H¹ ≥ p + 1 = 4` at `p = 3` | holds; fails at `p = ℓ` as the Check says | none |
| 0.4 | `F = ℚ_p`; `[F : κ]` infinite | `2 = 1 + δ + [F : ℚ_p]` forces `δ = 0`, degree 1; free of rank 2, `H² = 0` | holds | none |
| 1.1 | `R = {w₂}`; `N = L_{S_L}^R` in `(⋄_p)` | image of `D_{𝔓₁,p}` surjects onto `Gal(L_{w₁}(p)/L_{w₁})`, infinite; `D_{𝔓₂}` maps to 1 | holds | none |
| 1.2 | `H = D_𝔓`, `S` all primes; `M` not Galois | kernel to `H²(D_𝔓)` lies in kernel to `H²(G_{L_w})` = supplier's `Ш²`; primes of `M` above `w` = `H`-orbits | holds; citation for the space is for Galois fields | C02 |
| 1.3 | `U ⊇ H` open, `𝓛 = K_S^{⟨⟨H⟩⟩_U}` | `(⋄_p)` gives both sharp-stability hypotheses of the supplier's §4.3(ii); `p^∞ ∣ [𝓛 : L_U]` is (TC) | holds | none |
| 1.4(a)–(d) | `S = cs(ℚ(i)/ℚ)`, `p = 3`, primes 5 and 13 | `⟨5⟩ = −5`, `v_3(−6) = 1`; `⟨13⟩ = 13`, `v_3(12) = 1`; both `q = 3` | holds | none |
| 1.5 | `p = 3` and `p = 5` maps on a prime above 3, above 5, above 7 | above 3 only `p = 5` defined, above 5 only `p = 3`, above 7 both, equal by 1.1; union bijective | holds | none |
| 2.1 | Klein four-group, stabilizers two subgroups of order 2, `U = 1` | stabilizers distinct in `G`: yes; in `U`: both trivial | restriction claim unsupported | R01 |
| 2.3 | `S = ∅`, `ℚ` and `ℚ(√5)` | `P_∅ = ∅`; root discriminant `√5 ≈ 2.236 < 2.565 = (π/4)·16/√24` | nonemptiness needed; holds | none |
| 2.4 | `K = ℚ`, `M = ℚ(i)` | `P_S = S`, density `1/2 = 1/[M̃ : ℚ]` | holds | none |
| 2.5 | `ℚ(i)`, `ℚ(√2)`, `T₁` all primes | `δ(T₁(K₁K₂)) = 1`, formula would give 2 | formula needs the good correspondence; holds | none |
| 3.1, 3.2, 3.3 | `ℚ`, `ℚ(√2)`, `ℚ(√−d)` | `r_l = 1, 1, 2`; `δ_l = 0` in each; `r₂: 0 → 0` no growth, `0 → 1` growth | holds | none |
| 4.1 | `K₁ = K₂ = ℚ`, `σ = 1`; direction of `τ` | `g ↦ τ̃⁻¹gτ̃` sends `Frob_𝔮` to `Frob_{τ⁻¹𝔮}`; proof writes `τ'w` | statement holds; proof off by an inverse | C01 |
| 4.2 | `ℚ`, `ℚ(√2)`, `L = ℚ(√2)` | both towers cyclotomic, equal composita, fields differ, no complex place | hypothesis needed; holds | none |
| 4.3 | `T ∋ 3`, `S'` = primes `≡ 1 mod 4` | `L = ℚ(√−3)`, primes `≡ 1 mod 12`, density `1/4`; `#Y_m/#G_m ≤ 2^{n₁ − m}` | holds | none |
| 5.1 Theorem A | hypotheses against Shimizu Cor. 5.2; `ℚ` with `cs(ℚ(i)/ℚ)` against `ℚ(i)` | (a): `cs(M̃₁M̃₂/ℚ)` of density `> 0`; (b): `≥ 1/[M̃_i : ℚ]`; degrees `1 ≠ 2` | true; a special case of Cor. 5.2 | R02 |
| 5.2 | `S` all primes, `M = K` | `K_S = K̄`; statement is the first item of NeukirchUchida §3.4 | holds | none |

Downstream use: Theorem A, 7 clauses: number fields → Mathlib; sets of primes → `HeightOneSpectrum (𝓞 K)`; `M_i/K_i` finite Galois → `IntermediateField`, `IsGalois`; `cs(M/K)` → Tau Ceti `Chebotarev.frobeniusPrimeSet … 1`; `⊂~` → StableSetsOfPrimes §0.1, restated as `AlmostSubset`; `G_{K,S}` → Tau Ceti `galoisGroupS`; conclusion → `Nonempty (K₁ ≃+* K₂)`; stated in `Suggested.lean`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DecompositionGroupsOfNumberFields §§0.3–0.4 | yes | yes | general Galois `Ω/k` |
| 0.1 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 0.1 | StableSetsOfPrimes §§3.1, 3.8 | yes | yes | `R = ∅` |
| 0.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 0.2 | ProfiniteProPGroups Layers 7 and 9 | yes | yes | `isDemushkin_marked_of_q_ne_two` at the pin |
| 0.2 | ProfiniteCohomology Layer 11 | yes | yes | |
| 0.3 | LocalFieldsRamification | yes | yes | tame quotient, wild inertia |
| 0.3 | ProfiniteProPGroups Layer 2 | yes | yes | |
| 0.4 | DecompositionGroupsOfNumberFields §§2.1–2.3 | yes | yes | §2.3 with `ℓ = p` |
| 0.4 | LocalGaloisGroups Layers 1, 2 and 4 | yes | yes | |
| 0.5 | LocalFieldsRamification | yes | yes | |
| 1.1 | StableSetsOfPrimes §§1.3–1.4, 3.1, 3.7 | yes | yes | §3.7 (A) with `R = {w₂}` |
| 1.2 | DecompositionGroupsOfNumberFields §2.1 | yes | yes | |
| 1.2 | StableSetsOfPrimes §3.7 | yes | yes | |
| 1.2 | ArithmeticGaloisDuality §R02.7.1 | yes | in one step | stated for Galois fields; C02 |
| 1.2 | ProfiniteCohomology Layer 5 | yes | yes | |
| 1.3 | StableSetsOfPrimes §4.3 | yes | yes | (ii), both stability hypotheses |
| 1.3 | ProfiniteProPGroups Layer 2 | yes | yes | |
| 1.4 | StableSetsOfPrimes §§1.4, 3.6, 3.7 | yes | yes | |
| 1.4 | ProfiniteProPGroups Layer 2 | yes | yes | |
| 1.4 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | `𝓛 = K_S` |
| 1.5 | StableSetsOfPrimes §§1.3, 1.5 | yes | yes | (iii), (iv) and Cor. 3.4(i) |
| 2.2 | DecompositionGroupsOfNumberFields §4.2 | yes | yes | |
| 2.2 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 2.4 | StableSetsOfPrimes §0.1 | yes | yes | |
| 2.5 | StableSetsOfPrimes §0.3 | yes | yes | |
| 3.1 | IntegralIwasawaTheory §§2.2, 2.7a | yes | yes | rank `r₂ + 1 + δ`, unramified outside `p` |
| 3.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 3.2 | IntegralIwasawaTheory §2.2 | yes | yes | |
| 3.3 | ProfiniteCohomology Layer 5 | yes | yes | |
| 4.1 | ArithmeticGaloisRepresentations §5.9 | yes | yes | closed sets, upper density |
| 4.3 | Chebotarev Layers 2 and 10 | yes | yes | |
| 5.1 | StableSetsOfPrimes §0.3 | yes | yes | |

- Source locators checked against the text: 27 (Shimizu 2022: Lemma 2.4, Def. 2.5, Thm. 2.6, Rem. 2.7, Prop. 2.8, Lemmas 3.1, 3.2, 3.4, Props. 3.3, 3.5, 3.6, Lemmas 4.1, 4.2, Prop. 4.3, Thm. 5.1 and proof, Cor. 5.2; Ivanov 2017: Def. 3.1, Lemmas 3.2–3.4, Thm. 3.5, Cor. 3.6, Rem. 3.11; Shimizu 2023+: Def. 2.2, Lemma 2.3, proof of Prop. 2.10; Ivanov 2014: Def. 2.1, Lemmas 2.2, 3.2, 3.9, §3.4, flagged unverified in the README and found as cited in arXiv:1309.2801v1).
- Library declarations opened at the pin: 14 (`IsDemushkin`, `demushkinRank`, `isDemushkin_marked_of_q_ne_two`, `IsProPSylow`, `exists_isProPSylow`, `maxUnramifiedOutside`, `galoisGroupS`, `Place.instMulAction`, `Subgroup.profiniteIndex`, `tameQuotientEquiv`, `isProP_wildInertiaSubgroup`, `finitePlaceEquivMaximalIdeal`, `hasDirichletDensity_frobeniusPrimeSet`, Mathlib `Ideal.sum_ramification_inertia_eq_finrank`); no stability predicate exists at the pin, so 1.3–1.4 are not statable without restating a supplier.
- Cross-roadmap citations resolved: 33 rows above, all on main.
- Dependency check: `depcheck: 167 roadmaps, 1135 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: all 8 declarations elaborate; `#check`-level types compared with the README, none lost a binder. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a copy of the file closes none of the 5 theorems.
- No file outside the folder changes; `metadata.toml` has `topic = "math.NT"`, `core = true`.
- Filed text: none found.
- Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida, LocalAnabelianGeometry and the open revisions of ProfiniteProPGroups and ArithmeticGaloisDuality; nothing shared (groups of `p`-decomposition type, `(TC)` and local correspondences for `G_{K,S}` occur in no other roadmap).

Source independence: 11 passages compared with 4 sources, none shared beyond notation; largest share Shimizu 2022, 19 of 64 locators; contents compared with Shimizu 2022: independent (Layer 2 ↔ §2 with §4, Layers 3–4 ↔ §3 split, Layer 5 ↔ §5, §1 absent, Layers 0–1 from Ivanov; the order is forced by the needs of 5.1 and 4.1).

Research link: Theorem A is a case of Shimizu (2022), Cor. 5.2, proved through Ivanov's (2017) recognition of decomposition groups for stable sets and Ivanov's (2016) realization of local extensions; it extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the README and on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022), 187–217, and Ivanov, Mosc. Math. J. 17 (2017), 371–383, and Algebra Number Theory 10 (2016); venues of the first two verified in Crossref, texts read on arXiv; the author's name matches none of the sources' authors.

## Filed text

Filed text: none found.

## Not verifiable

- [NSW] Thm. 3.9.11, Thm. 3.7.4, Prop. 3.7.6, Props. 7.5.2 and 7.5.9, Prop. 10.3.20(ii), Cor. 10.3.7, Cor. 10.3.11(i), Prop. 1.6.7: no legal copy readable; the statements were checked as mathematics, and Shimizu 2022 cites the same numbers without the sub-items "(i)", "(ii)".
- [Labute 1967] Thm. 1: the publisher's page is not in a readable class; the `p = 2` example of 0.2 was checked by computation instead (an extension of `ℤ₂` by `ℤ₂` is a duality group of dimension 2 with `G^ab = ℤ/2 × ℤ₂`).
- [Ivanov 2017], [Ivanov 2014], [Shimizu 2022] were read in their arXiv versions (1309.3046v1, 1309.2801v1, 2009.10431v4); the printed numbering and the printed proof of Thm. 3.5 were not compared.
- [Ivanov 2013] Lemma 2.13: thesis not read; 1.2 proves the statement itself.

## Source issues

- **Error** in Ivanov 2017 at the paragraph after Definition 3.1 (arXiv:1309.3046v1, p. 4): the source says every non-abelian pro-`p` Demushkin group of rank 2 is `ℤ_p ⋊ ℤ_p` with injective action, for every `p`; it should be for odd `p`, since `ℤ₂ ⋊ ℤ₂` with inversion has kernel `2ℤ₂`; affects the proof.
- **Error** in Ivanov 2014 at the paragraph after Definition 2.1 (arXiv:1309.2801v1, pp. 4–5): the source makes the same deduction of an injective action for every `p`; it should exclude `p = 2` or add faithfulness to the definition, as Shimizu 2023+, Def. 2.2, does; affects the proof.
- **Gap** in Ivanov 2017 at the proof of Theorem 3.5 (arXiv:1309.3046v1, p. 6): the source passes to an open subgroup of `H` over a larger base field and then uses the technical condition assumed for `H` in `G_{K,S}`; it should derive that condition for the smaller pair, or assume it; affects the proof.

## For the human reviewers

- Theorem A is contained in the published Shimizu 2022, Cor. 5.2 (R02); the general theorem needs Chenevier–Clozel 2009, Rem. 5.3, which no roadmap owns. Whether this roadmap may stop at the case provable without it is a maintainer's decision.
