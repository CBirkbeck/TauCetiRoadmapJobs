# Review of HigherLocalClassFieldTheoryFesenko (pull request #1813 at 4936ba9)
**Verdict:** accepted

**Summary.** Accepted: no finding. The statements of the fifteen sampled sections and of the headline theorems agree with the sources at their locators (Zhukov §1, Fesenko §§6, 7, 10 and Vostokov §8 of *Invitation to higher local fields*, Fesenko 2001, Fesenko–Vostokov), every computed Check came out as written, and every supplier section cited exists and states what is used. There are five small corrections and three format notes, none blocking. One question is left for the human reviewers: this roadmap and HigherLocalClassFieldTheoryKato each construct a reciprocity map `Ψ_F` for the same fields, and both say that their comparison is in no roadmap.

## C01 — In the first Check of 2.1, `1 + 𝓂_{K_n}` reads in the roadmap's own notation as `V_F`, which is not uniquely divisible when `char K_{n−1} = 0`

The Check (lines 202–203) says that for `char K_{n−1} = 0` "the uniquely divisible group `1 + 𝓂_{K_n}` lies in `Λ_1`". HigherLocalClassFieldTheoryFoundations §0.3 defines `𝓂_F = {𝐯 > 0}` for the rank-`n` valuation, and `K_n = F`, so a reader takes `1 + 𝓂_{K_n}` to be `V_F`. For `F = ℚ_p((X))` that group contains `1 + p`, which is not a `p`-th power in `F` for odd `p` (`ℚ_p` is algebraically closed in `ℚ_p((X))`, and `p`-th powers of principal units of `ℤ_p` are `≡ 1 mod p²`). The source means the maximal ideal of the discrete valuation ring of `F` [Fesenko 2000a, §6.3, p. 64], here `Xℚ_p[[X]]`, for which the statement is true.

Write the group as `1 + t_n𝒪[F]`, the principal units of the discrete valuation of `F`.

## C02 — The dimension-one Hilbert symbol of the Conventions is the transpose of the symbol that ClassicalArithmeticCompletion §1.14 defines

The Conventions (lines 83–86) fix `(a, α)_l = Ψ_F(α)(a^{1/l})/a^{1/l}`, the Kummer entry first, and say that in dimension one this is the Hilbert symbol of Serre, which is right. ClassicalArithmeticCompletion §1.14, on main, owns the degree-`n` norm-residue symbol of a nonarchimedean local field and pins the other orientation, `(a, b)_{F,n} = Art_F(a)(β)/β` with `β^n = b`. A reader who matches 5.1 or 5.3 in dimension one against that section gets the inverse value: `(u, π)_ℓ = ū^{(q−1)/ℓ}` here is `(π, u)_{F,ℓ}` there.

Add a clause to the convention: "it is the transpose of the symbol of ClassicalArithmeticCompletion §1.14, `(a, α)_l = (α, a)_{F,l}`".

## C03 — Three `*Needs:*` lines omit a section that the statement or its route uses

- 5.4 (line 892) uses 3.1 in its first case ("`N` is the norm group of `F_ℓ` (3.1)"); the line lists 2.3, 2.9, 4.4 and 5.1–5.3.
- 3.1 (line 567) takes (A3b) for `p`-extensions from [Fesenko 2000b, §7.5], whose proof dualises the sequence of `W(F)/℘` under the Artin–Schreier–Witt pairing; that is the pairing of 2.5 with the nondegeneracy that the basis of 2.7 gives. The line lists 2.2, 2.3, 2.9 and Foundations §0.6.
- 2.5 (line 325) asserts that for `n = 1` the pairing is the residue formula of FunctionFieldArithmetic §4.3; the line lists FunctionFieldArithmetic §3.1 only.

None creates a cycle (2.5 and 2.7 need nothing from Layer 3). Add §3.1 to 5.4, §2.5 and §2.7 to 3.1, and FunctionFieldArithmetic §4.3 to 2.5, or move the dimension-one sentence of 2.5 to 5.2, which already lists §4.3.

## C04 — `metadata.toml` lacks `core = true`

The folder's `metadata.toml` holds only `topic = "math.NT"`. The repository's README on main ("Filing a roadmap") gives a number theory roadmap the line `core = true` after its topic, and ClassFieldTheory's `metadata.toml` on main has it. Without the key the roadmap is passed over by workers that choose among core roadmaps. Add the line.

## C05 — The module docstring of `Suggested.lean` says the file states headline theorems, but its one declaration is the dimension-one case of 2.4

The docstring says "This file states some of the roadmap's headline theorems against the pinned APIs". The only declaration, `iInf_openSubgroup_finiteIndex_units_eq_bot`, is the case `n = 1` of separation, which the README has as the first Check of 2.4; none of the headlines of the Summary (reciprocity, existence, injectivity for `n ≥ 2`) is stated, and the docstring's second and third paragraphs say why. The statement itself is true and is not closed by `simp`, `rfl`, `aesop` or `exact?` at the pins.

Replace that sentence by one that says the file states a dimension-one sanity case of 2.4 and that no headline is statable at the pins, for the reasons the docstring already gives.

## N01 — In 1.2, the failure of the topological group property for `n ≥ 3` has a second locator that covers mixed characteristic

[Zhukov 2000, §1.4.2, Property (3)] states the failure for "`m ≥ 3`"; for a three-dimensional field of mixed characteristic `m = 2`. [Fesenko 2001, §2.4, (2)] states it for `n ≥ 3`, and Zhukov's proof (the product of two open subgroups of `K_{n−1}` is `K_{n−1}`) covers it. Adding the second locator would settle the case.

## N02 — In the third Check of 5.2, the value `−k` is zero when `p ∣ k`

The values on `{1 + t_2 t_1^{−k}, t_2}` are as stated; the functionals that show infinite index are those with `p ∤ k`. "for `k` prime to `p`" would say so.

## N03 — Four library names in the ClassFieldTheory contract are used in no section

`denseRange_artinMap`, `continuous_artinMap`, `classField` and `exists_openSubgroup_artinMap_mem_iff` (lines 1024–1025) exist at the pin, but 4.7 uses only §7.3 and `artinMap`. Either cite them where they are used or leave them out of the contract.

## Questions for the author

- 5.2 states that the annihilators of finite subgroups of `W_r(F)/℘` are exactly the open subgroups of finite index of `K_n^top(F)` containing `p^r K_n^top(F)`, and 5.4 uses the case `r = 1`. Which source proves the direction "every such open subgroup is an annihilator" without the existence theorem? [Fesenko 2000a, §6.4.3] and [Fesenko 2000b, §§7.2–7.3] state nondegeneracy only, and [Fesenko 2000c, §10.5] asserts the case `r = 1` without proof; Parshin 1984 could not be read. If the route is the triangular basis of 2.7, a sentence saying so in 5.2 would help, and for `r > 1` it would show that 5.2 does not rest on 5.4.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 higher topology, Check on `ℚ_p((X))` | `E' = exp(XD)(ℚ_p)`, `D ≠ 0` derivation | `e_k = exp(XD)(e_k) − D(e_k)X − ⋯`: `X`-coefficient `−D(e_k) ↛ 0` | as stated; Zhukov §1.3.1(c), §1.3.2 (1)–(6) | none |
| 1.2 topology on `Fˣ` | `n = 2` base; `n ≥ 3` | `t_2^{i+1}𝒪[F] ⊂ t_2^i O_F ⊂ t_2^i𝒪[F]`: README's base cofinal with Zhukov §1.4.1's | agrees; Remark 1 of §1.4.2 as cited | N01 |
| 1.3 saturations | `θ ∈ μ_{q−1}` in property (3) | `θ^{p^i}` runs through Frobenius conjugates, not `→ 1`; `V_F` is right (Fesenko 2001 §2.4(4)) | README's `V_F` correct; source prints `U_F` | source issue |
| 2.1 definition | one-dimensional `F`, `m = 3`; `ℚ_p((X))` | `K_3(F)` uniquely divisible, `K_3^top = 0` since `3 ≥ n + 2`; `1 + p ∈ V_F` not a `p`-th power | Checks true once the group is `1 + t_n𝒪[F]` | C01 |
| 2.2 degree map | `{t_2, t_1}`, `{θ, t_2, …}`, `{u, t_2}` | `−1`; `0`; `v_{K_1}(ū)` = residue of `dlog ū` | matches Fesenko 2000a §6.4.1 and Foundations §1.1 | none |
| 2.3 structure | `n = 2`, `m = 2`, `ℓ ∣ q − 1`; `m = n + 1` | `a(2) = 1`, `b(2) = 2`: `(ℤ/ℓ)^3`; `b(n+1) = 1`: `K_{n+1}^top ≅ 𝔽_qˣ` in char `p` (§7.1) | consistent | none |
| 2.4 separation | `n = 1`; `ℓ^r K_n^top` | `⟨π^m⟩ × U^{(k)}` open of finite index, intersection `1`; `VK_n^top ⊆ ℓ^r K_n^top` | Theorem 1 and Corollary of §6.6; Fesenko 2001 §4.6 | none |
| 2.5 Parshin's pairing | `(t_1^{−1}, {1 − t_1, t_2})`; `(t_1^{−1}t_2^{−1}, {t_1, t_2})`; triangular value; `V[a]`, `r = 2` | `−1`; `0`; `(−1)^{l−1} Tr θ_0`; `V[a] = p[a^{1/p}]`, value `p·Tr a ≠ 0` in `ℤ/p²` | all as stated; sign `(−1)^{l−1}` absent in §6.4.3(3) | source issue |
| 2.6 Vostokov's map | `{t_1, …, t_n, t_i}` | `±{…, −1, …}`, `2`-torsion, `p` odd: value `1` | Theorem 1 of §8.3 with `p > 2`, `ζ_{p^m} ∈ K`; `E(χ)` in Fesenko 2001 §3.2 | none |
| 2.7 bases mod `p` | `ℚ_2`; `ℚ_p(ζ_p)`; `n = 1, m = 2`; char `p`, `m = n + 1` | `⟨2, 3, 5⟩ = ⟨2, −1, 5⟩`, order `8`; `1 + (p−1) + 1 = p + 1 = e + 2`; one symbol; none | consistent with Fesenko–Vostokov I (6.4)–(6.5) and §7.2 Theorem 1 | none |
| 2.8 Fesenko's theorem | `ℚ_2`, `m = 2`; `l = p²` torsion | `(5, 2)_2 = (−1)^{(25−1)/8} = −1`, `(−1, −1)_2 = −1`; `px = p{ζ_{p²}}y` reduces to the prime case | Theorems 2–3 of §6.6; Fesenko 2001 §4.7 and Lemma of §4.3 | none |
| 2.9 norms | `F_d`; unit norms below, at, above `𝐫` | `v_F ∘ N = d·v_{F_d}`; `θ^p`, `θ^p − θθ_0^{p−1}`, `−θθ_0^{p−1}` | §6.8.1 Proposition, Corollary 2; Fesenko 2001 §4.8 (1)–(2) | none |
| 3.1 unramified | `θ = N θ'`; kernel of `v_F` | `θ'^{(q^d−1)/(q−1)}` onto `μ_{q−1}`; kernel `VK ⊕ (ℤ/(q−1))^n`, not `VK` | README's correction of §10.1 is right | source issue |
| 3.2 prime degree | `y^p − y = t_1^{−1}` over `𝔽_p((t₁))((t₂))` | `σt_{1,L}/t_{1,L} = 1 − t_{1,L} + ⋯`: `θ_0 = −1`, `𝐫 = (1, 0)`; `θ^p − θ = 0` on `𝔽_p`; generator `{1 − t_1, t_2}` | agrees with the Check and with 5.2 | none |
| 3.4 prime-to-`p` axioms | `⋂_{(l,p)=1} lK^top`; (A3b) for `K'_n`, `d` prime to `p` | `ℤ` and `(ℤ/(q−1))^n` die, `VK` stays; fixed points of `q`-power on `μ_{q^d−1}` are `μ_{q−1}` | §10.3.1 | none |
| 3.5 (A3c) | `d = 4`, `M = F_2` | `v_M(y) = 0 ⇒ y ∈ v_M^{−1}(2ℤ) = N_{L/M}`; `1 − σ² = (1 + σ)(1 − σ)` | induction closes | none |
| 4.1, 4.2 | `σ̃ = Frob^{1+d}` | `Σ = F_{1+d}`, `N{t} = (1 + d){t} ≡ {t}` mod `v_F^{−1}(dℤ)` | §10.1 | none |
| 4.3 Artin–Schreier trees | properties (1)–(4), Propositions 1–2, Theorem 2 | item by item against §10.4.1–10.4.2; strong tree read as `M = E(α)` | agrees | source issue |
| 4.4 finite level | `F(μ_3, t_1^{1/3})`, `q ≡ 2 mod 3` | `Gal ≅ S_3`, abelianisation of order `2`, `F(μ_3) = F_2` | index `2` | none |
| 4.5, 4.6 | `{t_2, t_1}`; `Ψ_F` on `F^pur` | `Frob^{−1}`; image in `Ẑ` is `ℤ` | §10.4 end, Theorem 3 of §10.5 | none |
| 4.7 dimension one | hypotheses of ClassFieldTheory §7.3 | uniformizer: `v_F = 1 ⇒ Frob` on `F^pur = F^ur`; norm condition from 4.5 with field norm in degree one | both hypotheses supplied | none |
| 5.1 tame pairing | `ℚ_p{{t}}`: `(u, {t, p})`, `(t, {t, p})` | `∂∂{u, t, p} = ū`, and `Frob(u^{1/ℓ})/u^{1/ℓ} = u^{(p−1)/ℓ}`; `∂{t̄, −1} = −1` | signs agree on both sides; orders `ℓ^{r(n+1)}` both | C02 |
| 5.2 Parshin's formula | `a ∈ 𝔽_q`; `(t_1^{−1}, {1 − t_1, t_2})`; `t_1^k t_2^{−1}` on `{1 + t_2t_1^{−k'}, t_2}` | `y^q = y + Tr a`: `v_F(α)·Tr a`; `−1`; `−k'·δ_{k,k'}` | as stated | N02, question |
| 5.3 Hilbert pairing | Theorem 2 and Remark of §8.3 | every open `N ⊇ p^m K^top` an orthogonal complement; agreement up to sign | README leaves the sign as a target | none |
| 5.4 existence | `ℓ ∤ q(q−1)`; induction step; `μ_p ⊄ F` | `K^top/ℓ ≅ ℤ/ℓ`; index of `N_{L/F}^{−1}(N)` is `[N_1 : N]`; `N ∘ i = [F' : F]` prime to `p` | argument closes; first case not in §10.5 | C03, source issue |
| 5.5 injectivity | chain 4.5 → 5.4 → 2.4 | kernel = `⋂` norm groups = `⋂` open of finite index = `0` | Corollary 1 of §10.5 | none |
| `iInf_openSubgroup_finiteIndex_units_eq_bot` | `ℚ_p`, `𝔽_p((t))` | `⋂_{m,k} ⟨π^m⟩U^{(k)} = 1`; in char `p`, `F^{×p}` not needed | true; binders `Field`, `ValuativeRel`, `TopologicalSpace`, `IsNonarchimedeanLocalField` all kept | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | K2SymbolsBrauer §§5.4, 9.11, 9.16 | yes | yes | last-slot residue as in §9.16 |
| Conventions | ClassFieldTheory Conventions C.6 | yes | yes | arithmetic Frobenius |
| Conventions | FunctionFieldArithmetic §4.3 | yes | yes | `[℘y, b) = Art(b)(y) − y` |
| 1.1 | HigherLocalClassFieldTheoryFoundations §§0.2–0.5 | yes | yes | canonical lifting in §0.4 |
| 1.2 | HigherLocalClassFieldTheoryFoundations §0.3 | yes | yes | decomposition of `Fˣ` |
| 2.1 | K2SymbolsBrauer §5.4 | yes | yes | |
| 2.2 | HigherLocalClassFieldTheoryFoundations §1.1 | yes | yes | |
| 2.3 | HigherLocalClassFieldTheoryFoundations §0.3 | yes | yes | |
| 2.3 | K2SymbolsBrauer §§9.11, 9.17 | yes | yes | rigidity for complete `F`, `q` prime to `char k` |
| 2.5 | HigherLocalClassFieldTheoryFoundations §0.4 | yes | yes | |
| 2.5 | FunctionFieldArithmetic §3.1 | yes | yes | `aswQuotient`; §4.3 also used, C03 |
| 2.5 | FormalLaurentPuiseux L2–L3 | yes | yes | derivative over a commutative ring; residue invariance over a field, which covers `r = 1` |
| 2.6 | HigherLocalClassFieldTheoryFoundations §§0.3–0.4 | yes | yes | |
| 2.7 | HigherLocalClassFieldTheoryFoundations §0.3 | yes | yes | |
| 2.7 | KTheoryFiniteLocalFields §3.5 | yes | yes | Moore, both characteristics |
| 2.8 | HigherLocalClassFieldTheoryFoundations §2.3 | yes | yes | `gr^m k_q(F)` for `0 < m < e'` |
| 2.8 | K2SymbolsBrauer §10.24 | yes | yes | |
| 2.8 | KTheoryFiniteLocalFields §§3.0, 3.0a, 3.5, 6.10 | yes | yes | §3.0a for `m` invertible, with transfers; §6.10 for `n ≥ 3` |
| 2.8 | ProfiniteCohomology Layers 10 and 12 | yes | yes | `cup_projection` for open `U`, discrete coefficients |
| 2.9 | HigherLocalClassFieldTheoryFoundations §§0.3, 0.5, 1.2 | yes | yes | |
| 2.9 | K2SymbolsBrauer §10.24 | yes | yes | projection formula stated there |
| 3.1 | HigherLocalClassFieldTheoryFoundations §0.6 | yes | yes | |
| 3.2 | HigherLocalClassFieldTheoryFoundations §0.3 | yes | yes | |
| 4.1 | HigherLocalClassFieldTheoryFoundations §0.6 | yes | yes | |
| 4.6 | K2SymbolsBrauer §9.11 | yes | yes | |
| 4.7 | ClassFieldTheory §7.3 | yes | yes | either characteristic |
| 5.1 | K2SymbolsBrauer §§9.11, 9.16 | yes | yes | |
| 5.2 | FunctionFieldArithmetic §§3.1, 4.3 | yes | yes | |
| 5.4 | FunctionFieldArithmetic §3.1 | yes | yes | |
| Scope | FunctionFieldArithmetic §4.2; ClassFieldTheory Layer 8 | yes | yes | `localAbelianExistence`, `injective_artinMap` carry `[CharZero K]` at the pin |

- Source locators checked against the text: 41, in Zhukov 2000 §§1.3–1.4, Fesenko 2000a §§6.1–6.8, Fesenko 2000b §§7.1–7.5, Vostokov 2000 §8.3, Fesenko 2000c §§10.1–10.5, Fesenko 2001 §§2.4, 3.1–3.2, 4.1–4.8, Fesenko–Vostokov I (6.4)–(6.5) and IV (1.5).
- Library declarations opened at the pins: `IsNonarchimedeanLocalField` (`Mathlib/NumberTheory/LocalField/Basic.lean`); `artinMap`, `denseRange_artinMap`, `continuous_artinMap` (`TauCeti/NumberTheory/ClassFieldTheory/Local/ArtinMap.lean`); `injective_artinMap`, `localAbelianExistence` (`…/LocalExistence/`); `classField`; `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer`; `kummerMap` (`TauCeti/FieldTheory/GaloisCohomology/Kummer/Basic.lean`); `MilnorK` modules; no Milnor norm found at the pin, as the docstring says.
- Cross-roadmap citations resolved: 30 rows above, all on main or in this pull request's own folders.
- Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed; elaboration of `Suggested.lean` gives the `sorry` warning only.
- Changes outside the folder: only the pull request's own folders (ClassFieldTheory, Foundations, Kato, LocalFieldsRamificationPartII, ProfiniteCohomology).
- Downstream use: reciprocity `K_n^top(F)/N_{L/F}K_n^top(L) ≅ Gal(L/F)^ab`, 5 clauses: `F` with the class field hypothesis → Foundations §0.1 and Conventions; `K_n^top` → 2.1; norm → 2.9 and K2SymbolsBrauer §10.24; the map → 4.4; `Gal(L/F)^ab` → Mathlib.
- Downstream use: existence theorem, 4 clauses: `n ≥ 2`, `p` odd in mixed characteristic → Conventions; open subgroups of finite index → 2.1; finite abelian extensions in `AlgebraicClosure F` → Mathlib `IntermediateField`; bijection → 5.4. Downstream use: `Ψ_F = artinMap` for `n = 1`, 3 clauses: `Ψ_F` → 4.5; `artinMap` → pinned Tau Ceti; the comparison → 4.7 with ClassFieldTheory §7.3 and Foundations §0.1.

Overlap check: read KTheoryFiniteLocalFields, FunctionFieldArithmetic, LocalAnabelianGeometryPartII, NormResidueIsomorphism, SeveriBrauerVarietiesAndMerkurjevSuslin, ClassicalArithmeticCompletion and HigherLocalClassFieldTheoryKato; nothing shared except the dimension-one Hilbert symbol, owned by ClassicalArithmeticCompletion §1.14 (C02), and the reciprocity map of higher local fields, which this roadmap owns on `K_n^top(F)` and HigherLocalClassFieldTheoryKato on `K_n(F)` (see the human reviewers' section).

Source independence: 41 locators and 7 further passages compared with 7 sources, none shared; largest share Fesenko 2000a, about 19 of 71 bracketed citations; contents compared with Fesenko 2000a: independent (its §6.4 pairings are split between 2.5, 2.6 and 5.1, its §6.7.2 is merged with §7.2 in 2.7, Layers 3–5 draw on §§8 and 10).

Research link: The headline theorems are the higher local class field theory of Parshin (1984), Kato (1979–1982) and Fesenko (1991–2001); Fesenko 2001 Remark 5 to §4.7 and Fesenko 2000c §10.5 state the kernel of the reciprocity map and the existence theorem as proved here. Rests on the sources read.

Scope: mainstream mathematics — *Invitation to higher local fields*, Geom. Topol. Monogr. 3 (2000), sections 1, 6, 7, 8, 10 (series, volume and pages printed on each arXiv copy); Fesenko, Algebra i Analiz 13 (2001) and St. Petersburg Math. J. 3 (1992), as the monograph's reference lists give them; no source is the pull request author's.

## Not verifiable

- Parshin 1984, Vostokov 1985, Fesenko 1991a and 1991b, Kurihara 1998: no legal copy at hand; their locators (Fesenko 1991b Theorem 3.3 and pp. 1118–1119, Fesenko 1991a Propositions 3.2–3.3 and 4.1, Fesenko 1991b Proposition 3.1) were checked only against the citing text of Fesenko 2000a §6.8 and 2000c §10.2.
- Beliaeva–Vostokov 1998: the publisher's page is on a host the sources service does not classify. The Scope section's sentence about its Correction, and "No published proof covers `p = 2`", were not checked.
- Serre, *Local Fields*, XIV, and Bloch–Kato Theorem (5.12): not opened in this review.

## Source issues

- **Error** in Fesenko 2000c at §10.1, printed p. 96: the source says the kernel of the valuation map on `K_n^top(F)` is `VK_n^top(F)`; it should be `VK_n^top(F) ⊕ (ℤ/(q−1))^n`, the symbols `{θ, t_J}` having degree `0`; affects the proof.
- **Error** in Fesenko 2000c at §10.3.2, printed p. 97: the source says all axioms hold when `μ_p ⊂ F` and all but (A3b) otherwise; its own Example, with `μ_p ⊂ F`, violates (A3b), so the two cases should be interchanged; affects nothing.
- **Misprint** in Fesenko 2000c at §10.4.1, definition of a strong Artin–Schreier tree, printed p. 98: the source says `E = M(α)` with `α^p − α ∈ M`; it should be `M = E(α)` with `α^p − α ∈ E`; affects nothing.
- **Gap** in Fesenko 2000c at §10.5, proof of the Existence Theorem, printed p. 100: the source says every open subgroup of prime index `l ≠ p` is an orthogonal complement under the tame symbol; it should treat `l ∤ q − 1` through the valuation map and `F_l`; affects the proof.
- **Misprint** in Fesenko 2000a at §6.2, Property (3), printed p. 63: the source says `α_i^{p^i} → 1` for `α_i ∈ U_F`; it should be `α_i ∈ V_F`, as in Fesenko 2001 §2.4 (4); affects nothing.
- **Misprint** in Fesenko 2000a at §6.4.3, Property (3), printed p. 66: the source says the pairing of `{1 + θt^𝐢, t_1, …, t̂_l, …, t_n}` with the dual monomial is `1`; it should be `(−1)^{l−1} Tr θ_0`; affects nothing.
- **Gap** in Fesenko 2000a at §6.4.3, printed p. 66: the source says the value is given by ghost components computed in `F`; it should compute on lifts to characteristic zero, as Fesenko 2001 §3.1 says; affects a stated result.
- **Error** in Fesenko 2000a at §6.7.2, printed p. 71: the source says the listed symbols form a topological basis of `K_n^top(F)/p`; it should add `{t_1, …, t_n}`, which the valuation map detects; affects a stated result.

## For the human reviewers

- This roadmap (lines 963–965) and HigherLocalClassFieldTheoryKato (its lines 914–921) each construct a reciprocity map named `Ψ_F` and an existence theorem for the same fields; both say the comparison is in no roadmap. Whether that is acceptable is yours to decide.
