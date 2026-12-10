# Review of KatoEulerSystems (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 66 changed lines since `9c39f15`. I checked the new section 4.10 (H⁰ = H² = 0, dim H¹ = 2 and dim H¹_f = 1 for `V_λ(f)(r)`, `1 ≤ r ≤ k − 1`) against Kato Proposition 14.12 and against each of the seven supplier sections it cites, recomputed its proof route and its four Checks on the Tate curve and at both ends of the range, and read the rewritten scope sentence and the three added list lines against the roadmaps they name. There are no findings: the statement, the route and every Check are correct. The earlier review had no findings either; this folder has not changed since, so its four small corrections and one format note still stand and are repeated below, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contracts still list EllipticCurveModularityPartII, although the revised scope sentence makes it a consumer, so the two roadmaps list each other as suppliers

A reader going by the supplier contracts sees supply running both ways between this roadmap and EllipticCurveModularityPartII. The rewritten sentence in Scope and ownership (lines 2989–2990) says that roadmap's §6.0e "consumes their weight-two case from 2.0", and at this head its §6.0e *Needs:* line cites this roadmap's §§2.0, 4.1, 5.1 and 5.3. Yet the subsection `### From EllipticCurveModularityPartII` (line 3314) still stands under Exact supplier contracts.

No statement here depends on that roadmap: the *Needs:* line of 7.9 (lines 2881–2884) does not name it, and 7.9 (lines 2737, 2746) and the scope paragraph (line 2997) mention §6.0e only as the owner of the case `K = ℚ`, `χ = 1`. So the entry is misfiled, not a circular proof. The smallest repair: move the content of that subsection into Scope and ownership, where line 2997 already says the same, and name EllipticCurveModularityPartII §6.0e under Downstream consumers as a user of §§2.0, 4.1, 5.1 and 5.3.

## C02 — The new downstream entry places CMRankZeroConverse's use of 4.10 for f and f* in its §1.4, but that use is in its §1.2

The line reads "`CMRankZeroConverse` uses in its §1.4 the local dimensions of 4.10 for f and `f*`" (line 2923). In CMRankZeroConverse on `main`, §1.2 uses the local dimensions "for both W and W′" and its *Needs:* line names the central local-dimension contract of this roadmap; §1.4 uses them for W alone (the quotient `H¹/H¹_f` of dimension 2 − 1 = 1). "in its §§1.2 and 1.4" would be accurate.

## C03 — The dependency between 4.10 and Layer 7 is recorded in neither direction

4.10 calls itself "the local computation quoted in the proof of blochKatoSelmer_finite (7.9)", but the proof in 7.9 still cites Kato Proposition 14.12 directly (line 2678) and its *Needs:* line (line 2881) does not list 4.10. Conversely the Checks of 4.10 use 7.2 (the support of the local term) and 7.9 (abelianBlochKatoComparison and `T_pE = T(1)`), and its *Needs:* line lists neither. Add 4.10 to the *Needs:* line of 7.9, and in 4.10 mark 7.2 and 7.9 as used by the Checks only, since listing them as needs would make a cycle with 7.9.

## C04 — Two sentences of the description do not fit this folder

The description says "Two existing sentences of suppliers are corrected", and its note of that name then lists three; the third is this roadmap's sentence on EllipticCurveModularityPartII (line 2990), which changes because that roadmap now cites 2.0, not because a new unit makes it incomplete. Right would be: "Three existing sentences of suppliers are corrected: two because a new unit makes them incomplete, and KatoEulerSystems' sentence on EllipticCurveModularityPartII because that roadmap now cites §2.0."

The account of skipped identifiers ("a number that already occurs in the same README inside a source locator") does not describe §4.10, which follows 4.7. Here 4.8 and 4.9 occur only as other roadmaps' section numbers (AutomorphicGaloisRepresentations §4.8 at lines 1399 and 3180, SelmerIwasawaCohomology §4.9 at lines 2630 and 2680). Adding "or as another roadmap's section number" would cover it.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight with ℚ_p(1) of weight +1

In line 1623, "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights by `2r`".

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.10, H⁰ = 0 | k=2, r=1, Tate curve | HT degrees of V: −1, 0; ker N has φ = p⁻¹, weight −2; an invariant needs weight 0 | holds |
| 4.10, H⁰ = 0 | k=2, r=1, N=0 | weight k−1−2r = −1 ≠ 0 | holds |
| 4.10, H⁰ = 0 | k=3, r=1, N=0 | weight 2−2 = 0 allowed, but HT degrees −1, 1 exclude 0 | holds; both steps needed |
| 4.10, H⁰ = 0 | r=0, Tate curve (outside range) | V_λ(f) = V_pE(−1) has sub ℚ_p; H⁰ ≠ 0 | lower end sharp |
| 4.10, H² = 0 | k=2: r=1 and r=2 | dual V(f*)(k−r): r=1 gives V_pE, H⁰ = 0; r=2 gives V_pE(−1), H⁰ = ℚ_p | holds; upper end sharp |
| 4.10, dim_E H¹ = 2 | any f, r in range | PadicHodgeRegulators §1.5: 1·2[E:ℚ_p] + 0 + 0 over ℚ_p; over E: 2 | holds |
| 4.10, dim_E H¹_f = 1 | r=1..k−1; r=0; r=k | Fil⁰D_dR(V) = F^r: line (quotient 1); r=0: all (0, plus h⁰); r=k: zero (2) | holds exactly in range |
| 4.10, central twist | k=4, r=2 | HT degrees −2, 1; weights −1 (N=0) or −2 (ker N) | H⁰ = 0 |
| 4.10 against Kato 14.12 | hypotheses | Kato: `1 ≤ r ≤ k−1` only, (1) dim 2, (2) dim 1, (3) H^q = 0 for q ≠ 1 | same statement |
| Check 1 | E/ℚ, r=1 | E(ℚ_p) ⊗ ℚ_p of dimension 1; H¹_f a line; 2 − 1 = 1; Weil pairing gives H² dual to H⁰ = 0 | true |
| Check 2 | Tate curve | sub ℚ_p of V_pE(−1); H²(V_pE(1)) dual to H⁰(V_pE(−1)) = ℚ_p | true |
| Check 3 | Tate curve, D_st(V_pE) | φ-eigenvalues 1, p⁻¹; Nφ = pφN sends φ=1 to φ=p⁻¹; ker N weight −2 = −k | true |
| Check 4 | split multiplicative, k=2 | κ⁻²χ = κ⁻¹ forces κ = χ of finite order; κ surjects onto ℤ_p^×; H⁰(ℚ_p(μ_(p^∞)), V_pE) ⊇ ℚ_p(1) | true; agrees with 7.2 |
| scope sentence, line 2990 | EllipticCurveModularityPartII §6.0e at this head | its *Needs:* cites this roadmap's §§2.0, 4.1, 5.1, 5.3 | true; see C01 |
| downstream line, line 2923 | CMRankZeroConverse §§1.2, 1.4 on main | §1.2: W and W′; §1.4: W only | see C02 |
| `ellipticCyclotomicFiniteGeneration` (unchanged) | m = 1 | the adjoined set is {1}; the field is ℚ; statement is Mordell–Weil | consistent with 7.9's Check |
| `ellipticCharacterPoints_finite` (unchanged) | m = 1, χ trivial | part is E(ℚ); F(1) = L(E,1) | consistent with 7.9 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | AutomorphicGaloisRepresentations §1.5 | yes, main | yes: cohomological `M_g` with geometric polynomial `X²−a_pX+ψ(p)p^(k−1)`, top Hodge line | type (k, k−2) from its Conventions table |
| 4.10 | AutomorphicGaloisRepresentations §4.5 | yes, main | yes: classical `k ≥ 2` branch at every `λ ∣ p`, potentially semistable with full WD parameter | no reduction hypothesis |
| 4.10 | AutomorphicGaloisRepresentations §7.2 | yes, main | yes: pure of weight w+1; for N ≠ 0 kernel weight w; includes `D_pst` | w = k−2 gives k−1 and k−2 |
| 4.10 | PadicHodgeRegulators §0.1 | yes, main | yes: twist by r moves Fil by r and φ by p^(−r) | see N01 |
| 4.10 | PadicHodgeRegulators §1.1 | yes, main | yes: H¹_f over a finite extension of ℚ_p | |
| 4.10 | PadicHodgeRegulators §1.5 | yes, main | yes: both dimension formulas, K/ℚ_p finite, V de Rham | de Rham by §4.5 |
| 4.10 | ArithmeticGaloisDuality §D7.4 | yes, main | yes: derived local Tate duality for finite-type modules over a complete local ring | rational case by scalar extension |

- Source locators checked against the text: 4, all in Kato2004: Proposition 14.12 (lines 4832–4849, printed pp. 241–242); (14.10.1) (lines 4793–4796); Theorem 12.5(3) with (12.5.1) (lines 4077–4084, p. 222); the use of 14.12 in 14.13 (line 4889).
- Seeded sample: none of the fifteen targets lies in, or is affected by, the changed passages.
- Roadmap sections opened: AutomorphicGaloisRepresentations Conventions, §§1.5, 4.5, 7.2; PadicHodgeRegulators Conventions, §§0.1, 1.1, 1.5; ArithmeticGaloisDuality §D7.4; CMRankZeroConverse §§1.2, 1.4 and its contract on this roadmap; EllipticCurveModularityPartII §6.0e and its contracts at this head; this roadmap's Conventions, §§3.1, 7.2, 7.9.
- Cross-roadmap citations resolved: 7 in the *Needs:* line of 4.10 and 2 in the changed list lines; all on `main`, all earlier than this roadmap in the merge order.
- Record: no layer, item or heading of the merge-base README is removed or retitled; the one changed old line is in Scope and ownership. No file outside the pull request's own folders changes.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 160 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the diff): only `declaration uses sorry`, at lines 50 and 75; the three elaborated signatures agree with 7.3 and 7.9.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach, SelmerIwasawaCohomology; nothing shared. The only other roadmap that names Kato Proposition 14.12 for these dimensions is CMRankZeroConverse, as its contract on this roadmap, which 4.10 states. Conflicts of this head with other open pull requests were not trial-merged here; the overlap listing reports none in this folder.

Downstream use: CMRankZeroConverse §§1.2 and 1.4, central local dimensions, 6 clauses: f and f* newforms of weight k → 4.10 (its remark on f*); every p and λ → 4.10's hypotheses; r = k/2 in `[1, k−1]` → 4.10's range; H⁰ = H² = 0 → 4.10; dim H¹ = 2, dim H¹_f = 1 → 4.10; κ⁻¹ ≠ κ⁻²χ at bad primes in weight two → 4.10 Check 4 with 7.2.

Source independence: 5 passages compared with 1 source (changed passages only: the statement of 4.10 against Kato 14.12; its H² step against (14.10.1); its H¹_f step against the proof on p. 242; Check 4 against 12.5(3); the scope sentence against 8.9–8.11), none shared beyond formulas and standard terms; 4.10's route (Hodge–Tate degrees and weight–monodromy) is not Kato's, who deduces the vanishing from 12.5(3). Largest share Kato2004, the large majority of the README's locators. Contents not compared: the diff adds no layer.

Research link: 4.10 is the local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups in 7.9; CMRankZeroConverse uses it toward the rank-zero p-converse of Burungale–Tian (2025), cited in this README. Rests on the README and Kato2004 §14.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
