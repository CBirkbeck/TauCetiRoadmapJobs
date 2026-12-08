# Review of RationalTwoTorsionTwoConverse (pull request #3403 at b0ef9fd)

**Verdict:** accepted

**Summary.** Accepted: no finding. The head moves the ten supplier requests into the supplier roadmaps as sections (SelmerIwasawaCohomology §§2.12b, 3.15a, 3.15b; HalfIntegralWeightModularForms §§4.8, 4.9, 5.6a, 5.6b; PadicMeasuresIwasawaAlgebras §5.1a), and every use in this README agrees with the section it now cites; the fifteen sampled targets agree with the preprint, and the Checks I recomputed are correct. There are two small corrections (the pull request's description is out of date; the scope paragraph and the supplier contract disagree on who owns the quadratic corank identity) and one format note, none blocking. Scope, licence and the edits to four roadmaps on main are left to the human reviewers.

## C01 — The description still names RankOneConverse as an open supplier and does not say that the pull request now revises four roadmaps on main

A reader of the description expects one new folder and one open dependency, and finds neither. "Depends on #1805 (RankOneConverse)." is out of date: RankOneConverse is on main, and this pull request edits its README (the `*Needs:*` lines of §§3.1, 4.3 and 6.1 and its SelmerIwasawaCohomology contract, where gap:quadratic-abelian-sha is replaced by a citation of §2.12b). The description also leaves out that the head adds SelmerIwasawaCohomology §§2.12b, 3.15a and 3.15b, HalfIntegralWeightModularForms §§4.8, 4.9, 5.6a and 5.6b, and PadicMeasuresIwasawaAlgebras §5.1a, with their scope, dependency and consumer lines; and the title "RationalTwoTorsionTwoConverse: roadmap" names only the new folder.

The text that would be right: drop the dependency sentence, and add one sentence such as "It also adds to roadmaps on main the supplier sections this roadmap consumes: SelmerIwasawaCohomology §§2.12b, 3.15a, 3.15b; HalfIntegralWeightModularForms §§4.8, 4.9, 5.6a, 5.6b; PadicMeasuresIwasawaAlgebras §5.1a; and repoints RankOneConverse's request for the quadratic Weil-restriction comparison to SelmerIwasawaCohomology §2.12b."

## C02 — The scope paragraph says this roadmap owns the quadratic corank identity; §0.5 and the supplier contract say SelmerIwasawaCohomology §2.12b proves it

An implementer cannot tell from the README who proves s₂(A/K) = s₂(A) + s₂(A^(k)). In Scope and ownership (line 4406) the roadmap "owns … the finite-level form of the 2^∞-Selmer corank (§0.1) and its dyadic quadratic corank identity (§0.5), drawn from SelmerIwasawaCohomology §2.12b". In §0.5 (line 250) "The identity is then the corank statement of SelmerIwasawaCohomology §2.12b at p = 2", the Dependencies of Layer 0 call §0.5 "the elliptic case of SelmerIwasawaCohomology §2.12b at p = 2", and the contract (line 4533) says §2.12b supplies "the corank identity at every p". At this head §2.12b does state it: for every p, p = 2 included, the corank of Sel_(p^∞)(A/K) is the sum of those of A and A^χ over F.

What is left to this roadmap in §0.5 is the identification of `A.quadraticTwistOf 0 (-k)` with A^χ and the statement for the finite-level predicate of §0.1. The smallest change is in the scope sentence: for example "the finite-level form of the 2^∞-Selmer corank (§0.1), and the quadratic corank identity in that form for Tau Ceti's twist model (§0.5), whose proof is SelmerIwasawaCohomology §2.12b".

## N01 — The supplier contracts give line numbers of library files

"From Mathlib" and "From Tau Ceti" locate declarations by line ("`LFunction.lean`, lines 79 and 84", "`Selmer/Basic.lean`, line 176", and about twenty more). The two I opened are right at the pin, but a line number moves with the next commit of the library; the declaration's name and file are enough.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 parity (sampled) | y² = x³ − 25x, y² = x³ − 9x | χ₅(−32) = −1, χ₋₃(−32) = +1; OAI Lemma 2.2 (OAI line 183) states (−1)^(s₂) = ε for every A/ℚ | agrees | none |
| §0.6 parameters and filters (sampled) | 3\*, 5\*, 7\*, −15; N = 32 | −3, 5, −7; −15 ≡ 1 mod 4; parameters ≡ 1 mod 4 force class 1 or 5 mod 8; OAI lines 201–219 | agrees | none |
| §1.2 first moment (sampled) | p = 3, 5 for 11a1; a_p = 0, p = 5; general p | N₃ = 15, β₃ = 5/17; N₅ = 35, β₅ = 7/37; 6/31; local factor (1 − 1/p)(1/p + p(p+1)/N_p) rederived; β_p = N_p/(N_p + p²(p+1)) | agrees with OAI Lemma 6.3 (c > 0, β_p = 1/p + O(p⁻²)); explicit c and β_p correct | none |
| §2.3 binary congruences (sampled) | M = 2, (r, b) = (1,2), (1,3), (2,3), b = r ≤ 3 | all tuples over ℤ/4 have x ≠ 0 for (1,2), (1,3); 20000 random for (2,3); z_k = [e_k] has none when b = r | README threshold r(2^(M−1) − 1) is sharper than OAI Lemma 3.4's r(2^M − 1) and correct; digit degree ≤ 2^(j−1) rechecked | none |
| §2.13 transfer (sampled) | b = 1 example of the Check | f₁ = 1 + 2t⁻¹; d = (1 + t − 3t⁻¹) + (−t + 3t⁻¹)[g]; u₁(0) − u₀(0) = −4 | agrees with OAI Lemma 5.17 (OAI lines 2230–2250) | none |
| §3.3 witnesses, partitionable (sampled) | f = (1 + z₁)(1 + z₂) | Δ_(z₁)Δ_(z₂)f = 1; OAI Definition 8.2: clusters with at most one simple vertex, contraction trees, contracted graph a witness | agrees | none |
| §3.6 programs (sampled) | b = 1, T = 0, B = 1 | Q = [[0,0,0],[0,1,1],[0,1,0]], h = (0,0,1), γ_\* = (1,0,1), det Q = 0, adj Q only at (1,1), pairing 1 | agrees with OAI Lemma 8.6 and its example, p. 72 | none |
| §3.10 packets (sampled) | seed ℓ₁, ℓ₂, ℓ₁ + ℓ₂ | total 0; k copies: 3k ≥ 3 vertices containing ℓ₁, ℓ₂ | agrees with OAI Lemma 9.5 (OAI line 3858) | none |
| §3.12 recurrence (sampled) | odd p < 200, \|a\| ≤ 60, a ≡ p + 1 mod 4, s < 40, 2 ≤ m ≤ 8 | all three statements hold in every case; p = 3, a = 2 fails as the Check says | agrees with OAI Lemma 9.11 | none |
| §4.2 integral Kummer condition (sampled) | F_w = ℚ₂; p odd, good reduction | dim B(ℚ₂)/2 = 1 + h⁰, dim H¹(ℚ₂, B[2]) = 2 + 2h⁰; image order 2^(v₂ det(1 − Fr)) | agrees with OAI Lemma 4.5 (any reduction type, p = 2 included) | none |
| §6.1 Heegner sums, ring families (sampled) | conductor 11, k = −7 | −7 ≡ 1 mod 8, −7 ≡ 2² mod 11; χ₋₇(−11) = −1; 2 inert in ℚ(√−3) | agrees with OAI §4, pp. 16–17 (OAI lines 741–784) | none |
| §8.2 Kummer detection (sampled) | M = 4; sign of the filter of h_\* | det C = −1 gives ℓ ≡ 15 mod 16; flipping the sign flips the root number to +1; (D_w h_\*/ℓ) = −1 | agrees with OAI §7.2 and Lemma 7.2 | none |
| §9.0 orientation, good simple primes (sampled) | y² = x³ + x² + 2x; p = 3, 5, 13, 19, 17, 31, 41 | F = ℚ(√−7), F′ = ℚ(√2); #E(𝔽_p) mod 4 = 2, 2, 2, 2, 0, 0, 0 | agrees with OAI (9.6), p. 76, and §9.4, p. 79 | none |
| §9.6 limit odd symbol (sampled) | stage label spaces | ℓ adds at most two places in a quadratic field; finitely many frames per weight bound | agrees with OAI §9.5, p. 81 | none |
| §9.8 corank one (sampled) | steps 1–6 against OAI Prop. 9.14 | companion k fixed before b; s₂(E/K) = 1 + 0; §7.9 then L(E^(k), 1) ≠ 0 gives a(E) = 1 | agrees | none |
| §0.1 and `HasTwoInfinitySelmerCorank` (headline carrier) | n = 0; infinite Selmer group; ℚ₂/ℤ₂ ⊕ ℤ/2 | 1 ≤ 1 ≤ C; `Nat.card` = 0 fails 2^(sn) ≤ 0, so finiteness is forced; 2^(n+1), C = 2 | determines s; uniqueness needs no hypothesis on E | none |
| §0.2 and `hasTwoInfinitySelmerCorank_iff` | Sha[2^∞] = (ℚ₂/ℤ₂)^c ⊕ finite | #Sha[2ⁿ] between 2^(cn) and C·2^(cn); c unique | both directions hold | none |
| §0.5 and `hasTwoInfinitySelmerCorank_baseChange` | y² = x³ − x, K = ℚ(i); k not a square, θ² = k, [K:ℚ] = 2 | θ ∉ ℚ so K = ℚ(θ); twist by −1 isomorphic to A, 0 = 0 + 0; SelmerIwasawaCohomology §2.12b states the corank identity at p = 2 | sound; ownership wording | C02 |
| §9.2, §9.8, §9.9 and the three Lean headlines | y² = x³ − x; continuation F on connected U ∋ 1 | s₂ = 0 with C = 4; statement quantifies over every continuation as Tau Ceti's `BirchSwinnertonDyer` does; Mathlib's `LFunction` uses the minimal model | README and Lean agree with OAI Theorem 1.1, Props. 9.7, 9.14 | none |
| §§5.4, 6.4, 7.1, 7.5, 7.6 against SelmerIwasawaCohomology §§3.15a, 3.15b | X = Spec ℤ[1/2], Σ₀ the odd primes of S_F; M unramified at the removed places | third vertex [W ⊗ Λ → W ⊗ Λ] by 1 − Fr in degrees 1, 2; in §6.4 χ_h is trivial mod 2, in §§7.5–7.6 λ_q(x) = 0 | each use meets the hypotheses of the cited section | none |
| §8.1 against HalfIntegralWeightModularForms §§4.8, 4.9, 5.6a, 5.6b | σ = ±1, k = 1, χ = ψ = ηχ_(−σ), t = D, t′ = D₀ | π_(F_η) ⊗ χ₀⁻¹η_D = π_E ⊗ χ_(σD); a(D)² = ψ(D/D₀)·(L_\*(σD)/L_\*(σD₀))·a(D₀)²; ψ(D/D₀) = z_D² | the route's identities follow from the cited sections | none |
| §§8.4, 8.7 against HalfIntegralWeightModularForms §4.8 | U(\|h_\*\|) on Ξ_M; (U(p) − η(p)V(p))g, p ∤ level | character η_B·(\|h_\*\|/·) needs 4\|h_\*\| \| M_B, available since the primes of h_\* lie in S; level Np, character ψ(p/·), 4p \| Np | sound | none |
| §2.7 against PadicMeasuresIwasawaAlgebras §5.1a | cohomology lines in degrees 1, 2 over Q | det = det(H¹)⁻¹ ⊗ det(H²), so 𝒟 ⊗ Q = H¹ ⊗ (H²)^∨ | sound | none |

- Downstream use: OAI Theorem 1.1 (§9.9), 6 clauses: elliptic curve over ℚ → Mathlib `WeierstrassCurve`, `IsElliptic`; point of order two → `WeierstrassCurve.Affine.Point`; s₂ ≤ 1 → §0.1 with Tau Ceti `WeierstrassCurve.selmerGroup`; analytic order → Tau Ceti `LSeries.IsContinuationOn`, Mathlib `analyticOrderAt`; rank → `Module.finrank`; Sha finite → Tau Ceti `WeierstrassCurve.sha`. It is `analyticOrderAt_eq_finrank_of_twoTorsion` in `Suggested.lean` and elaborates.
- Downstream use: the rank-r 2-converse proposition of CMRankZeroConverse §0.1 at r = 0, 1, 2 clauses: corank of Sel_(2^∞) equal to r → §0.1 (the corank of SelmerIwasawaCohomology §2.11, equal to the predicate's s); analytic rank r → §§9.2, 9.8.
- Source locators checked against the text: the 15 sampled targets (OAI Lemmas 2.2, 3.4, 4.5, 5.16, 5.17, 6.3, 7.2, 8.6, 9.5, 9.11, Definition 8.2, Propositions 9.14 and 6.1–6.2, §§2, 4, 9.1, 9.4, 9.5), with the statements of Theorem 8.3 and Lemmas 9.3–9.4 beside them; all agree in number, page and hypotheses.
- Library declarations opened at the pin: `LSeries.IsContinuationOn`, `WeierstrassCurve.quadraticTwistOf`, `WeierstrassCurve.exists_smul_quadraticTwist_baseChange_eq`, `WeierstrassCurve.selmerGroup`, `WeierstrassCurve.sha`, `WeierstrassCurve.BirchSwinnertonDyer` (Tau Ceti); `WeierstrassCurve.LFunction`, `localEulerFactor` (Mathlib). No library statement matches a declaration of `Suggested.lean`.
- Cross-roadmap citations resolved in this pull request's tree: SelmerIwasawaCohomology §§2.11–2.12b, 2.18–2.23, 3.3, 3.7, 3.14–3.15b, 4.26; HalfIntegralWeightModularForms §§0.3–0.4, 1.1, 2.2, 4.1, 4.5–4.9, 5.6–5.6b; PadicMeasuresIwasawaAlgebras §§5.1, 5.1a; RankOneConverse §4.1; AbelianSchemesAndArithmeticModuli §A6.34; CMRankZeroConverse §0.1; ArithmeticStatisticsPartVI's three named targets.
- Dependency check: `depcheck: 50 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean` at the pins: seven warnings, all `sorry`. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`, `omega`) on a copy: none of the seven theorems closes. The elaborated signatures were compared with the README statements: none lost a binder. `HasTwoInfinitySelmerCorank.unique` is marked in its docstring as a sanity check.
- No file changed outside the five roadmap folders of the pull request.
- Overlap check: read RankZeroOneBSDPartII, CMRankZeroConverse, ModularIwasawaMainConjecturesPartII (main, and CMRankZeroConverse and ModularIwasawaMainConjecturesPartII at their open heads by search); nothing shared. CMRankZeroConverse owns the p-converse proposition and the CM rank-zero converse, which this README cites; no other roadmap, open or on main, plans the 2-converse or declares the finite-level corank predicate, and only this pull request defines the eight supplier sections it cites.
- Source independence: 15 sampled passages and 6 further ones (Conventions on s₂, the routes of §§2.3, 3.6, 8.2, 9.0, 9.6) compared with 1 source, plus a mechanical scan of the whole README against the preprint: no shared run of prose longer than 10 words (a stock phrase), the longer runs being bibliography entries and formulas; largest share OAI, the source of every target (73 parenthesised citations, against a handful for every other source). Contents compared with OAI: Layers 0, 1, 3, 5, 6, 7, 8, 9 draw on OAI §§2, 6, 8, 3, 4, 5, 7, 9 in that order, which is not the preprint's; Layers 2 and 4 have no counterpart section; Layers 5–7 share the order of §§3–5 with a different scope each, and Layer 7's `*Needs:*` lines force it after Layer 6: independent.
- Research link: §9.9 is Theorem 1.1 of OpenAI's preprint of 7 October 2026, a 2-converse to Gross–Zagier (1986) and Kolyvagin (1990), beside Burungale–Tian (2026) for CM curves; with Smith (2026) it gives Goldfeld's density statement for twist families with two-torsion. Rests on the README's references and OAI §1.

## Not verifiable

- Waldspurger 1981 and Shimura 1973: no open copy; they are now cited through HalfIntegralWeightModularForms §§4.8 and 5.6a–5.6b, whose statements were checked only against this README's use and the examples of earlier rounds.
- Lapid–Rallis, Jetchev–Kane, Cornut–Jetchev, Howard, Chaiken: not opened this round; none is in the sample and none is the subject of a remark.
- The proofs of the preprint: the review checks each statement against the preprint and the README's own examples, not that the preprint's theorem is correct.
- The eight sections added to the three supplier roadmaps were read for what this roadmap takes from them; their own review is separate.

## Source issues

- none

## For the human reviewers

- **Scope.** The source of every target is an unrefereed preprint dated 7 October 2026, signed "OpenAI" with no named author (README References, OAI); I found no refereed statement of §9.9. Its proof is not checked here.
- **Licence.** The preprint was read from the `openai/math` GitHub repository at the commit the README links, treated as the author's own page; no licence for the text was looked up.
- **Suppliers.** The pull request adds eight sections to three roadmaps on main (SelmerIwasawaCohomology, HalfIntegralWeightModularForms, PadicMeasuresIwasawaAlgebras) and edits RankOneConverse; this acceptance covers only the new folder and depends on those revisions being accepted.
- **Not tested.** Waldspurger 1981 and Shimura 1973, the sources of the half-integral-weight sections this roadmap consumes, could not be read.
