# Review of RationalTwoTorsionTwoConverse (pull request #3403 at cb18cce)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the request to HalfIntegralWeightModularForms for the operator U(t) is false when t is even (U(2)θ³ is not of level 4), although the roadmap only uses odd t; one added hypothesis repairs it. The finding and the corrections of the previous round are all repaired, every Check and worked example I recomputed is correct, and the fifteen sampled statements agree with the preprint. There are two small corrections and one question, none blocking; scope, licence and the requests to roadmaps on main are left to the human reviewers.

## R01 (P2) — The request for U(t) is false for even t: U(2)θ³ does not have level 4

HalfIntegralWeightModularForms is asked to prove a statement that fails in a case its hypotheses allow, so the request cannot be discharged as written, and §§8.4 and 8.7 rest on it.

The request (Exact supplier contracts, line 4627) reads: "for f ∈ M_(k+1/2)(N, χ) with 4 | N and t | N, U(t)f = Σ a_f(tn)qⁿ lies in M_(k+1/2)(N, χ·(t/·))". Take N = 4, t = 2, f = θ³ = 1 + 6q + 12q² + 8q³ + 6q⁴ + ⋯ ∈ M_(3/2)(4, 1). Then U(2)θ³ = 1 + 12q + 6q² + ⋯. The space M_(3/2)(4) is spanned by θ³ (HalfIntegralWeightModularForms §0.6), and U(2)θ³ has constant term 1 and is not θ³, so it is not of level 4 for any character; besides, (2/·) has conductor 8 and is not a character modulo 4. In weight 1/2 the same happens: U(2)θ = θ(2z), of exact level 8.

Both uses have t odd (t = |h_\*| in §8.4, and odd primes p ∈ U in §8.7), and then 4 | N and t | N give 4t | N. The smallest repair is to ask for the statement under 4t | N (or for odd t), which is what the roadmap consumes.

## C01 — The route of §8.1 uses the form g₀ as if its character were trivial

An implementer who takes g₀ from the supplier with a nontrivial quadratic character cannot continue the route. The existence step (lines 3497–3502) takes from HalfIntegralWeightModularForms §5.6 "an eigenform g₀ of weight 3/2, at some level and character", and concludes that the representation it generates has coefficient at D detecting L(E^(σD), 1). By the roadmap's own ratio request (line 4611), a form of character χ in the component of the newform of E^(−σ) has a(t)² proportional to L(1/2, π_F ⊗ χ₀^(−1)χ_t) with χ₀ = χχ₋₄, which is the central value of E^(σt) ⊗ χ. So the conclusion holds for χ = 1 and names another family of twists otherwise; the final form would then have T(p²)-eigenvalues η(p)χ(p)a_p(E), not η(p)a_p(E).

§5.6 on main says "some S_(k+1/2)(N′, χ′, F)" and does not fix χ′. Saying in the route that g₀ is taken with trivial character, and, if §5.6 is not read as giving that, stating it as what the supplier must provide, would close the step.

## C02 — Four pointers lead to the wrong place

A reader who follows them lands on an unrelated item. In the route of §1.1 (lines 358–359), "square-integrable (§3.6)" and "the Maass–Selberg relations (§5.4)" carry no roadmap name; §3.6 and §5.4 of this README are the address programs and the Euler-factor divisibility, and the Needs line of §1.1 lists AutomorphicSpectralTheory §§2.4–2.6 (residues) and 3.5 (Maass–Selberg relations). In the route of §8.1 (line 3513), "its eigenvalue on unary series is ψ′(p)(1 + p) (§6.3)" points at the characteristic-zero tests, and ψ′ is not defined; the statement is HalfIntegralWeightModularForms §4.5, with ψ′ the character of the unary series. In the locator of §5.4 (line 2385), "§5.4, displays (3.11)–(3.12), p. 14" should read OAI §3.5: the two displays are at OAI lines 633 and 639, in §3.5 on p. 14, and OAI §5.4 is on pp. 42–45.

## Questions for the author

- The twist request (line 4618) puts Σ ν(n)a_f(n)qⁿ at level lcm(N, r²). The usual proof, conjugating Γ₀(M) by the translations by u/r, needs r·cond(χ) | M as well, and this can fail for lcm(N, r²) (v_p(N) = v_p(cond χ) = 2, v_p(r) = 1). Is lcm(N, r², r·cond χ) meant? I did not find a counterexample, and Shimura 1973 could not be read. §8.1 does not use the exact level.

## Verified sound

Earlier round: R01 repaired (lines 3497–3499: "the existence clause of HalfIntegralWeightModularForms §5.6, applied with k = 1 to the newform of E^(−σ) and t = D₀"; the two requests without content are gone and the ratio request now states (H2); residue in C01). C01 repaired ("unit", "even unit bound", "weight" defined at lines 3863 and 4270; A^K stated as an 𝔽₂-valued function over 𝔄(K, S₀); route of §9.3 rewritten in the terms of §§3.8–3.9). C02 repaired at its six places (three more of the same kind are C02 above). N01, N02, N03 repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.6 parameters, root numbers (sampled) | E: y² = x³ − x, h = 5, −3; OAI lines 201–219, pp. 5–6 | χ₅(−32) = (3/5) = −1; χ₋₃(−32) = +1; −15 ≡ 1 mod 4 | sound | none |
| §1.1–1.2 | 11a1 at 3, 5; d = −7 | a₃ = −1, a₅ = 1; N₃ = 15, N₅ = 35; β = 5/17, 7/37; series 4/5, 6/7 | sound | C02 (pointers in 1.1) |
| §1.3 (sampled) | filter (−, 5 mod 8, nonsquare mod 11), D₀ = −3, δ = 97; OAI Prop. 6.1 line 2287, p. 48 | −291 ≡ 5 mod 8, ≡ 6 mod 11 nonsquare; δ > 0 in both branches of RankOneConverse §4.1 | sound | none |
| §2.3 (sampled) | blocks of size 2^(M−1) − 1; z = [e₁] + [e₂]; OAI Lemma 3.4 line 324, Lemma 5.16 line 2217 | only x = 0; values 2, 0, 0, −2, weight-4 digit x₁x₂; source threshold r(2^M − 1), README sharper | sound | none |
| §3.5 (sampled) | path a₀–1–a₁–3–2 over 𝔽₂ and ℤ; OAI Lemma 8.5 line 3443, p. 70 | det Q = 0, adj Q = E₁₁, pairing 1; over ℤ det 2, adj = (1; 4 2; 2 2), pairing 1 | sound | none |
| §3.12 (sampled) | (p, a, κ) = (3, 0, ±1), (3, 0, 0), (5, −2, 1), (3, 2, 1); all odd p < 200, \|a\| ≤ 60; OAI Lemma 9.11 line 4048 | 1, −1, −3, 3, 9; 1, −3, 1, 13, −31, −3, 161; 1, 1, −1, −5; exhaustive run: no failure | sound | none |
| §4.1 (sampled) | Σ = {2}, {2, 3}, M = 𝔽₂; OAI (3.1) line 370, Lemma 3.5 line 375, pp. 8–9 | h¹ = 2, 3; h² = 1, 2; positive complex (1, 0), (2, 1); r₁ − r₂ = rank M from Tate | sound | none |
| §5.4 (sampled) | split multiplicative ℓ; a₃ = 0; OAI §3.4 lines 516–622, §3.5 lines 623–639 | D = 1 − ℓ⁻¹[Fr]⁻¹, D(0) = 1 − 1/ℓ; P_q(1) = #E(𝔽_q)/q; u ∈ 𝒪[G] with exponent 0, source has 2^(C_int) | sound | C02 (locator) |
| §5.6 (sampled), §5.7 | trivial family; M = 1; OAI Thm 3.1 line 275, Thm 3.2 line 279, p. 7 | 0 ≤ v(u₀(0)) ≤ D(h) + C_loc; threshold 2^(M−1) − 1; D(h₀) ≤ B + 2C_loc | sound | none |
| §6.2 (sampled) | Λ₂; n ≥ 2i; OAI Prop. 4.6 line 983, (4.8) | (1 + t)⁴ = 1 in Λ₂; v₂ binom(2ⁿ, j) ≥ n − log₂ i ≥ i; det(1 ± Fr) = (2 ± a_r) + (r − 1) | sound | none |
| §6.3 (sampled) | B = 1, a odd and a = 0; tests (t), (t + 2); OAI Lemma 4.7 line 1068, p. 23 | det(zB − 1) = (z + 1)², t-order 2; vanishes for a = 0; inertia − 1 = t, −2 | sound | none |
| §6.10 (sampled) | OAI Thm 4.14 line 1305, p. 28 | four clauses as source, each with its item (§§2.4–2.5, 6.3, 6.4, 6.5–6.9) | sound | none |
| §8.1 | σ = ±1; Shimura's T(p²) at k = 1; ratio request at t = D₀, t′ = D | χ_(−σ)(p)(−n/p) = (σn/p); a(D)² = ψ(D/D₀)L_\*(σD)/L_\*(σD₀)·a(D₀)²; (−σ)(−D₀) = σD₀ | statement sound | C01 (route) |
| request for U(t) | N = 4, t = 2, f = θ³ and θ | U(2)θ³ = 1 + 12q + 6q² ≠ θ³; U(2)θ = θ(2z), level 8 | false for even t | R01 |
| §8.8 (sampled) | diagonal A, B; OAI Lemma 7.7 line 3095, p. 63 | tr A·tr B = tr AB + det B·tr AB⁻¹; t(1) = 2; (T_q h)[n] = h[qn] for q ∤ n | sound | none |
| §8.9 (sampled) | ρ(τ_p) = diag(1, −1), ρ(φ_p) = diag(λ, μ); OAI Lemma 7.8 line 3125 | both sides −2zλμ; with U(p) = μ the left side would be −2zμ² | sound | none |
| §8.10 | y² = x³ + x² − x, simple q < 4000 | 279 primes; parity of #E(𝔽_q)/2 constant on the 8 classes mod 40 | sound | none |
| §9.0 | y² = x³ + x² + 2x at 3, 5, 13, 19, 17, 31, 41 | #E(𝔽_p) ≡ 2, 2, 2, 2, 0, 0, 0 mod 4; isogenous curve x³ − 2x² − 7x | sound | none |
| §9.3 (sampled) | OAI Lemma 9.8 line 3918, p. 79 | three clauses as source; χ_(k′)(−Nh²) = −1 so root number +1; k′ ≡ 1 mod 8 excludes ℚ(i), ℚ(√−3) | sound | none |
| §9.5 (sampled) | OAI Prop. 9.10 line 3997, p. 80 | 2j(P_h) ≥ 4w(h) + s(h) + s(hk′) − v(L_\*(hk′)) − C ≥ 2w(h) + s(h) − 2A − C′ | sound | none |
| §9.7 | p ≡ 1 mod 8 trivial on E[8] | a_p(E^(k)) ≡ −2 mod 8; (−2 − 1 − p)/4 = −1 − 2m, odd | sound | none |
| §9.9; `analyticOrderAt_eq_finrank_of_twoTorsion`, §§9.2, 9.8 | s = 0, 1; OAI Thm 1.1 line 39, Props 9.7, 9.14 | hypotheses and conclusion as source; one-tactic probe does not close | sound | none |
| `HasTwoInfinitySelmerCorank`, `exists_…`, `.unique`, `…_iff`, `…_baseChange` | n = 0; an infinite group; k = 0, k a square; OAI Lemmas 2.1, 2.2 | 1 ≤ 1 ≤ C; card 0 fails the lower bound; `¬IsSquare k` excludes both; `.unique` marked sanity check | sound | none |

- Source locators checked against the text: the 15 sampled targets and 6 others in OAI (statement, page, hypotheses); all agree except the section number in the locator of §5.4 (C02).
- Library declarations opened at the pins: 29 with the file and line the contracts give (22 Tau Ceti, 7 Mathlib), all agree; 17 further Tau Ceti and 16 further Mathlib names found by search; Mathlib has no Cauchy–Binet formula, as stated.
- Cross-roadmap citations resolved: RankOneConverse §4.1 (open), CMRankZeroConverse §§0.1, 4.3, HalfIntegralWeightModularForms §§4.5, 4.6, 5.6, MetaplecticAutomorphicForms §7.49, AutomorphicSpectralTheory §§2.6, 2.8, 3.5, 3.6, 5.4, EffectiveClassNumbers §2.3; twelve supplier folders confirmed on main.
- Dependency check: `depcheck: 35 roadmaps, 299 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: seven warnings, all `sorry`; no `set_option`, no sorried data; the nine elaborated signatures compared with the README, no difference and no lost binder.
- One-tactic probe (`rfl`, `simp`, `simp` with the two definitions unfolded, `infer_instance`, `exact?`) on the seven theorems: none closes. Headlines §§9.2, 9.8, 9.9 stated; §§5.5, 5.7, 7.4, 7.9, Layer 8 and §0.3 named in the docstring as not statable.
- Overlap check: read RankZeroOneBSDPartII, RankOneConverse, KatoEulerSystems, CMRankZeroConverse, HeegnerPointEulerSystems, ModularIwasawaMainConjecturesPartII; nothing shared (the three converse roadmaps exclude p = 2 or own the CM rank-zero case, named in Scope; no `Suggested.lean` on main declares either definition).
- Source independence: 17 passages compared with 1 source (OAI) and both texts searched for shared runs of 7 words or more; none shared beyond formulas (longest prose run 10 words, five times); largest share OAI, 98 of about 128 locators; contents compared with OAI: Layers 2 and 4 have no counterpart, Layers 1 and 3 are out of its order, Layers 5–9 take the remainder of its §§3, 4, 5, 7, 9 in the order the dependency lines force (4 → 5 → 8, 6 → 7 → 9): independent.
- Research link: §9.9 is Theorem 1.1 of OpenAI's preprint of 7 October 2026, a 2-converse to Gross–Zagier (1986) and Kolyvagin (1990), beside Burungale–Tian (2026) for CM curves; with Smith (2026) it gives Goldfeld's density statement for twist families with two-torsion. Rests on the README's references and OAI §1.

## Not verifiable

- Waldspurger 1981 (Corollaire 2 and the end of its proof, pp. 483–484; (H2), p. 378): no open copy. The description of (H2) and of its removal agrees with OAI lines 2650–2651 and was not read in the original.
- Shimura 1973 (the level of twists and of U(t)): paywalled; R01 rests on the computation above, the question on the standard argument.
- Cornut–Jetchev 2013: not in the cache and not fetched; its section numbers were compared only within the README.
- Kato 2004, Howard 2004, Lapid–Rallis 2003, Guo 1996, Cai–Shu–Tian 2014, Chaiken 1982, Hoffstein–Luo 1997, Monsky 1996, Dokchitser–Dokchitser 2010, Jetchev–Kane 2011: not opened this round; no sampled target rests on them directly.
- The proofs of the preprint: the review checks each statement against the preprint and against the roadmap's own examples, not that the preprint's theorem is correct.

## Source issues

- none

## For the human reviewers

- **Scope.** The source of every target (98 of about 128 locators) is an unrefereed preprint dated 7 October 2026, signed "OpenAI" with no named author; I found no refereed statement of §9.9. Its proof is not checked here.
- **Licence.** The preprint was read from the `openai/math` GitHub repository at the commit the README links, treated as the author's own page; no licence for the text was looked up.
- **Suppliers.** The README asks roadmaps on main for nine statements they do not have (three from SelmerIwasawaCohomology, five from HalfIntegralWeightModularForms, one from PadicMeasuresIwasawaAlgebras); no plan file records them, so those roadmaps have not been told.
- **Not tested.** Waldspurger 1981 and Shimura 1973, the sources of the five half-integral-weight requests, could not be read; the wording of those requests was not compared with them.
