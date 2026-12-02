# Review of RationalTwoTorsionTwoConverse (pull request #3403 at cbd2ee3)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: two of the requests to HalfIntegralWeightModularForms, on which the even coefficient system of §8.1 rests, cite Waldspurger's theorems without stating what is to be proved, and the supplier already has part of one of them. The three findings and three corrections of the previous round are all repaired: the Lean corank identity now has `¬IsSquare k`, the longest prose run shared with the preprint is ten words, and the layers are the roadmap's own. Every Check and worked example I recomputed is correct and every sampled statement agrees with the preprint. There are two small corrections and three format notes, none blocking; scope and licence of the preprint are left to the human reviewers.

## R01 (P2) — Two requests to HalfIntegralWeightModularForms name a theorem of Waldspurger instead of stating what is to be proved

The existence step of §8.1 has no other owner: the route (lines 3495–3498) takes it from gap:waldspurger-existence-character and gap:flicker-criterion-character, and both the corank-zero case and the normalisation of the odd detector go through §8.1. A supplier cannot discharge a request that has no hypotheses and no conclusion, and an implementer of §8.1 cannot tell what may be assumed.

The two requests (lines 4595–4601) read, in full, "Flicker's criterion for the nonvanishing of S_(k+1/2)(N, χ, F), for every even Dirichlet character χ" and "the existence clause of Waldspurger's Théorème 1, with control of the level and the character"; their content is the citation alone (Waldspurger 1981, pp. 377–378, which I could not read). Three things show the gap is real. HalfIntegralWeightModularForms §5.6 on main (README lines 1259–1262) already states an existence clause: for each F and each local class a level N′ and an eigenform g in some S_(k+1/2)(N′, χ′, F) with a_g(t) ≠ 0 whenever the L-value is nonzero; the request does not say what "control" adds to it. What §8.1 actually consumes is a different statement, "a genuine cuspidal automorphic representation of Mp₂(𝔸) in the Waldspurger packet … with nonzero ψ_(D₀)-Whittaker functional", after which §8.1 builds the level and the character itself. And the ratio request beside them asks for §5.6 "without hypothesis (H2)", a label §5.6 does not contain.

The smallest repair is to write these two as the ratio request is written. For the existence request, state the form §8.1 uses: for a weight-two newform F of trivial character, an even character χ and a squarefree t₀ with nonzero twisted central value, the existence of a genuine cuspidal representation of Mp₂(𝔸) in the Waldspurger packet with nonzero ψ_(t₀)-Whittaker functional, with the local conditions written out. For Flicker's criterion, write the local condition it tests, or drop the request if §8.1 needs only the global nonvanishing. In the ratio request, say what Waldspurger's (H2) is.

## C01 — Layer 9 states §§9.3, 9.6 and 9.7 in terms the roadmap does not define

An implementer of the assembly has to open the preprint to read three statements. "Unit" is used for a parameter or configuration on which a symbol is 1 ("k a unit of a fixed even symbol", §9.7, line 4269; "at a unit", §9.6 item 3; "the even unit bound of §8.6"), but §8.6 defines only A_ev(D) = 1 and §3.3 only "witness". §9.7 asserts the existence of "an even unit test A^K" and of "the oriented split contraction rule and primary isolation over K" without saying that A^K is an 𝔽₂-valued function or over which alphabet of §3.2 the rules (G1), (G2) are meant; §9.6 calls the limit symbol "a graph symbol in the sense of §3.1" without its alphabet, and speaks of the "weight" of graph data and of "a witness of bounded weight". The route of §9.3 (lines 4188–4192) uses "negative-index symbols", "total type", "class-group support", "initial donor balance" and "dummy supply", none defined here; they are the preprint's words (OAI lines 3927–3943).

Each has a counterpart already in the README: "A(D) = 1" for unit; the equality v(L_\*(σD)) = 2w(σD) + 2δ_ev + v(L_\*(σD₀)) of §8.6 for the even unit bound; the arithmetic alphabet 𝔄(K, S₀) of §3.2; w(U) of §8.7 for weight; the rational total of §3.9 for total type; "donors minus bad vertices" of §3.9(2)(e) for donor balance. Saying it in those terms, or defining the new ones where they first occur, would do.

## C02 — Several pointers still use the numbering from before the layers were regrouped

A reader who follows them lands on the wrong item. "§4.1(e)" is cited twice for the splitting after inverting 2 (§5.4(e), line 2445; §5.5, line 2495), but §4.1 has parts (a)–(d) only and the splitting is the real-place paragraph of §5.1. The route of §3.5 says "Lemma 2.4 kills the cyclic terms" (line 1457); that is §3.4. In the supplier contracts: "§3.2 reruns its proof" (ArithmeticGaloisDuality, line 4548) is §4.1; "which §5.1 upgrades to a chain-level split model" (line 4569) is §4.4; "the route to §6.1" (analytic suppliers, line 4677) is §1.1.

One sentence of the Mathlib contract is out of date in the same way: "The pin has no Cauchy–Binet formula … so §3.5(4) builds both" (lines 4447–4449). §3.5(4) builds the bordered-determinant identity and takes Cauchy–Binet from Tau Ceti (`TauCeti.det_mul_transpose_eq_sum_plucker_mul`, `TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`, line 194), as the next subsection says.

## N01 — A sentence of §7.6 is broken

Line 3339: "…which §4.3 (2) bounds in terms of K, augmentation C_base and uniform pole bounds. by s₂(E/K) = 1 and §6.5 (3), C_base ⊗^L ℤ₂ has…". Words are missing before "augmentation" and the next sentence starts in lower case.

## N02 — The Cornut–Jetchev sections differ between §8.3 and the References

The locator of §8.3 gives §§6.4, 6.6–6.8 and Corollary 4.1, its route §4.8 and §§6.4, 6.7, 6.8, and the References entry §§4.6, 4.8–4.10 and Corollary 4.1 "as numbered in the authors' version". One list, with the version it refers to, would let a reader find the passages.

## N03 — §0.5 could name the neighbouring statement on main

CMRankZeroConverse §4.3 proves the corank doubling over the CM field for every p, the case of §0.5 in which the twist is isogenous to the curve. A clause in §0.5 or in Scope and ownership saying so would place the two.

## Verified sound

Earlier round: R01 repaired (`hk : ¬IsSquare k`, `Suggested.lean` line 84); R02 repaired (§§8.10, 9.1, 9.2, 6.10 rewritten; longest shared prose run now 10 words); R03 repaired (Layers 1, 2, 4 regrouped, titles changed, order of choices stated with "compare OAI §2, p. 6"); C01–C03 and N01, N03, N04 repaired; N02 no longer flagged.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.4 isogeny invariance (sampled) | OAI Lemma 2.2 line 183, p. 5; 11a1, 11a2 | source: isogeny preserves a, r, s₂; Sha clause from `finite_sha_iff` (Sha.lean 213) | sound | none |
| §0.5; `hasTwoInfinitySelmerCorank_baseChange` | k = 4 now excluded; k = −1; P = (i, 1 − i) | twist model t = 0, n = −k gives D = 4k; (1 − i)² = −2i = i³ − i; 2P = (0, 0) | sound | none |
| §0.6 parameters, root numbers (sampled) | E^(5), E^(−3) of y² = x³ − x; OAI p. 5 | χ₅(−32) = χ₅(3) = −1; χ₋₃(−32) = +1; −15 ≡ 1 mod 4 | sound | none |
| §0.7 weights | y² = x³ + x at 3, 5 | t₃ = 1, t₅ = 2; w(−15) = 3/2; 2w ≡ number of simple primes | sound | none |
| §1.1–1.2 | 11a1 at 3, 5; d = −7; supersingular p = 5 | Euler factors 3/5, 1; β₃ = 15/51, β₅ = 35/185; 6/31; series = p(p + 1)/N_p = 6/7 | sound | none |
| §1.3 | filter (−, 5 mod 8, nonsquare mod 11), D₀ = −3, δ = 97 | −291 ≡ 5 mod 8; −291 ≡ 6 mod 11, nonsquare; both branches give δ > 0 | sound | none |
| §1.4 bounded factors (sampled) | θ = η/(2(B + 1)), s = 3; OAI Prop. 6.2 line 2292, pp. 52–53 | Σ\|r_b\| ≪ X^(1−η/2); f(3) ≈ 0.823; ⌊3/θ⌋ = ⌊6(B + 1)/η⌋ | sound, sharper than source | none |
| §2.3 binary congruences | blocks of size 2^(M−1) − 1; z = [e₁] + [e₂] | only x = 0; values 2, 0, 0, −2, weight-4 digit x₁x₂; degree sum 2^(M−1) − 1 | sound | none |
| §2.4 Artin models (sampled) | ℤ/8, matrix (1 2; 2 0); OAI Lemma 4.3 line 803 | i(e₂) = e₂ − 2e₁, p = (−2, 1), d_C = −4, det = −4 | sound | none |
| §2.5 ultrafilter limits (sampled) | t^(i−1) in Λ_i; alternating subsequence; OAI Lemma 4.4 line 842 | limit 0 though each term ≠ 0; no subsequence converges for all T | sound | none |
| §2.6 outer DVR (sampled) | (2^j)_j; 624; OAI Prop. 4.11 lines 1219–1229 | class 0 in 𝒪_∞; v = 4; ideal as in source | sound | none |
| §§2.7, 2.9, 2.10 sign of the coordinate | diag(π^m, 0); D = (2 4; 1 2); t + 2; Koszul of (2, t) | u = π^(−a−m); zλ = adj D, minors 2, 1, 4, 2; u(0) = ±1/2; lengths +1, −1 cancel | sound, one convention throughout | none |
| §§2.11, 2.13 | A = tI, E = J, m odd; f = 1 + t⁻¹ − t⁻¹[g] | B⁻¹ = t⁻¹I − 2J/(t(t + 2m)), lowest term t^(−M); f₁ = 1 + 2t⁻¹, difference −4 | sound | none |
| §3.2 realization | (3, 7); 5 and 13 over ℚ(i), i ≡ 5 mod 13, i ≡ 3 mod 5 | 1 + 0 = ⟨3, 7⟩; π ≡ 7, π̄ ≡ 10; reverse 4, 2; sum = bit of (5/13) | sound | none |
| §§3.5, 3.6 | path a₀–1–a₁–3–2 over 𝔽₂ and ℤ | det Q = 0, adj Q = E₁₁, pairing 1; over ℤ det 2 | sound | none |
| §3.11, §3.12 | ℚ(i), S₀ = {2}; (3, 0, ±1), (5, −2, 1), (3, 2, 1) | c(1 + i) = i(1 + i); b = 1, −1, −3, 3, 9; 1, −3, 1, 13, −31, −3, 161; 1, 1, −1, −5 | sound | none |
| §4.1 positive complex (sampled) | Σ = {2}, {2, 3}, M = 𝔽₂; rank two; OAI (3.1), Lemma 3.5, lines 370–406 | dimensions (1, 0), (2, 1); r₁ − r₂ = rank M from Tate's formula | sound; (c) sharper than source | none |
| §4.4 split model (sampled) | q = 1 + 2^i; ℓ = 7; (−3, −3)₃; OAI Lemma 5.1 line 1367 | v binom(q, 2) = i − 1; 48 = 2⁴·3; symbol −1; source has q ≡ 1 mod 2^(a+1) | sound | none |
| §4.5 ramified place (sampled) | t_v = 0, 1, 2; OAI Lemma 5.9 line 1884, lines 1993–2003 | H¹, H² kernel and cokernel of Fr − 1 on B̃[2]; c_v = 1, 2, 4; c(Res) = 1 | sound | none |
| §5.2 | n = 1, 2, 3, 4; Σ = {2}, {2, 3} | f_n(−1) = −1; negatives 1, 1, 3, 5; counts (1, 0), (2, 1) | sound | none |
| §5.5 central determinant (sampled) | sign rule; q = 3 unused; OAI Prop. 3.7 line 640 | coordinate 2^(−a); v(4/3) = 2 = v(#E(𝔽₃)); statement as source | sound | C02 (pointer) |
| §5.6, §5.7 (5.6 sampled) | b = 0 family; M = 1; OAI Thms 3.1, 3.2, lines 275–290, 718–734 | 0 ≤ v(u₀(0)) ≤ D(h) + C_loc; threshold 2^(M−1) − 1; D(h₀) ≤ B + 2C_loc | sound | none |
| §6.2, §6.6, §6.9 | Λ₂; ν = 5; b(τwτw) | (1 + t)⁴ = 1; 624, e_E = 4; (1 + τ)b(w) | sound | none |
| §6.7 outer evaluation (sampled) | OAI Prop. 4.11 lines 1209–1249 | four conclusions as source; ν⁴ − 1 of valuation e_E in each component | sound | none |
| §7.1, §7.5 | ℓ = 3 derivative; (X − a)(aX − ℓ − 1); θ-identity | (σ − 1)D = 4 − Σσ^j; a − (ℓ + 1)X; l_q ≡ e_q² mod 2 | sound | none |
| §7.4, §7.8 (7.8 sampled), §7.9 | substitution of item 1; OAI Cor. 4.1 line 764, proof line 2010 | 2Σt_p = 4w(h); Σ_(p\|k) t_p ≤ 2A; 2j_h ≥ 4w + s + s′ − C; M − 2c_\* > B₁ | sound | N01 (§7.6 prose) |
| §8.1 even system | σ = 1, p = 3, n = 5; Shimura's relation | (−1/3)(−5/3) = −1 = (5/3); recurrence matches T(p²) with ψ = ηχ_(−σ) | sound | R01 (its inputs) |
| §8.3 supersingular points (sampled) | N = 1, ℓ = 11, ℚ(√−23); OAI lines 2757–2770, 2915–2937; JK Lemma 2.2, Cor. 2.3 | mass 1/2 + 1/3 = 10/12; −23 ≡ 10 nonsquare; 2·3 = 6 classes | sound | N02 |
| §8.4, §8.5 | α(−1); B = (−1, −3); loss of 2 | α(−1) = ε(E^(h_\*)) = 1; symbols −1 at 3, +1 at 2, det 9; v(24) = 3 | sound | none |
| §8.7, §8.10 | p = 5, a₅ = 2; y² = x³ + x² − x, q < 4000 | c₅ = 1, 0; 279 simple primes, parity constant on each class mod 40 | sound | none |
| §9.0 | y² = x³ + x² + 2x at 3, 5, 13, 19, 17, 31, 41 | #E(𝔽_p) ≡ 2, 2, 2, 2, 0, 0, 0 mod 4; isogenous curve x³ − 2x² − 7x | sound | none |
| §9.3 companion (sampled) | OAI Lemma 9.8 line 3918 | three clauses as source; k′ ≡ 1 mod 8, root number of E^(hk′) = +1 | sound | C01 (route) |
| §9.5, §9.8 step 5 | arithmetic of the bounds | 2j(P_h) ≥ 4w − 2w(hk′) + s − C ≥ 2w + s − C′; 2j_h(k) ≤ 4w + C | sound | C01 (terms) |
| §9.9; `analyticOrderAt_eq_finrank_of_twoTorsion`, two cases | s = 0, 1; OAI Thm 1.1 line 39 | hypotheses and conclusion as source; `BirchSwinnertonDyer` uses the same continuation clause | sound | none |
| `exists_…`, `.unique`, `hasTwoInfinitySelmerCorank_iff` | n = 0; Φ finite; both directions | 1 ≤ 1 ≤ C; #Sha[2ⁿ] = 2^(cn)·#Φ[2ⁿ]; `.unique` marked sanity check | sound | none |

- Source locators checked against the text: 15 sampled targets and 9 others in OAI (statement, page, hypotheses), 2 in JK (arXiv v1); all agree.
- Library declarations opened at the pins: 42 in Tau Ceti (file and line as the contracts give them, all agree), 14 in Mathlib (`LFunction.lean` 79, 84; `Order.lean` 49, 63; `ChevalleyWarning.lean` 110; `SchurComplement.lean` 427 and others).
- Cross-roadmap citations: 56 roadmaps named; 54 on main or completed, RankOneConverse and RankZeroOneBSDPartII open; sections read in SelmerIwasawaCohomology (2.11, 2.12a, 2.21, 2.23, 3.7, 3.14, 3.15, 4.26, 4.28), HalfIntegralWeightModularForms (0.3, 0.4, 1.1, 2.2, 4.1, 4.5–4.7, 5.6), PadicMeasuresIwasawaAlgebras (4.1, 4.3, 4.6, 5.1), ArithmeticStatisticsPartVI (four headings), RankOneConverse 4.1, CMRankZeroConverse 0.1, 4.3.
- Dependency check: `depcheck: 42 roadmaps, 385 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: seven warnings, all `sorry`; no `set_option`, no sorried data; the nine elaborated signatures compared with the README, no difference.
- One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `exact?`) on the seven theorems: none closes. Headlines: §§9.2, 9.8, 9.9 stated; §§5.5, 5.7, 7.4, 7.9, Layer 8 and §0.3 named in the docstring as not statable.
- Overlap check: read RankOneConverse, RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems, KatoEulerSystems; nothing shared (rank-zero converse for CM curves at every p: CMRankZeroConverse, named in Scope; corank doubling over the CM field: CMRankZeroConverse §4.3, the general identity at p = 2 is §0.5 here; all-minors matrix-tree: excluded by the three spanning-tree roadmaps, owner here).
- Source independence: 27 passages compared with 2 sources (OAI, JK) and both texts searched for shared runs of 7 words or more; none shared beyond formulas and bibliography (longest prose run 10 words); largest share OAI, 107 of about 130 locators; contents compared with OAI: Layers 2 and 4 have no counterpart, Layers 1 and 3 are out of its order, Layers 5–9 take the remainder of its §§3, 4, 5, 7, 9 with the order the dependency lines force (4 → 5 → 8, 6 → 7 → 9): independent.
- Research link: §9.9 is Theorem 1.1 of OpenAI's preprint of 7 October 2026, a 2-converse to Gross–Zagier (1986) and Kolyvagin (1990), beside Burungale–Tian (2026) for CM curves; with Smith (2026) it gives Goldfeld's density statement for twist families with two-torsion. Rests on the README's references and OAI §1.

## Not verifiable

- Waldspurger 1981 (Corollaire 2, pp. 483–484; Théorème 1, p. 378; §I.2, Proposition 2, p. 377): no open copy; cited by locator only. R01 rests on the README and the supplier, not on its text.
- Cornut–Jetchev 2013: the publisher's page refused the request and I did not find the preprint; its section numbers (N02) were compared only within the README.
- Kato 2004, Howard 2004, Lapid–Rallis 2003, Guo 1996, Cai–Shu–Tian 2014, Chaiken 1982, Hoffstein–Luo 1997, Monsky 1996, Dokchitser–Dokchitser 2010: not opened; no sampled target rests on them directly.
- The proofs of the preprint: the review checks each statement against the preprint and against the roadmap's own examples, not that the preprint's theorem is correct.

## Source issues

- none

## For the human reviewers

- **Scope.** The source of every target (107 of about 130 locators) is an unrefereed preprint dated 7 October 2026, signed "OpenAI" with no named author; I found no refereed statement of §9.9. Its proof is not checked here.
- **Licence.** The preprint was read from the `openai/math` GitHub repository at the commit the README links, treated as the author's own page; no licence for the text was looked up.
- **Suppliers.** The README asks roadmaps on main for eleven statements they do not have (three from SelmerIwasawaCohomology, seven from HalfIntegralWeightModularForms, one from PadicMeasuresIwasawaAlgebras); no plan file records them, so those roadmaps have not been told.
- **Not tested.** Waldspurger 1981, the source of three of those requests, could not be read; the wording of §8.1 and of the requests was not compared with it.
