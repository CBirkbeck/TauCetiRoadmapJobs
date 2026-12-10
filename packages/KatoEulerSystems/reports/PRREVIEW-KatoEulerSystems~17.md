# Review of KatoEulerSystems (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 66 changed lines since `9c39f15`. I checked the new section 4.10 (Kato Proposition 14.12: H⁰ and H² vanish, dim H¹ = 2 and dim H¹_f = 1 for `V_λ(f)(r)`, `1 ≤ r ≤ k − 1`) against Kato's text and against each supplier section it cites. I recomputed its proof route and its four Checks on the Tate curve and at the endpoints of the range, and read the rewritten scope sentence on EllipticCurveModularityPartII and the added list lines. There are no findings. The statement, the Hodge–Tate and weight–monodromy route and every Check are correct. There are four small corrections, none blocking. The first: this roadmap still lists EllipticCurveModularityPartII as a supplier, while the change makes that roadmap a consumer of 2.0. The others are a misplaced section number in the new downstream line, the unrecorded link between 4.10 and 7.9, and two description sentences that do not fit this folder. There is one format note. Nothing is left for a human to decide.

## C01 — The supplier contracts still list EllipticCurveModularityPartII, although the revised scope sentence makes it a consumer of 2.0, so the two roadmaps now list each other as suppliers

A reader or tool going by the supplier contracts now sees supply running both ways between this roadmap and EllipticCurveModularityPartII, against the single direction of supply. The rewritten sentence in Scope and ownership (lines 2989–2990) says EllipticCurveModularityPartII §6.0e "consumes their weight-two case from 2.0". At this head, that roadmap's §6.0e cites this roadmap for the labelled classes (its *Needs:* line names "KatoEulerSystems §2.0"). Yet `### From EllipticCurveModularityPartII` (line 3314) still stands under Exact supplier contracts.

This is not a circular dependency between sections. No *Needs:* or Dependencies line of this README uses EllipticCurveModularityPartII: 7.9 (lines 2737, 2746) and the scope paragraph (line 2997) name §6.0e only as the owner of the case `K = ℚ`, `χ = 1`. The entry is therefore misfiled. The smallest repair has two parts. Move the content of that subsection into Scope and ownership, where line 2997 already says the same. Then name EllipticCurveModularityPartII §6.0e under Downstream consumers as a user of 2.0. The merge order still lists EllipticCurveModularityPartII before this roadmap; that edge belongs to the review of that folder.

## C02 — The new downstream entry places CMRankZeroConverse's use of 4.10 for f and f* in its §1.4, but that use is in its §1.2

The line reads "`CMRankZeroConverse` uses in its §1.4 the local dimensions of 4.10 for f and `f*`" (line 2923). In CMRankZeroConverse on `main`, §1.2 uses the local dimensions for both W and W′ and cites "the central local-dimension contract of KatoEulerSystems". §1.4 uses them for W alone (the quotient of dimension 2 − 1 = 1) and declares the contract in its route. "in its §§1.2 and 1.4" would be accurate.

## C03 — The dependency between 4.10 and Layer 7 is recorded in neither direction

4.10 calls itself "the local computation quoted in the proof of blochKatoSelmer_finite (7.9)". But 7.9's proof still cites Kato Proposition 14.12 directly (line 2678), and its *Needs:* line (line 2881) does not list 4.10. Conversely, 4.10's Checks use 7.2 (the support of the local term) and 7.9 (abelianBlochKatoComparison and `T_pE = T(1)`), and its *Needs:* line lists neither. Add 4.10 to the *Needs:* line of 7.9. In 4.10, mark 7.2 and 7.9 as used by the Checks only, because listing them as needs would make a cycle with 7.9.

## C04 — Two sentences of the description do not fit this folder

The description says "Two existing sentences of suppliers are corrected", then lists three. The third is this roadmap's sentence on EllipticCurveModularityPartII (line 2990). That sentence changes because EllipticCurveModularityPartII now cites 2.0, not because a new unit makes it incomplete. Right would be: "Three existing sentences of suppliers are corrected: two because a new unit makes them incomplete, and KatoEulerSystems' sentence on EllipticCurveModularityPartII because that roadmap now cites §2.0."

The account of skipped identifiers ("a number that already occurs in the same README inside a source locator") does not describe §4.10. Here 4.8 and 4.9 occur only as other roadmaps' section numbers: AutomorphicGaloisRepresentations §4.8 at lines 1304, 1399 and 1673, and SelmerIwasawaCohomology §4.9 at lines 2630 and 2680. Adding "or as another roadmap's section number" would cover it.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight with ℚ_p(1) of weight +1

In line 1623, "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights".

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.10, H⁰ = 0 | k=2, r=1, split multiplicative | HT degrees −1, 0; ker N weight −2; invariant needs weight 0 | holds |
| 4.10, H⁰ = 0 | k=3, r=1, N=0 | Frobenius weight 3−1−2 = 0, but HT degrees −1, 1 exclude 0 | holds; both steps needed |
| 4.10, H⁰ = 0 | r=0 (outside range), split mult. | V(f)=V_pE(−1) ⊃ ℚ_p, so H⁰ ≠ 0 | range sharp; matches Check 2 |
| 4.10, H² = 0 | k=2, r=1; r=k=2 | Hom(V,E)(1) ≅ V(f*)(k−r): V_pE, H⁰ 0; at r=2: V_pE(−1), H⁰ = ℚ_p | holds; sharp at r=k |
| 4.10, dim_E H¹ = 2 | any f, r in range | h⁰−h¹+h² = −dim_E V = −2, h⁰=h²=0, so h¹=2; PHR §1.5: 2[E:ℚ_p] | holds |
| 4.10, dim_E H¹_f = 1 | 1≤r≤k−1; r=0, r=k | Fil⁰ = F^r = S(f)⊗E, quotient 1; at r=k Fil⁰=0, quotient 2 | holds in range |
| 4.10, central twist | k=4, r=2 | HT degrees −2, 1; weights −1 (N=0) or −2 (ker N) | h⁰ = 0 |
| Check 1 | E/ℚ, r=1 | E(ℚ_p)⊗ℚ_p ≅ ℚ_p; H¹_f line; H¹/H¹_f line; H² 0 by Weil pairing | true |
| Check 2 | Tate curve | sub ℚ_p of V_pE(−1); H²(V_pE(1)) dual to H⁰(V_pE(−1)) = ℚ_p | true |
| Check 3 | Tate curve, D_st(V_pE) | φ: 1, p⁻¹; N lowers eigenvalue by p; ker N = ℚ_p(1), weight −2 | true |
| Check 4 | split / nonsplit multiplicative | local Iwasawa H² = (V(f)(−1)) coinvariants: κ^(−2) or 0; κ^(−2)χ=κ^(−1) forces χ=κ | true; agrees with 7.2, 7.9 |
| scope sentence, line 2990 | EllipticCurveModularityPartII §6.0e at head | its *Needs:* cites this roadmap's §2.0 | true; see C01 |
| downstream line, line 2923 | CMRankZeroConverse §§1.2, 1.4 on main | §1.2: W and W′; §1.4: W only | see C02 |
| `ellipticCyclotomicFiniteGeneration` (unchanged) | m = 1 | field is ℚ; statement is Mordell–Weil | consistent |
| `ellipticCharacterPoints_finite` (unchanged) | m = 1, χ trivial | augmentation kernel of ℤ[1] is 0; part = E(ℚ); F(1)=L(E,1) | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | AutomorphicGaloisRepresentations §1.5 | yes, main | yes: cohomological `M_g`, geometric polynomial `X²−a_pX+ψ(p)p^(k−1)` | HT degrees 0, k−1 from its Conventions, type (k, k−2) |
| 4.10 | AutomorphicGaloisRepresentations §4.5 | yes, main | yes: classical k≥2 at every λ\|p, full WD parameter | Saito 1997 branch |
| 4.10 | AutomorphicGaloisRepresentations §7.2 | yes, main | yes: N=0 weight w+1; N≠0 kernel weight w, incl. `D_pst` | w = k−2 |
| 4.10 | PadicHodgeRegulators §0.1 | yes, main | yes: twist moves Fil by r, φ by p^(−r) | see N01 |
| 4.10 | PadicHodgeRegulators §1.1 | yes, main | yes: H¹_f for K/ℚ_p finite | |
| 4.10 | PadicHodgeRegulators §1.5 | yes, main | yes: dim H¹_f and dim H¹ formulas | K/ℚ_p finite, V de Rham |
| 4.10 | ArithmeticGaloisDuality §D7.4 | yes, main | yes: local Tate duality for O-lattices and their scalar extensions | via NoncommutativeAndEquivariantIwasawa §F.3 |

- Source locators checked against the text: Kato Proposition 14.12 (Kato2004 lines 4832–4849, printed pp. 241–242, hypothesis `1 ≤ r ≤ k−1` only); Theorem 12.5(3) (lines 4077–4084, p. 222); its proof 13.13 (lines 4517–4552, pp. 233–234); (14.10.1) (lines 4793–4796, p. 240).
- Seeded sample: none of its fifteen targets lies in, or is affected by, the change.
- Roadmap sections opened: AutomorphicGaloisRepresentations Conventions, §§1.5, 4.1, 4.5, 7.2; PadicHodgeRegulators Conventions, §§0.1, 1.1, 1.5; ArithmeticGaloisDuality §D7.4; CMRankZeroConverse §§0.3, 1.2–1.4 and its contract on this roadmap; EllipticCurveModularityPartII §6.0e and its contracts at this head; this roadmap's §§3.1, 7.2, 7.9.
- Cross-roadmap citations resolved: 7 in the *Needs:* line of 4.10, plus the 2 in the changed list lines; all on `main` and earlier in the merge order than this roadmap.
- Record: no layer, item or heading of the merge-base README is removed or retitled; the one changed old line is in Scope and ownership.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 161 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the diff): only `declaration uses sorry` at lines 50 and 75.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach and SelmerIwasawaCohomology. Nothing is shared for the local dimensions of 4.10. The only other roadmap that states Kato Proposition 14.12 is CMRankZeroConverse, as its contract on this roadmap, and it consumes 4.10.

Downstream use: CMRankZeroConverse §§1.2/1.4 central local dimensions, 6 clauses: f and f* newforms → 4.10 (f* remark); every p and λ → 4.10 hypotheses; r = k/2 in `[1, k−1]` → 4.10 range; H⁰ = H² = 0 → 4.10; dim H¹ = 2 and dim H¹_f = 1 → 4.10; bad-prime check κ^(−1) ≠ κ^(−2)χ → 4.10 Check 4 with 7.2.

Source independence: 6 passages compared with 1 source (changed passages only: the statement of 4.10 against Kato 14.12; its H⁰, H² and H¹_f steps against Kato 13.13, 14.10.1 and p. 242; Check 4 against 12.5(3) and 13.13; the scope sentence against 8.9–8.11). None shares wording beyond formulas and standard terms; 4.10's route differs from Kato's, which deduces 14.12 from 12.5(3). Largest share Kato2004, about 200 of some 340 source-name occurrences in the README (a count of mentions, not of distinct locators). Contents not compared: the diff adds no layer.

Research link: 4.10 is Kato's local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups in 7.9. CMRankZeroConverse uses it for the rank-zero p-converse of Burungale–Tian (2025), which this README cites at 4.4. This rests on the README and on Kato2004 §14.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
