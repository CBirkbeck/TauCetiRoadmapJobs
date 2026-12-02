# Review of RationalTwoTorsionTwoConverse (pull request #3403 at cb18cce)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous round is repaired: the two requests to HalfIntegralWeightModularForms that named a theorem of Waldspurger without stating it are gone, §8.1 now takes existence from §5.6 of that roadmap as it stands on main, and the remaining ratio request states its hypotheses and conclusion. Every Check and worked example I recomputed is correct, the fifteen sampled statements agree with the preprint at their locators, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking; the standing of the preprint, its licence, the requests made to roadmaps on main and the unread Waldspurger paper are left to the human reviewers.

## C01 — Three section pointers in the routes of §1.1 and §8.1 lead to unrelated sections

A reader who follows them lands on combinatorics or on local tests instead of the fact used. In the route of §1.1 (lines 358–359): "The residue E₋₁(φ) is square-integrable (§3.6), and taking residues in the Maass–Selberg relations (§5.4)". Here §3.6 is "Singular and nonsingular programs" and §5.4 is "Divisibility with the Euler factors at the primes of the family". The sections meant are those of AutomorphicSpectralTheory named in the same paragraph and in the *Needs:* line of §1.1: its §2.6, "Polar hyperplanes and ordered Eisenstein residues", and its §3.5, "Exact cuspidal Maass–Selberg relations" (its §3.6 and §5.4 are other subjects).

In the route of §8.1 (line 3513): "its eigenvalue on unary series is ψ′(p)(1 + p) (§6.3)". Here §6.3 is "Characteristic-zero and residual tests". The eigenvalue ψ(p)(1 + p) of T(p²) on the theta subspace is HalfIntegralWeightModularForms §4.5 (README on main, line 983), which the *Needs:* line of §8.1 already lists.

Writing "AutomorphicSpectralTheory §2.6", "AutomorphicSpectralTheory §3.5" and "HalfIntegralWeightModularForms §4.5" at the three places repairs them. They are the same kind of slip as the pointers corrected after the previous round, which are all right now.

## C02 — The locator of §5.4 gives the wrong section of the preprint for displays (3.11)–(3.12)

The locator of §5.4 (lines 2385–2386) reads "OAI §3.4, pp. 11–14, and §5.4, displays (3.11)–(3.12), p. 14". Displays (3.11) and (3.12) are on p. 14, but in §3.5 of the preprint, "The determinant and its central specialization" (OAI lines 623–639); its §5.4 is "The universal correction and bounded clearing", p. 42 (OAI line 2015). "§3.5" in place of "§5.4" is the repair.

## C03 — The description names one dependency, while the README also rests on nine statements requested of three roadmaps on main

The description says "Depends on #1805 (RankOneConverse)" and that "the rest is specified in the README". The README's supplier contracts also ask for nine statements that their owners do not state: five of HalfIntegralWeightModularForms (the ratio identity of its §5.6 for every even character, and the twist, U(t), V(t) and coefficient-conjugation operators; its README on main has §5.6 for trivial character only and none of the four operators), three of SelmerIwasawaCohomology (the change of support at the level of Selmer complexes, the Weil-restriction identification of Selmer groups and Sha, the j_* localization triangle) and one of PadicMeasuresIwasawaAlgebras (the cohomology determinant of a perfect complex). Layers 2 and 5–8 use them, so a maintainer of those roadmaps should learn of them from the description.

One sentence would do, for example: "The README requests nine statements from roadmaps on main (five from HalfIntegralWeightModularForms, three from SelmerIwasawaCohomology, one from PadicMeasuresIwasawaAlgebras); they are listed under Exact supplier contracts."

## N01 — A page in the locator of §9.0

"OAI §9.1, pp. 76–77" (line 4127): the orientation, the good simple primes and the donors are Lemma 9.2 and the paragraph after it, all on p. 76 (OAI lines 3769–3791); p. 77 is §9.2 of the preprint.

## Verified sound

Previous round. R01 (two requests naming a theorem of Waldspurger without a statement): repaired. The requests for Flicker's criterion and for the existence clause are removed (contracts, lines 4607–4633; Layer 8 Dependencies, lines 4080–4082); the route of §8.1 reads "the existence clause of HalfIntegralWeightModularForms §5.6, applied with k = 1 to the newform of E^(−σ) and t = D₀, gives an eigenform g₀" (lines 3497–3500), which that §5.6 states on main (lines 1259–1262); the ratio request now has its hypotheses and conclusion and says what (H2) is (lines 4607–4616). C01 (undefined terms in Layer 9): repaired; "unit", "even unit bound", "odd unit bound" defined in §8.6 (lines 3863–3864), weight of a graph datum in §9.6, A^K typed over 𝔄(K, S₀) in §9.7, route of §9.3 rewritten in the terms of §§3.8–3.9. C02 (five stale pointers and the Cauchy–Binet sentence): repaired as listed; three further pointers of the same kind are C01 above. N01 (broken sentence of §7.6), N02 (Cornut–Jetchev sections, now §§4.6, 4.8–4.10 in both places), N03 (CMRankZeroConverse §4.3 named in §0.5): repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1; `HasTwoInfinitySelmerCorank`, `exists_…`, `.unique` | y² = x³ − x; ℚ₂/ℤ₂ ⊕ ℤ/2; infinite group | #Sel_(2ⁿ) = 4·1·1; 2ⁿ⁺¹ ≤ 2·2ⁿ; `Nat.card` = 0 makes the predicate false | sound | none |
| §0.2; `hasTwoInfinitySelmerCorank_iff` | both directions; Φ finite | #Sel_(2ⁿ) = #(A(ℚ)/2ⁿ)·#Sha[2ⁿ]; 2^(cn) ≤ #Sha[2ⁿ] ≤ #Φ·2^(cn) | sound | none |
| §0.5; `hasTwoInfinitySelmerCorank_baseChange` | k = −1; P = (i, 1 − i); k = 0, 4 | (1 − i)² = −2i = i³ − i; slope −(1 + i), x(2P) = 0; t = 0, n = −k gives D = 4k; squares excluded | sound | none |
| §0.6 (sampled) | E^(5), E^(−3) of y² = x³ − x; OAI lines 201–215, pp. 5–6 | χ₅(−32) = χ₅(3) = −1; χ₋₃(−32) = (−1)(−1) = +1; −15 ≡ 1 mod 4 | sound | none |
| §0.7 | y² = x³ + x at 3, 5 | t₃ = 1, t₅ = 2, w(−15) = 3/2 | sound | none |
| §1.1 | 11a1, d = −7; a₃ = −1 | χ₋₇(−11) = (−1)(+1) = −1; factors 3/5 and 1 | sound | C01 (pointers) |
| §1.2 | 11a1 at 3, 5; a₅ = 0 | N₃ = 15, β₃ = 15/51; N₅ = 35, β₅ = 7/37; 36/186 = 6/31; 30/35 = 6/7 | sound | none |
| §1.3 (sampled) | D₀ = −3, δ = 97; OAI Prop. 6.1 line 2287, p. 48; RankOneConverse §4.1 | −291 ≡ 5 mod 8, ≡ 6 mod 11 nonsquare; 97 ≡ 1 mod 8, 1 mod 3, 9 mod 11; δ > 0 in both branches used | sound | none |
| §2.3 (sampled) | (r, b, M) = (1, 1, 2), (1, 2, 2); OAI Lemma 3.4 line 324, Lemma 5.16 line 2217 | z = [e₁]: −1 ≢ 1 mod 4; differences 2(b+d), 2(c+d), 2(b+c) not all ≡ 2; degree sum Σ2^(j−1) = 2^(M−1) − 1 | sound; sharper than source, which is recovered | none |
| §2.9 | D = (2 4; 1 2) | Dz = 0, λD = 0, zλ = (2 −4; −1 2) = adj D | sound | none |
| §2.11, §2.13 | A = tI, E = J; f = 1 + t⁻¹ − t⁻¹[g] | B⁻¹ = t⁻¹I − 2J/(t(t + 2m)); f₁u₁ = 1 + 2t − 6t⁻¹ = d₁; L + 2 tests | sound | none |
| §3.2 | (3, 7) over ℚ; 5, 13 over ℚ(i), i ≡ 5 mod 13, i ≡ 3 mod 5 | 1 + 0 = ⟨3, 7⟩; π ≡ 7 nonsquare, π̄ ≡ 10 square; reverse 4, 2 | sound | none |
| §3.5 (sampled), §3.6 | path a₀–1–a₁–3–2; OAI Lemma 8.5 line 3443, p. 70 | Q = [[0,0,0],[0,1,1],[0,1,0]], det 0, adj = E₁₁, pairing 1; over ℤ det 2 | sound | none |
| §3.12 (sampled) | OAI Lemma 9.11 line 4048, pp. 81–82; general identity | d₁ − d₀ = a² − aκ − 2a + 2κ + 1 − p ≡ (p − 1)(p − κ) ≡ 0 mod 4 | sound | none |
| §4.1 (sampled) | OAI (3.1) line 370, Lemma 3.5 line 375, pp. 8–9 | source: perfect, base change, real class; README (a)–(d) with rank r₁ − r₂ = rank M | sound; (c), (d) sharper than source | none |
| §4.4 | q = 1 + 2^i; ℓ = 7; (−3, −3)₃ | v₂ binom(q, 2) = i − 1; 48 = 2⁴·3; symbol (−1)·(−1/3)² = −1 | sound | none |
| §5.2 | n = 1, 2 | f₁(−1) = −1, f₂(−1) = 1 − 4 + 2 = −1 | sound | none |
| §5.4 (sampled) | OAI §3.4 lines 516–622, (3.11)–(3.12) lines 633–639 | (3.9) is (d); u_x ∈ Λ[1/2]; source has 2^(C_int)u ∈ Λ[G], README u ∈ Λ[G] with φ_E integral | sound | C02 (locator) |
| §5.6 (sampled), §5.7 | OAI Thms 3.1, 3.2, lines 275–290; proofs lines 718–734, p. 16 | 0 ≤ v(u₀(0)) ≤ D(h) + C_loc; M > B + C_loc, b > 2^(M−1) − 1; D(h₀) ≤ B + 2C_loc | sound | none |
| §6.2 (sampled) | Λ₂; OAI Prop. 4.6 line 983, pp. 21–23 | (1 + t)² = 1 + 2t, (1 + t)⁴ = 1; n ≥ i + log₂ i suffices, 2i does; det(1 ± Fr) = 1 ± a + r | sound | none |
| §6.3 (sampled) | B = 1; OAI Lemma 4.7 line 1068, p. 23 | det(zB − 1) = z² + (tr B)z + 1; (z + 1)² of t-order 2 for a odd | sound | none |
| §6.9, §6.10 (6.10 sampled) | b(τwτw); OAI Thm 4.14 line 1305, p. 28 | b(τ) + τb(w) + τb(τ) + b(w) = (1 + τ)b(w); four items as source | sound | none |
| §7.1, §7.5 | ℓ = 3; X² = aX − ℓ | (σ − 1)D = 3 − σ − σ² − σ³; (X − a)(aX − ℓ − 1) = a − (ℓ + 1)X; l_q ≡ e_q² mod 2 | sound | none |
| §8.1 | Shimura's relation; ratio identity at χ = ψ | ψ(p)(−n/p) = η(p)(σn/p); χ₀⁻¹χ_t gives E^(σD) for σ = ±1; ψ(D/D₀) = η(y_D)² | sound | C01 (pointer) |
| §8.3 | N = 1, ℓ = 11, ℚ(√−23); JK Lemma 2.2 line 236 | (−23/11) = −1; 2·3 = 6 classes; double-coset description as JK | sound | none |
| §8.8 (sampled) | OAI Lemma 7.7 line 3095, p. 63 | t(u)t(v) = t(uv) + t(uv⁻¹), t(1) = 0 mod 𝔪; (T_q h)[n] = h[qn] for q ∤ n | sound | none |
| §8.9 (sampled) | diag matrices; OAI Lemma 7.8 line 3125, pp. 63–64 | differences −2zμ and −2z; both sides −2zλμ | sound | none |
| §9.0 | y² = x³ + x² + 2x at 3, 17 | discriminants −7 and 32; #E(𝔽₃) = 6 ≡ 2 mod 4; 17 inert in ℚ(√−7), split in ℚ(√2) | sound | N01 (page) |
| §9.3 (sampled) | OAI Lemma 9.8 line 3918, p. 79 | three clauses as source; \|hk′\| ≡ 3 mod 4, total nonzero; k′ ≡ 1 mod 8 | sound | none |
| §9.5 (sampled), §9.8 step 5 | OAI Prop. 9.10 line 3997, p. 80 | 2j(P_h) ≥ 4w − 2w(hk′) + s − C ≥ 2w + s − 2A − C; 2j_h(k) ≤ 4w + C | sound | none |
| §9.7 | p ≡ 1 mod 8 trivial on E[8] | a_p ≡ 2, a_p(E^(k)) ≡ −2 mod 8; (−2 − 1 − p)/4 odd | sound | none |
| §9.2, §9.8, §9.9; the three Lean statements | s = 0, 1; OAI Thm 1.1 line 39 | hypotheses and conclusion as source; continuation clause as `WeierstrassCurve.BirchSwinnertonDyer` (Statement.lean 72) | sound | none |

- Source locators checked against the text: the 15 sampled targets and 6 others in OAI, 1 in JK (arXiv v1); all agree except the section number of C02 and the page of N01.
- Library declarations opened at the pins: 22 in Tau Ceti (the 20 with file and line in the contracts, all at the lines given; `quadraticTwistOf`, Basic.lean 164; `IsContinuationOn`, Continuation.lean 60) and 7 in Mathlib (`LFunction.lean` 79, 84; `Order.lean` 49, 63; `FundamentalDiscriminant.lean` 41; `Torsion/Basic.lean` 971; `ChevalleyWarning.lean` 110); Mathlib has no Cauchy–Binet declaration.
- Cross-roadmap citations resolved: RankOneConverse §4.1 and its request quadratic-abelian-sha (open head); HalfIntegralWeightModularForms §§0.3, 0.4, 1.1, 2.2, 4.1, 4.5–4.7, 5.6; SelmerIwasawaCohomology (13 headings); PadicMeasuresIwasawaAlgebras §§4.1, 4.3, 4.6, 5.1, 5.2; AutomorphicSpectralTheory §§1.2, 2.4–2.6, 2.8, 3.5; CMRankZeroConverse §§0.1, 4.3; MetaplecticAutomorphicForms §7.49; the scope lines of LaplacianSpectraAndSpanningTrees and DirectedMatrixTreeAndBEST. No citation is found nowhere.
- Dependency check: `depcheck: 35 roadmaps, 299 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` at the pins: seven warnings, all `sorry`; no `set_option`, no sorried data; the nine elaborated signatures agree with the README statements.
- One-tactic probe (`rfl`, `simp`, `simp` with the two definitions unfolded, `infer_instance`, `aesop`, `omega`, `exact?`, each required to close the goal) on the seven theorems: none closes. Headlines: §§9.2, 9.8, 9.9 stated; §§5.5, 5.7, 7.4, 7.9, Layer 8 and §0.3 named in the docstring as not statable; `.unique` is marked as a sanity check.
- Overlap check: read RankZeroOneBSDPartII, RankOneConverse, KatoEulerSystems, EulerSystemsAndKolyvaginSystems, ArithmeticGaloisDuality, CMRankZeroConverse, HeegnerPointEulerSystems, ModularIwasawaMainConjecturesPartII; nothing shared (converses at p = 2 are excluded by RankOneConverse and RankZeroOneBSDPartII; the CM doubling of coranks is CMRankZeroConverse §4.3, cited in §0.5; the all-minors matrix-tree theorem is out of scope of the three spanning-tree roadmaps, owner here).
- Source independence: 24 passages compared with 2 sources (OAI, JK), and both texts searched for shared runs of 8 words or more; none shared beyond formulas and bibliography (longest prose run 10 words); largest share OAI, 105 of about 138 locators; contents compared with OAI: Layers 2 and 4 have no counterpart, Layers 1 and 3 are out of its order, Layers 5–9 take its §§3, 4, 5, 7, 9 in the order the dependency lines force (4 → 5 → 8, 6 → 7 → 9): independent. Waldspurger 1981 could not be read.
- Research link: §9.9 is Theorem 1.1 of OpenAI's preprint of 7 October 2026, a 2-converse to Gross–Zagier (1986) and Kolyvagin (1990), beside Burungale–Tian (2026) for CM curves; with Smith (2026) it gives Goldfeld's density statement for twist families with two-torsion. Rests on the README's references and OAI §1.

## Not verifiable

- Waldspurger 1981 (Corollaire 2 and the end of its proof, pp. 483–484; condition (H2), p. 378): the sources service finds no legal copy. The sentence of the ratio request that says what (H2) is and that the proof needs it only across square classes at 2 was not compared with the text.
- Cornut–Jetchev 2013: not opened; its section numbers were compared only within the README.
- Kato 2004, Howard 2004, Lapid–Rallis 2003, Guo 1996, Cai–Shu–Tian 2014, Chaiken 1982, Hoffstein–Luo 1997, Monsky 1996, Dokchitser–Dokchitser 2010: not opened; no sampled target rests on them directly.
- The proofs of the preprint: each statement is checked against the preprint and against the roadmap's own examples, not that the preprint's theorem is correct.

## Source issues

- none

## For the human reviewers

- **Scope.** The source of every target (105 of about 138 locators) is an unrefereed preprint dated 7 October 2026, signed "OpenAI" with no named author; I found no refereed statement of §9.9. Its proof is not checked here.
- **Licence.** The preprint was read from the `openai/math` GitHub repository at the commit the README links, treated as the author's own page; no licence for the text was looked up.
- **Suppliers.** The README asks roadmaps on main for nine statements they do not have (C03); no plan file records them, so those roadmaps have not been told.
- **Not tested.** Waldspurger 1981, the source of the one remaining request to HalfIntegralWeightModularForms, could not be read; the account of his condition (H2) in the supplier contracts (README lines 4612–4616) rests on the author's reading.
