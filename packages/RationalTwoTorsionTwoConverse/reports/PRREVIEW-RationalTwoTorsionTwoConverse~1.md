# Review of RationalTwoTorsionTwoConverse (pull request #3403 at fe3deee)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The Lean statement of the quadratic corank identity is false as written, because nothing forces `θ` to generate `K` (take `k = 4`, `θ = 2`); the README statement is correct. Two further findings concern the source: one proof route reproduces the preprint's sentences and several follow it sentence by sentence, and Layers 3 to 8 keep the preprint's sections, order and several of its titles. There are three small corrections and four format notes, none blocking. Every worked example and Check I recomputed is correct, and every sampled statement agrees with the preprint at its locator; whether an unrefereed preprint of October 2026 is in scope is left to the human reviewers.

## R01 (P1) — `hasTwoInfinitySelmerCorank_baseChange` is false: its hypotheses do not make `K = ℚ(θ)`

An implementer cannot prove this target, and a consumer could derive a contradiction from it. In `Suggested.lean` (line 79) the hypotheses are `Module.finrank ℚ K = 2` and `θ ^ 2 = algebraMap ℚ K k`; nothing says that `θ` is not rational. Take `E : y² = x³ − x`, `K = ℚ(√5)`, `k = 4`, `θ = 2`. Then `hθ` holds; `E.quadraticTwistOf 0 (-4)` is `y² = x³ − 256x`, isomorphic to `E` over ℚ by `(x, y) ↦ (16x, 64y)`, so `hs` and `hs'` hold with `s = s' = 0` (§0.1, first Check: `#Sel_(2ⁿ) = 4` for all n ≥ 1). The conclusion is `HasTwoInfinitySelmerCorank (E.map (algebraMap ℚ K)) 0`, that is, `#Sel_(2ⁿ)(E/ℚ(√5))` is bounded. It is not: `(−4, 6)` is a point of infinite order on `y² = x³ − 25x`, so `E(ℚ(√5))` has rank at least one and `#Sel_(2ⁿ)(E/K) ≥ #E(K)/2ⁿ ≥ 2ⁿ`. The choice `k = 0`, `θ = 0` is degenerate in the same way.

README §0.5 states the identity for "K = ℚ(√k) a quadratic field", so the README is right and the Lean signature is wider. The smallest repair is one hypothesis: `(hk : ¬ IsSquare k)`, or `θ ∉ Set.range (algebraMap ℚ K)` as in Tau Ceti's `WeierstrassCurve.exists_quadraticTwist_eq` (`QuadraticTwist/Basic.lean`, line 480).

## R02 (P2) — The proof route of §7.10 reproduces the preprint's sentences, and the routes of §§8.1, 8.2 and the list of §4.12 follow it sentence by sentence

The roadmap is published under the project's licence, so its prose has to be its own. In §7.10 (lines 4008–4013) two consecutive sentences share 15 consecutive words each with OAI lines 3184–3187 ("Two fresh traces in matching parity, at least one split, add weight at least 3/2"; "… vanishes after it. In opposite parity any two fresh traces add weight at least 1"), and the sentence on "fresh split weight 1" and "fresh simple weight 1/2" repeats OAI lines 3191–3193 with two words removed. The routes of §8.1 (lines 4111–4115) and §8.2 (lines 4123–4131) follow the proofs at OAI lines 3877–3884 and 3888–3899 clause by clause in the same order with words exchanged, and items 2 and 4 of §4.12 follow items 2 and 4 of OAI Theorem 4.14 (lines 1312–1322; 11 and 7 consecutive words). Elsewhere the wording is independent: over the whole README I found no other prose run above 13 shared words.

Rewrite these passages from the roadmap's own items. For §7.10, for instance: "By §7.7, a coefficient of θH_U (U matching) or θB_U (U opposite) at an index carrying two primes outside U has positive valuation: the two primes contribute weight ≥ 3/2 when one is split, so the integral valuation is ≥ 2 and survives the halving in H_U; for opposite U they contribute ≥ 1 > e_U. So t(u)t(u′) ≡ 0 on these orbits, and §7.8 gives t(u(u′)²) = t(u): the traces factor through elementary abelian 2-extensions. A single new split prime contributes exactly the 1 that the halving removes, and a single new simple prime exactly e_U = 1/2, which is the Reading rule." For §8.2: "§0.3 gives root number +1, so §6.3 supplies D₀ and §§7.1, 7.6 an even symbol A on the filter of 1. If A(∅) = 1, §7.6 gives L(E, 1) ≠ 0. If not, A has a minimum seed with a vertex (§2.8). For each b take the addressed datum with one neutral packet (§2.10) for each nonzero linear form λ, activated by λ: at x ≠ 0 it is a nonempty union of packets, partitionable by §2.9, and at x = 0 it is empty. §2.7 (moving, one symbol) and §2.2(3) give a binary family based at h₀ = 1 with A = 1 at every x ≠ 0; §7.6 bounds D(h_x) there and §3.8 concludes." §§8.1 and 4.12 need the same treatment.

## R03 (P2) — Layers 0 and 3–8 are the preprint's Sections 2–7 and 9, in its order, and three carry its section titles

The plan of a roadmap is derived from what its targets need, not from a source's table of contents. The pairs are: Layer 0 ↔ §2, Layer 3 ↔ §3, Layer 4 ↔ §4, Layer 5 ↔ §5, Layer 6 ↔ §6, Layer 7 ↔ §7, Layer 8 ↔ §9 (Layer 2 ↔ §8, moved forward; Layer 1 has no counterpart, being the algebra drawn out of §§3–5). Layers 6 and 8 have the titles of OAI §6 and §9 word for word (OAI lines 20 and 23), Layer 0 that of §2 with two words added, and items 3.2, 3.4 and 3.5 the titles of OAI §§3.2, 3.3 and 3.4. Inside Layer 4, items 4.2 and 4.4–4.12 are OAI Lemma 4.5, Proposition 4.6, Lemmas 4.7–4.10, Proposition 4.11, Lemmas 4.12–4.13 and Theorem 4.14, in that order and under those names; Layers 5, 7 and 8 are built the same way. The Conventions add that the order of choices "is the paper's ledger" and list its four rows.

The dependency lines force 4 before 5 (§5.2 needs §§4.3–4.12), 3 before 7 (§7.6 needs §3.7), 6 before 7 (§7.2 needs §6.3) and everything before 8. They do not force Layer 3 before Layers 4–5, the place of Layer 6 ("Layer 6 uses only Conventions and outside suppliers"), or the order of items inside a layer; there the roadmap follows the preprint. Layers 1 and 2 show the reorganisation that is wanted. Carry it through: (a) put the statements made for an arbitrary curve and field — the positive complex (§3.2), the integral Kummer condition (§4.2), Selmer complexes and duality over Λ_i and Λ_i[G] (§4.3), the split local model (§5.1) and the ramified good odd place (§5.5, also used in §8.0) — into one layer on local conditions and Selmer complexes at 2, before the two towers that consume it; (b) place the analytic layer by its dependencies, next to Layer 0, and give Layers 0, 6 and 8 and items 3.4, 3.5 titles of the roadmap's own; (c) state the order of choices as a convention of the roadmap, with the locator, without calling it the paper's. The README already cites sources other than the preprint for the main inputs, which is what the regrouped layers should be built around: Kato 2004, Theorems 12.4 and 12.5(2)–(3) (§3.5); Howard 2004, Proposition 1.7.4 and Lemmas 1.5.3, 1.6.4 (§§5.2–5.3); Lapid–Rallis 2003, Theorem 1 (§6.1); Chaiken 1982 (§2.5).

## C01 — `HasTwoInfinitySelmerCorank.unique` holds for every sequence of natural numbers

If `2^(sn) ≤ a_n ≤ C·2^(sn)` and `2^(s'n) ≤ a_n ≤ C'·2^(s'n)` for all n, then `s = s'`, whatever `a_n` is; the statement (`Suggested.lean`, line 63) uses nothing about `E`, which is why it carries no `[E.IsElliptic]`. As a target it asks an implementer for an inequality only. If it is kept as a sanity check that the predicate determines `s`, say so in its docstring; the arithmetic content is `exists_hasTwoInfinitySelmerCorank`.

## C02 — The supplier contract credits RankOneConverse §4.1 with a D₀ step "for D₀ of either sign"; that section states it for negative D₀ only

In the contract "From TauCetiRoadmap.RankOneConverse" (line 4599) and in §6.3 (line 3357). RankOneConverse §4.1, at the head of its open pull request, proves the two branches (`infinite_twist_analyticRank_eq_zero`, `infinite_twist_analyticRank_eq_one`, with ε(g)δ > 0 and ε(g)δ < 0) and then says "first choose a negative odd fundamental D₀". §6.3 only needs the two branches and carries out the D₀ step itself, correctly, for either sign. Say that: "§4.1 supplies both branches; §6.3 applies them after its own choice of D₀, of either sign."

## C03 — Two of the six requests to suppliers bundle several theorems under one name

The request to HalfIntegralWeightModularForms for Waldspurger's theorem with character (line 4549) asks for the ratio identity without (H2), Flicker's nonvanishing criterion and the existence clause of Théorème 1; the request for level operators (line 4557) asks for character twists, V(t), U(t) and conjugation of coefficients. A supplier can accept or discharge these only all at once. One request for each statement would let §§7.1, 7.4 and 7.7 name exactly the one they use. (I found none of the six already stated in the supplier it is addressed to.)

## N01 — A pull-request number and a merge order stand in the README

Line 4601: "RankOneConverse is open as pull request #1805 and merges first." The README is timeless; the dependency belongs in the pull request's description, where it already is.

## N02 — TeX-style subscripts outside code spans

About fifty places write `Σ_{n≥1}`, `∏_{p | b}`, `S_{3/2}` and the like in running text (for example lines 3240, 3290, 3295, 3447), and one writes `X^{y′}` (line 1007). House style is Unicode, or a code span.

## N03 — Doubled list markers

About 150 list items begin "- - " or "1. 1." (for example lines 364, 1010, 1235, 2708), which renders as an empty bullet containing a bullet.

## N04 — "Prove this as follows (OAI pp. …)" reads as a mandatory route

Fourteen items (for example §§1.3, 7.2, 7.6–7.10) open their sketch this way, six of them with the preprint's page numbers, where the others say "A proof route". A sketch names a route; it does not bind the implementer to it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 finite-level corank; `HasTwoInfinitySelmerCorank` | y² = x³ − x; ℚ₂/ℤ₂ ⊕ ℤ/2; n = 0; infinite group | #Sel = 4 (n ≥ 1), C = 4; 2ⁿ⁺¹ elements; n = 0 gives 1 ≤ 1; `Nat.card = 0` fails lower bound | sound | none |
| §0.2 three ranks; `hasTwoInfinitySelmerCorank_iff` (sampled) | both directions; c = 0; OAI Lemma 2.1 line 166 | #Sel_(2ⁿ) = 2^(rn)·#(tors/2ⁿ)·#Sha[2ⁿ]; #Sha[2ⁿ] ≥ 2^(cn); p. 4 agrees | sound | none |
| §0.5; `hasTwoInfinitySelmerCorank_baseChange` | k = 4, θ = 2, K = ℚ(√5); k = −1 | twist by 16 ≅ E, s = s′ = 0; rank E(ℚ(√5)) ≥ 1 via (−4, 6) | Lean false, README true | R01 |
| §0.3, §0.6 root numbers | E^(5), E^(−3) of y² = x³ − x | χ₅(−32) = −1, χ₋₃(−32) = +1 | sound | none |
| §1.3 binary congruences | M = 2, r = 1, b = 1; blocks of size 2^(M−1) − 1; z = [e₁] + [e₂] | z₁ = −1 ≢ 1 mod 4; only x = 0; weight-4 digit x₁x₂, degree 2 | sound; sharper than OAI Lemma 3.4 | none |
| §1.4 Artin models | ℤ/8, matrix (1 2; 2 0) | i(e₂) = e₂ − 2e₁, d_C = −4, det = −4 | sound | none |
| §1.6 outer DVR (sampled) | (2^j)_j; 5⁴ − 1; OAI Prop. 4.11 line 1209 | class 0 in 𝒪_∞; 624 = 2⁴·39, valuation 4; pp. 26–27 agree | sound | none |
| §§1.9–1.13 | D = (2 4; 1 2); (t + 2)⁻¹; A = tI, E = J; f = 1 + t⁻¹ − t⁻¹[g] | zλ = adj D; lowest term t^(−M); B⁻¹ = t⁻¹I − 2J/(t(t + 2m)); d₁ = 1 + 2t − 6t⁻¹, difference −4 | sound | none |
| §2.2 realization (sampled) | (3, 7) over ℚ; 5, 13 over ℚ(i) with i ≡ 5 mod 13; OAI Lemma 8.1 line 3289 | z(3→7) = 1, z(7→3) = 0; z⁺ = 1 (7), z⁻ = 0 (10); reverse 0, 1; sum = (5/13) = −1 | sound | none |
| §§2.1, 2.4–2.6 symbols, networks, programs | determinant symbol on 2 and 3 vertices; path network; b = 1 program | A = z; A = z₁₂z₂₃ + z₁₂z₁₃ + z₁₃z₂₃; Q, γ, det Q = 0, pairing 1; ℤ: det 2, two forests | sound | none |
| §2.12 recurrences | (p, a, κ) = (3, 0, ±1), (5, −2, 1), (3, 2, 1) | b = 1, −1, −3, 3, 9; 1, −3, 1, 13, −31, −3, 161 ≡ 5^s mod 8; 1, 1, −1, −5 | sound | none |
| §3.6 central determinant (sampled) | sign rule [ℤ₂ → ℤ₂] by 2^a; q = 3 unused; OAI Prop. 3.7 line 640 | coordinate 2^(−a); #E(𝔽₃) = 4 cancels 4/3; pp. 14–15 agree; C_int = 0 consistent with 2z_F | sound | none |
| §§3.7–3.8 | b = 0 family; M = 1 | 0 ≤ v(u₀(0)) ≤ D(h) + C_loc; threshold 2^(M−1) − 1 = 0 | sound | none |
| §4.2 Kummer condition (sampled) | F_w = ℚ₂; p odd good; OAI Lemma 4.5 line 905 | image dim 1 + dim B[2] of 2 + 2 dim B[2]; unramified image; p. 20 agrees | sound | none |
| §4.4 ring-class characters (sampled) | Λ₂; r ≡ 1 mod 2^(c+1); OAI Prop. 4.6 line 983 | (1 + t)² = 1 + 2t, (1 + t)⁴ = 1; det(1 ± Fr) = (2 ± a_r) + (r − 1); pp. 21–23 agree | sound | none |
| §4.12 interface (sampled) | four items against OAI Thm 4.14 line 1305 | same four assertions, p. 28; wording close | sound | R02 |
| §§4.8, 4.11 | ν = 5; b(τwτw) | 624, e_E = 4; (1 + τ)b(w) | sound | none |
| §5.3 (sampled) | hypothesis cases (i), (ii); OAI Prop. 5.5 line 1704 | s₂(E^(h)/K) = 1 from §§0.2, 0.5; pp. 35–36 agree | sound | none |
| §5.5 ramified place (sampled) | t_v = 0, 1, 2; OAI Lemma 5.9 line 1884 | H¹, H² of length t_v; c_v = 1, 2, 4 = #B̃(k_v)[2]; pp. 39–40 agree | sound | none |
| §§5.1, 5.2, 5.7 | q = 49; ℓ = 3 derivative; (X − a)(aX − ℓ − 1) | v₂ binom(q, 2) = 3; (σ − 1)D = 4 − Σσ^j; a − (ℓ + 1)X | sound | none |
| §6.3 local witnesses (sampled) | 11a1, filter (−, 5 mod 8, nonsquare), D₀ = −3, δ = 97; OAI Prop. 6.1 line 2287; RankOneConverse §4.1 | −291 ≡ 5 mod 8, (−291/11) = −1; both branches give δ > 0; p. 48 agrees | sound | C02 |
| §§6.2, 6.4 | 11a1 at 3, 5; a_p = 0; θ = η/(2(B + 1)) | β₃ = 5/17, β₅ = 7/37, 6/31; closed form 6/7; A₀ = ⌊3/θ⌋; f(3) ≈ 0.823 | sound | none |
| §7.10 symbol interface (sampled) | twin residues q ≡ 1, 3 mod 4; OAI Prop. 7.9 line 3161 | #E(𝔽_q)/2 ≡ a_q/2 + 1, a_q/2; four rules as on p. 64 | sound; route copied | R02 |
| §§7.1–7.4, 7.7 | p = 3, n = 5; N = 1, ℓ = 11, K = ℚ(√−23); B = (−1, −3); Δ₁ − Δ₀ | −1 = (5/3); units 4, 6, six embeddings; ramified at 3, ∞; (p − 1)(p − κ) ≡ 0 mod 4 | sound | none |
| §8.2 corank zero (sampled); `apply_one_ne_zero_of_twoSelmerCorank_zero` | y² = x³ − x; OAI Prop. 9.7 line 3887 | s₂ = 0 hypothesis met; p. 78 agrees | sound | R02 |
| §8.3 bounded companion (sampled) | k′ odd, negative, square at 2; OAI Lemma 9.8 line 3918 | k′ ≡ 1 mod 8; root number of E^(hk′) = +1; p. 79 agrees | sound | none |
| §8.4 height comparison (sampled) | OAI Lemma 9.9 line 3962 | ratio leaves √\|hk\|·L(E^(hk), 1); p. 80 agrees | sound | none |
| §8.7 K-split witness (sampled) | p ≡ 1 mod 8 trivial on E[8]; OAI Lemma 9.12 line 4061 | a_p(E^(k)) ≡ −2, (−2 − 1 − p)/4 odd; p. 82 agrees | sound | none |
| §8.0 | y² = x³ + x² + 2x at 3, 5, 13, 19, 17 | F = ℚ(√−7), F′ = ℚ(√2); #E(𝔽₃) = 6 ≡ 2 mod 4 | sound | none |
| §§8.8–8.9; `analyticOrderAt_eq_one_of_twoSelmerCorank_one`, `analyticOrderAt_eq_finrank_of_twoTorsion` | s = 0, 1; OAI Thm 1.1 line 39, Prop. 9.14 line 4249 | hypotheses E(ℚ)[2] ≠ 0, s₂ ≤ 1; conclusion as on p. 2 | sound | none |
| `HasTwoInfinitySelmerCorank.unique` | arbitrary sequence a_n | s > s′ contradicts a_n ≤ C′·2^(s′n) for large n | true without E | C01 |

- Source locators checked against the text: 54 into OAI by theorem number and page, all agreeing; statement and hypotheses compared for the 15 sampled targets and 8 others.
- Library declarations opened at the pins: 9 (Mathlib `LFunction.lean` 45, 79; Tau Ceti `Selmer/Basic.lean` 176, `Selmer/NumberField.lean` 65, `LSeries/Continuation.lean` 60 and 110, `BirchSwinnertonDyer/Statement.lean` 72, `QuadraticTwist/Basic.lean` 164 and 480).
- Cross-roadmap citations: section ids of 52 cited roadmaps resolved on main (RankOneConverse at its open head); statements read for RankOneConverse §4.1, ArithmeticStatisticsPartVI (three targets), SelmerIwasawaCohomology §§2.12a, 4.29, HalfIntegralWeightModularForms §5.6.
- Dependency check: `depcheck: 42 roadmaps, 385 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 7 warnings, all `sorry`; no `set_option`, no sorried data; the 9 elaborated signatures compared with the README, one difference (R01).
- One-tactic probe (`simp`, `rfl`, `simp` with the definition unfolded, `exact?`) on the 7 theorems: none closes.
- Overlap check: read RankOneConverse, RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems, KatoEulerSystems; nothing shared (locally prescribed twist nonvanishing is RankOneConverse §4.1's and is cited; the rank-r converse proposition is CMRankZeroConverse §0.1's and is cited).
- Source independence: 21 passages compared with 1 source (OAI), and the two texts searched for shared runs of 8 words or more; 4 passages shared or followed sentence by sentence (R02); largest share OAI, 106 of about 131 locators; contents compared with OAI: Layers 0 and 3–8 follow its Sections 2–7 and 9 (R03).
- Research link: §8.9 is Theorem 1.1 of OpenAI's preprint of 7 October 2026, a 2-converse to Gross–Zagier (1986) and Kolyvagin (1990) beside Burungale–Tian (2026) for CM curves; with Smith (2026) it gives Goldfeld's density statement for twist families with two-torsion. Rests on the README's references and OAI §1.

## Not verifiable

- Waldspurger 1981 (Corollaire 2, pp. 483–484; Théorème 1, p. 378; §I.2, Proposition 2, p. 377): behind a paywall, not opened; cited by locator only.
- Kato 2004, Howard 2004, Lapid–Rallis 2003, Guo 1996, Jetchev–Kane 2011, Cornut–Jetchev 2013, Cai–Shu–Tian 2014, Chaiken 1982, Hoffstein–Luo 1997: not opened; no sampled target rests on them directly.
- The proofs of the preprint themselves: the review checks that each statement agrees with the preprint and with the roadmap's own examples, not that the preprint's theorem is correct.
- LeanSearch was unavailable, so library near-matches were searched by constants and by reading the pinned files only.

Automatic checks set aside as false positives: none (the two that failed, TeX-style syntax in running text and a pull-request number, are real and are N02 and N01).

## Source issues

- none

## For the human reviewers

- **Scope.** The source of every target (106 of about 131 locators) is an unrefereed preprint dated 7 October 2026, signed "OpenAI" with no named author; I found no refereed statement of §8.9. Its proof is not checked here.
- **Licence.** The preprint was read from the `openai/math` GitHub repository at the commit the README links; that host is in no licence class, and I treated it as the author's own page. No licence for the text was looked up.
- **Suppliers.** The README asks roadmaps on main for six statements they do not have (three from SelmerIwasawaCohomology, two from HalfIntegralWeightModularForms, one from PadicMeasuresIwasawaAlgebras); no plan file records them, so nobody has been told.
