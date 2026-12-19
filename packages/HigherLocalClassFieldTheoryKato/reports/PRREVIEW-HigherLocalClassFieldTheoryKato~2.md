# Review of HigherLocalClassFieldTheoryKato (pull request #1813 at 4936ba9)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings (P2). The exact sequence `0 → H^q_m(k) → H^q_{m,ur}(K) → H^{q−1}_m(k) → 0` and the sentence `H^r_m = H^r_{m,ur}` for `m` prime to `p` are false in degree one (`K = ℚ_3`, `m = 2`), and the README's own residue theorem contradicts them; the uniqueness clause of §3.2 lacks the condition that `θ` is the projection on points and fails for `𝔽_4` without it; and §1.1 rests on an extension of complete discrete valuation fields with prescribed residue field that no cited section provides. There are three small corrections and one format note, none blocking, one question for the author, and nothing for a human to decide beyond the usual approval.

## R01 (P2) — The unramified exact sequence, and `H^r_m = H^r_{m,ur}` for `m` prime to `p`, fail in degree one away from `p`

Three places assert it: the third target of §1.2 (line 320, "`0 → H^q_m(k) → H^q_{m,ur}(K) → H^{q−1}_m(k) → 0`", for every `m`), Lemma 11 (1) in §4.2 (line 722, "for `r ≥ 1`"), and the proof sketch of Proposition 6 in §4.4 (line 764, "for `m` prime to `p`, `H^r_m = H^r_{m,ur}`"). Take `K = ℚ_3`, `m = 2`, `q = r = 1`. Then `H^1_2(K) = Hom(G_K, ℤ/2)` has order 4, `H^1_{2,ur}(K)` is the group of unramified quadratic characters, of order 2 (the character of `ℚ_3(√3)` stays nonzero on `K_ur`), `H^1_2(𝔽_3)` has order 2 and `H^0_2(𝔽_3) = Hom_G(μ_2, ℤ/2)` has order 2. So the sequence would read `0 → ℤ/2 → ℤ/2 → ℤ/2 → 0`, and `H^1_2 ≠ H^1_{2,ur}`. The second target of §1.2 (bijectivity of `i` away from `char k`) gives the right answer, `H^1_2(K) ≅ H^1_2(k) ⊕ H^0_2(k)`, and so contradicts the third. The cause is general: for `ℓ ≠ char k`, `H^1(K_ur, ℤ/ℓ) ≠ 0` (tame characters), while `H^q(K_ur, ℤ/ℓ(q − 1)) = 0` only for `q ≥ 2`. The statements are those of [Kato 2000, Lemma 11 (1) and the first line of the proof of Proposition 6], which have the same defect.

This matters beyond the three sentences: Propositions 5 and 6 are proved through `H^r_{m,ur}` and `H^r_m/H^r_{m,ur}`, and for `r = 1` and `m` prime to `p` the quotient is not zero but `H^0_m(k)` (the tame characters), a case the route of §§4.4–4.5 then does not treat.

The smallest change: state the sequence on the `p`-part for every `q ≥ 1` and on the part prime to `p` for `q ≥ 2`; say that for `q = 1` and `m` prime to `p`, `H^1_{m,ur}(K)` is the summand `i_K^k(H^1_m(k))` of `H^1_m(K) ≅ H^1_m(k) ⊕ H^0_m(k)`; replace "`H^r_m = H^r_{m,ur}`" by "for `r ≥ 2`", and add to §4.4 (and to the step for `H^r_m/H^r_{m,ur}` of Proposition 5 in §4.5) the case of tame characters, `r = 1`, as a target with its own route (for instance through `K(π^{1/ℓ})` for varying uniformizers `π` and the `ℓ`-divisibility of `U^1Γ_q`, Lemma 8 (2)).

## R02 (P2) — The uniqueness in §3.2 is false without the condition that `θ` induces the projection `A → R` on points

§3.2 (lines 556–558) asks for a ring object `𝐀` with `j : A ≅ [e, 𝐀]` and `θ : 𝐀 → 𝐑` such that `[X, 𝐀]` is formally étale over `A` with `[X, 𝐀]/I[X, 𝐀] ≅ [X, 𝐑]`, and says "the triple is unique up to unique isomorphism". [Kato 2000, Proposition 2 (1)] has a further condition (a): `[e, θ] ∘ j` is the canonical projection `A → R`. Without it uniqueness fails: let `C` be finite sets, `𝐑 = 𝔽_4` (`p = 2`; Frobenius is bijective, so `𝐑` is free of rank one over itself), `A = 𝔽_4`, `I = 0`. Both `(𝔽_4, id, id)` and `(𝔽_4, id, Frob)` satisfy the conditions as written (`[X, 𝐀] = 𝔽_4^X` is étale over `𝔽_4` and `θ` induces an isomorphism), but an isomorphism of triples `ψ` has `[e, ψ] ∘ j = j'`, so `ψ = id`, and then `θ = θ' ∘ ψ` fails. An implementer who states the target as written cannot prove it. Add "and `[e, θ] ∘ j` is the projection `A → A/I = R`" to the conditions on `(𝐀, j, θ)`.

## R03 (P2) — §1.1 uses an extension `K'' ⊇ K` with prescribed residue field that no cited section provides

The route by which §1.1 owns (2)–(3) for residue fields other than those of higher local fields embeds `K` into "a complete discretely valued field `K'' ⊇ K` with uniformizer `π` and residue field `k''`, which exists for every extension of residue fields by Cohen's structure theory" (lines 284–286). Nothing on the `*Needs:*` line of §1.1 (HigherLocalClassFieldTheoryFoundations §§0.4–0.5, 2.1, 2.3; KTheoryFiniteLocalFields §3.0; K2SymbolsBrauer §§5.4, 10.25; DerivedDeRhamCohomology §0.23) states it, and neither Mathlib nor Tau Ceti at the pins has it; the step is a named theorem cited only in words, and the residue theorem's top degree (§1.2) and §§1.5, 4.4 stand on it. Either cite the section that gives it, or state it in §1.1 as a target: for a complete discrete valuation field `K` of mixed characteristic with residue field `k` and a field extension `k''/k`, there is a complete discrete valuation field `K'' ⊇ K` with `e(K''|K) = 1` and residue field `k''`. CrystallineCohomology §CR.5:log-algebra.8 states the existence of a Cohen ring `C(k)` with `C(k) → 𝒪_K`; what is still needed is a local map `C(k) → C(k'')` over `k → k''`, after which `𝒪_{K''} = 𝒪_K ⊗_{C(k)} C(k'')` does it (the Eisenstein polynomial of `π` stays Eisenstein).

## C01 — In §2.3, "For `ℓ = p` and `char F = 0`" should say `ℓ = char k`

The surjectivity step (line 477) uses `k_{n+1}(F) = U^{e'}k_{n+1}(F)` of order `p`, which is for residue characteristic `p`. With `p = char K_0` as in the Conventions, the wording also covers `F = ℚ_p((t))`, `ℓ = p`, where `char k = 0`, there is no `e'`, and the case belongs to the next branch ("for `ℓ ≠ char k`, through `K_{n+1}(F)/ℓ = K_n(k)/ℓ`"). Write "for `ℓ = char k` and `char F = 0`".

## C02 — `metadata.toml` lacks `core = true`

The roadmap is number theory (`topic = "math.NT"`), so it is core; main's roadmaps in the same area carry the line (K2SymbolsBrauer does). Add `core = true` after the topic.

## C03 — The supplier contracts omit K2SymbolsBrauer §10.25

The `*Needs:*` line of §1.1 cites K2SymbolsBrauer §10.25, which the limit argument uses for its filtered-colimit compatibility of Milnor K-groups, residues and norms; "From K2SymbolsBrauer" lists §§5.4, 9.11, 9.17, 10.24 and 10.26 only. Add a line for §10.25 saying what is used.

## N01 — `Suggested.lean` imports another roadmap's module

Line 4 imports `TauCetiRoadmap.HigherLocalClassFieldTheoryFoundations.Suggested` for `IsHigherLocalField`, used by `nonempty_katoHp_top_equiv` only. A `Suggested.lean` imports Mathlib and Tau Ceti modules; a headline whose carrier is not at the pins is named in the module docstring instead (the docstring already says the predicate has no declaration at the pins). Would the author move that statement to the docstring's list, or keep it with the predicate restated here?

## Questions for the author

- §2.2 cites "[Kato 1980, §1 and p. 669]" for the norm congruences. [Kato 2000, proof of Lemma 17] gives Serre, V §3, and §1 of Part I (1979) of *A generalization of local class field theory*, and Kurihara gives p. 669 of Part II (1980). Is "§1" meant of Part I? I could not open either part to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 definition, `H^q_{p^i}` | `k = 𝔽_q`, `q = 1, 2`; `q = 0` | `H^1_p = 𝔽_q/(F−1) ≅ ℤ/p`; `H^2_p`: `𝔽_q ⊗ 𝔽_qˣ = 0`; `H^0_{p^i} = 0` as Kato Def. 9 (`C^{−1} = 0`) | agrees with Kurihara §5.1, Kato Def. 9 | none |
| 0.2 products | `p`-part concatenation; `a ∈ mK_r` | `{[w,b],{a}} = [w,b,a]`; `m·H^q_m = 0` so `{w, ma'} = 0` | consistent | none |
| 0.3 low degrees, differential presentation | `k = 𝔽_p(t)`, `q = 2`; `k = 𝔽_q((t))` | `δ(dt) = [t,t] = 0` by relation 2 (`s = 0`), `dt` exact; `{χ,t}` invariant `χ(Frob)` matches `invMap` normalization `v(a)·χ(Frob)` | consistent | none |
| 0.4 torsion, `p`-dimension | perfect `k`, `d = 0`; `q = 0` | `W_i(k) ⊗ kˣ = 0` (`kˣ` `p`-divisible, `W_i` `p^i`-torsion); `q = 0` excluded: `H^0_m → H^0_{m'}` not injective in general | holds | none |
| 1.1 graded quotients | `char K = p`, `q = 1`; `K = ℚ_p(ζ_p)`, `q = 1`, `m = e' = p`; `q = d + 2` | `k/k^p` for `p ∣ m`; `a = −1`, `D_a = (x^p − x)`, `𝔽_p/(x^p − x)` of order `p`; all pieces below `e'` zero | holds; route has R03 | R03 |
| 1.2 residue theorem | `K = ℚ_p`, `q = 2`; `K = ℚ_3`, `m = 2`, `q = 1` | `0 ⊕ ℚ/ℤ`; orders `4` vs `2·2` for bijectivity, but `H^1_{2,ur}` has order 2 | bijectivity holds; the sequence fails | R01 |
| 1.3 henselian comparison | mixed characteristic, `m = p^i`; `char K = p` | `m` invertible in `K`: Galois groups; else presentation by characters, as Kato Lemma 21 | holds | none |
| 1.4 invariant | `𝔽_p((t_1))((t_2))`; `n = 1`; unit change of `π` | `inv[1,t_1,t_2] = 1/p`, `[1,t_2,t_1] ↦ −1/p`; `{i(b),u} = i{b,ū} = 0` | holds | none |
| 1.5 filtration, graded pairing | cases `p ∤ i`, `p ∣ i`, `i = e'` | formulas `δ(w∧v)`, `δ(dw_1∧v_2 + dw_2∧v_1)`, `δ(w_1∧v_2 + w_2∧v_1)` as Kato Lemma 22 (1)–(4) | agrees | none |
| 2.1 reciprocity map | `{t_1,…,t_n}`, `{t_2,t_1}` | `Frob_F`, `Frob_F^{−1}` on `F^pur` | consistent with 1.4 | none |
| 2.2 norm congruences | `ℚ_2(i)/ℚ_2`, `h = 1+i`; `ℚ_2(√2)/ℚ_2`, `h = √2` | `a = −1−i`, `b = 2`, `N(1+xa) = 1 + (x²−x)2` exactly; `a = −2`, `b = 4`, `(1−2x)² = 1 + (x²−x)4` | holds | none |
| 2.3 isomorphism theorem | `L = F(√t)` over `ℚ_2{{t}}`; `F = ℚ_p((t))`, `ℓ = p` | `N(√t) = −t`; `char k = 0` falls under the `ℓ ≠ char k` branch | holds; wording | C01 |
| 2.4 dimension one | `ℚ_p`, `u ∈ ℤ_pˣ` | `Ψ(u)` acts by `u^{−1}`, as C.6 | consistent with ClassFieldTheory §7.3 | none |
| 3.1 categories `F_n` | universes of `FintypeCat`, `ind` | objects `Type 1`, morphisms `Type`; `Ind` exists in Mathlib (`CategoryTheory/Limits/Indization/Category`) | consistent | none |
| 3.2 Proposition 2 | `C` = finite sets, `𝐑 = A = 𝔽_4`, `I = 0` | triples `(id, id)` and `(id, Frob)` both satisfy the stated conditions, not isomorphic | uniqueness fails as written | R02 |
| 3.3 ring object | `char K_{n−1} = p` and `= 0` | Prop. 2 resp. `𝒪_F/𝔪^r ⊗_{K_{n−1}} [X, 𝐊_{n−1}]` through `s_n`, as Kato §1.2 | agrees | none |
| 3.4, Layer 3 example | `𝔽_q((t))`, `K_2` | `H^0_m(F) ≅ ℤ/gcd(m, q−1)`, colimit `ℤ/(q−1)`; open finite-index subgroups `mK_2`, `m ∣ q−1` | holds | none |
| 4.1 norm groups | `H = H^1`, `H^2`; Def. 8 (iii)(b) | abelian extension cut out; reduced norms; README reads "power of `ℓ ≠ p`" | agrees with Kato Defs. 6–8, source misprint avoided | none |
| 4.2 reduction | `(N^r_q, 𝔽_q)`; Lemma 11 (1) at `ℚ_3`, `m = 2`, `r = 1` | holds iff `q + r ≥ 1`; sequence fails | Def. 10, Lemmas 11 (2)–(3), 13 agree | R01 |
| 4.3–4.5 openness | `r = 2`, `n = 1`; `n = 0` | `N_1(w) = Fˣ`; Corollary at `n = 0` true | agrees with Kato Lemma 12, Props. 1, 5, 6, Thm. 3 | R01 (`r = 1`, tame) |
| 5.1 continuity of `Φ^r_F(w)` | `r ≥ 1`, `r = 0` | kills `N_{n+1−r}(w)` by projection formula; kills `mK_{n+1}` | agrees with Kato §5 | none |
| 5.2 prime order | `char K_{n−1} ≠ p` | `K_q/p ≅ K_q(k)/p ⊕ K_{q−1}(k)/p` (source prints `K_q ⊕ K_q`) | agrees | none |
| 5.3 duality | `r = n + 1`, `r = 0` in characteristic `p` | characters of `ℤ`; `K_{n+1}(F)` `p`-divisible and `H^0_{p^i} = 0` | holds | none |
| 5.4 existence theorem | `n = 1`; `ℓ ≠ p`, `ℓK_n(F)`; `ℚ_2{{t}}` index 2 | local existence; `|K_n/ℓ| = |H^1_ℓ|` by the same recursion, all characters continuous; 7 classes of `ℚ_2ˣ/ℚ_2^{×2}` plus `t` | holds | none |
| Lean `exists_katoHp_zero_equiv` | `r = 0` | first two relation families empty over `Fin 0`; quotient `W_i/(F−1)W_i` | equals README Check | none |
| Lean `katoHp_subsingleton_of_rank_lt` | `d = 0` | perfect field, `r ≥ 1`: zero | equals §0.4 | none |
| Lean `nonempty_katoHp_top_equiv` | `n = 0`; `i = 0` | `W_i(𝔽_q)/(F−1) ≅ ℤ/p^i`; trivial ≅ `ZMod 1` | equals §1.4 in characteristic `p` | N01 |

Citations of other roadmaps in the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | finite Tate twists |
| Conventions, 0.1 | SchemeAndStackFoundations §2.15 | yes | yes | fields |
| 0.1, 4.1, 4.5 | ProfiniteCohomology Layer 10 | yes | yes | |
| 0.2, 0.3 | ProfiniteCohomology Layers 12, 9 | yes | yes | |
| 0.4 | ProfiniteCohomology §10.5 | yes | yes | corestriction |
| 0.2, 0.4, 1.2, 1.5, 2.3 | KTheoryFiniteLocalFields §3.0a | yes | yes | norm residue, transfers |
| 0.3, 0.4, 1.1, 1.5, 4.4 | KTheoryFiniteLocalFields §3.0 | yes | yes | `dlog`, Cartier, `W_νΩ_log` |
| 0.2, 1.1, 3.4 | K2SymbolsBrauer §5.4 | yes | yes | |
| 0.4, 2.1, 2.2, 4.1 | K2SymbolsBrauer §10.24 | yes | yes | inseparable included |
| 1.1 | K2SymbolsBrauer §10.25 | yes | yes | filtered colimits; C03 |
| 2.1 | K2SymbolsBrauer §10.26 | yes | yes | |
| 2.3, 4.2 | K2SymbolsBrauer §9.11 | yes | yes | |
| 2.3, 5.2 | K2SymbolsBrauer §9.17 | yes | yes | rigidity |
| 0.3, 1.2, 2.3 | FunctionFieldArithmetic §3.1 | yes | yes | `aswQuotient` |
| 0.3 | CrystallineCohomology §CR.4.8 | yes | yes | |
| 0.3, 1.4 | ClassFieldTheory §5.1 | yes | yes | `invMap`, `v(a)·χ(Frob)` |
| 2.4 | ClassFieldTheory §7.3 | yes (this pull request) | yes | |
| 0.3 | QuadraticFormInvariantsPartII §3.1 | yes | yes | `H₂ⁿ(F)` |
| 0.4, 1.1, 1.5 | DerivedDeRhamCohomology §0.23 | yes | yes | |
| Layer 1, 1.2, 4.2 | LocalFieldsRamificationPartII §2.2 | yes | yes | `D/I ≅ G_κ` |
| 1.3 | LocalFieldsRamificationPartII §1.2 | yes | yes | henselization |
| 1.1, 1.4, 2.1–2.3, 3.3, 4.1 | HigherLocalClassFieldTheoryFoundations §§0.1, 0.3–0.6, 1.1, 2.1, 2.3 | yes (this pull request) | yes | §2.1 has an open remark of its own review |
| 3.1 | AdicSpacesPartII §R0.19.9 | yes | yes | `Pro` |

- Source locators checked against the text: 41 (Kato 2000: 31; Kurihara 2000: 9; Bloch–Kato 1986, proof of (5.2): 1).
- Library declarations opened at the pin: `TauCeti.truncatedArtinSchreierWitt` and `aswQuotient` (`TauCeti/RingTheory/WittVector/ArtinSchreier/Quotient.lean`), `TauCeti.MilnorK` files (no norm declared), `CategoryTheory.Ind`, `Field.absoluteGaloisGroupAbelianization`.
- Cross-roadmap citations resolved: 23 rows above, all found.
- Dependency check: `depcheck: 50 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else; `#check @name` on all seven declarations compared with the README (definitions keep `p`, `i`, `r`, `k`; theorems keep `CharP`). One-tactic probe (`simp`, `rfl`, `infer_instance`) closes none of the three theorems.
- Changes outside the roadmap folders of the pull request: none.
- Downstream use: existence theorem (§5.4), 5 clauses: `n`-dimensional local field → Foundations §0.1; `K_n(F)` → Tau Ceti `MilnorK`; `N_{L/F}` → K2SymbolsBrauer §10.24; open subgroup → §3.4; bijection → §§5.3, 2.3. Not statable at the pins (no norm, no `F_n`), as the docstring says.
- Downstream use: isomorphism theorem (§2.3), 4 clauses: `Ψ_{L/F}` → §2.1; `inv_F` → §1.4 (needs `H^q` away from `p`, no carrier at the pins); norm → K2SymbolsBrauer §10.24; `Gal(L/F)` → Mathlib. Kato's duality (§5.3), 3 clauses: `H^r(F)` → §0.1; continuous characters → §3.4; `Φ^r_F` → §5.1.

Overlap check: read LocalExplicitReciprocity, QuadraticFormInvariantsPartII, LogicAndDefinabilityInNumberTheoryPartII, NormResidueIsomorphism, K2SymbolsBrauerPartII, HigherLocalClassFieldTheoryFesenko; Kato's group `H₂ⁿ` in characteristic two is owned by QuadraticFormInvariantsPartII §3.1 and cited, the norm residue isomorphism by KTheoryFiniteLocalFields §3.0a and cited; `Ψ_F` here and Fesenko's map are different constructions with the comparison declared in no roadmap; nothing else shared.

Source independence: 22 passages compared with 2 sources (Kato 2000, Kurihara 2000), none shared beyond formulas and hypotheses; largest share Kato 2000, 34 of 71 locators; contents compared with Kato 2000 (§§1–5): Layer 3 ↔ §§1–3, Layer 4 ↔ §4, Layer 5 ↔ §5, not one to one, with Definition 9, Lemma 17, Lemma 21 and Definition 14–Lemma 22 moved to Layers 0–2, and the order 3 → 4 → 5 forced by the needs of §§4.1 and 5.1: independent. Kato 1979, 1980, 1982 could not be read.

Research link: the headline targets are the main theorems of Kato (1979–1982) and Kato, *Existence theorem for higher local fields* (2000), with the isomorphism theorem as in Kurihara (2000); they are the cohomological class field theory of higher local fields used in higher-dimensional class field theory (Kato–Saito). Rests on the README's sources, read for Kato 2000 and Kurihara 2000.

Scope: mainstream mathematics — Kato, J. Fac. Sci. Univ. Tokyo 26, 27, 29 (1979–1982) and Lecture Notes in Math. 967 (Springer, 1982), as cited; Kato and Kurihara in *Invitation to higher local fields*, Geom. Topol. Monogr. 3 (2000), venue read from the papers' own headers; no source is the pull request author's.

## Not verifiable

- Kato 1979, 1980, 1982 (J. Fac. Sci. Univ. Tokyo; Lecture Notes in Math. 967): not readable from a legal open place; their locators were checked only as Kato 2000 and Kurihara 2000 cite them (`[9, §3 Proposition 1]`, `[9, §3 Theorem 1]`, `[9, §2.2 Corollary 4 to Proposition 2]`, `[K2, Th. 3]`, `[K1, p. 669]` agree with the README).
- Graham 1972, Lemma 6; Deligne 1966; Serre, *Local Fields*, V §3 and XII §3: not opened; cited as Kato 2000 cites them.
- §0.4's corestriction for purely inseparable extensions and its projection formula are the roadmap's own construction; checked as mathematics, no source states them in this form.

Automatic checks set aside as false positives: the scanner for TeX-only syntax flagged the pairing formula of §1.5, which is inside a code span that continues over a line break.

## Source issues

- **Error** in Kato 2000 at Lemma 11 (1), p. 181, and the first line of the proof of Proposition 6, p. 184: the source says the unramified part sits in a short exact sequence for all `r ≥ 1` and equals `H^r_m` when `m` is invertible in `k`; it should be restricted to `r ≥ 2` away from `p` (tame characters are ramified classes in `H^1`); affects the proof.
- **Misprint** in Kato 2000 at Definition 8 (iii) (b), p. 180: the source says the degrees of the finite extensions of the union are powers of `p`; it should be powers of the prime `q ≠ p` just introduced; affects nothing.
- **Misprint** in Kato 2000 at §5.1, p. 189: the source says `K_q(k)/p ⊕ K_q(k)/p ≃ K_q(K)/p`; it should be `K_q(k)/p ⊕ K_{q−1}(k)/p`; affects nothing.
- **Misprint** in Kato 2000 at §1.2, p. 170: the source says the residue ring is a `k_{n−1}`-algebra through `s_{n−1}`; it should be `s_n : k_{n−1} → 𝒪_K`; affects nothing.
- **Misprint** in Kato 2000 at Lemma 22 (1), p. 190: the source says `T_0 = H^r_{p,ur}(k)`; it should be `H^r_{p,ur}(K)`; affects nothing.
- **Misprint** in Kurihara 2000 at §5.2, p. 58: the source says `v_K(b − 1) = i` for `b = N_{L/K}(a)`; it should be `v_K(b) = i` (`b − 1` is a unit); affects nothing.

## For the human reviewers

- none
