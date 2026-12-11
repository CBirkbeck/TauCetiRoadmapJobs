# Review of ModularIwasawaMainConjecturesPartII (pull request #5337 at 7659f44)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 44 changed lines since `45dc7df`. The rewritten §7.8, the re-pointed citations of §§7.9, 8.4 and 8.6, the scope paragraph and every untouched passage they affect were read against KatoEulerSystems, PadicFamilies, SelmerIwasawaCohomology and ArithmeticGaloisDuality at this head and against Kato §§13.8, 15.15–15.17 and Burungale–Tian §2. The new height-zero argument of §7.8 is sound, but its last step (torsion-freeness and rank one of the cyclotomic `H¹`) rests on a lemma that none of its cited sections states and repeats a deduction that KatoEulerSystems §4.4 states for CM forms at this head: one finding (P2). There are three small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — §7.8 derives torsion-freeness of the cyclotomic `H¹` from a lemma no cited section states, and the conclusion is the one KatoEulerSystems §4.4 already states for CM forms

§§8.4 and 8.6 now take "torsion-free of rank one, hence free" from §7.8, so the equality of §8.6 rests on the closing sentences of the route of §7.8 (lines 669–675): "The torsion in degree one is the cyclotomic invariants, which vanish because the two CM characters have unequal labelled Hodge–Tate weights". The vanishing is right (a character of `Gal(ℚ̄/K)` trivial over `K(μ_{p^∞})` is the restriction of a character of `Gal(ℚ(μ_{p^∞})/ℚ)` and has equal weights at the two embeddings, while `ψ` has `0` and `k − 1 ≥ 1`). The identification of the `Λ`-torsion of `H¹` with the invariants is not provided: the *Needs* line cites SelmerIwasawaCohomology §§3.1 and 3.13 and ArithmeticGaloisDuality §R02.4.4, and §3.1 states the corestriction-limit description and `H⁰_Iw = 0`, §3.13 finite generation and the rank difference for odd `p`, §R02.4.4 finiteness and Tate's formula; none states that the torsion submodule of `H¹_Iw` is the module of invariants over the tower, and §3.3 gives only the control sequences. An implementer has no section to take the step from.

The same deduction is already a stated result one roadmap earlier. KatoEulerSystems §4.4 at this head proves, for CM forms and with no degree-two hypothesis, that `H¹(T)` is `Λ`-torsion-free by exactly this argument (with the locator Kato 13.8, p. 227), and gives rank one from SelmerIwasawaCohomology §3.13 for odd `p` and Tate's formula at `p = 2` once the generic vanishing of `H²(T)[1/p]` is given; its consumer paragraph says this roadmap supplies that hypothesis. §7.8 proves the hypothesis (cyclotomic `H²` vanishes at height zero) without using §4.4, so citing §4.4 afterwards closes no cycle. The smallest change: after "Thus `H²(T̃)[1/p]` is torsion", replace the Euler-characteristic and invariants sentences by one sentence that applies the CM branch of KatoEulerSystems §4.4 with this vanishing as its hypothesis, and add KatoEulerSystems §4.4 to the *Needs* line (SelmerIwasawaCohomology §3.13 and ArithmeticGaloisDuality §R02.4.4 then leave it). If the deduction is to stay here instead, state the torsion lemma as a step of §7.8 with its locator (Kato 13.8, pp. 227–228, which proves injectivity of every non-zero-divisor on `H¹(T)` directly) and say in the scope paragraph how it differs from §4.4.

## C01 — Four sentences still say that KatoEulerSystems §4.4 and PadicFamilies §4.0.3 supply the CM structure and bound

The change makes §7.8 the source of the rational CM module structure, and at this head KatoEulerSystems §4.4 takes the degree-two vanishing for CM forms as a hypothesis while PadicFamilies §4.0.3 only points to KatoEulerSystems. Four untouched sentences describe the earlier state and now contradict §7.8 and the scope paragraph: in "From KatoEulerSystems" (line 932), "Its §4.4 supplies the CM module structure, including dyadic torsion-freeness and rational rank one, before the identification of the elliptic-unit generator in §7.8"; in "From PadicFamilies" (line 928), "§4.0.3 supplies the rational cyclotomic Euler-system inequality for eigenforms, including CM forms" (§7.9 no longer cites it); in "How to read the build" (line 7), "identifies the elliptic-unit generator in the supplied rank-one cohomology"; and in the module docstring of `Suggested.lean` (lines 15–16), "The unmarked module structure is supplied by KatoEulerSystems §4.4 and is not a second target here". Read as written, the first makes the supply circular. Reword each to the head's division: §7.8 proves the degree-two vanishing and the generator; §4.4 states the structure for CM forms under that vanishing (as R01 is settled); §7.2 states the rational bound, for CM forms under the comparison hypotheses of §4.4a.

## C02 — The theta unit `cθ` is cited from PadicFamilies §4.0.1, which at this head only forwards to KatoEulerSystems §0.0

§2.1 (*Needs*, line 162), the Dependencies of Layer 2 (line 221), the scope paragraph (line 839) and "From PadicFamilies" (line 928) take the normalized theta unit, its divisor `c²[0] − [c]⁎[0]`, distribution law, isogeny norm and Tate expansion from PadicFamilies §4.0.1. This pull request moves that construction: §4.0.1 now reads "Use KatoEulerSystems §0.0 for the normalized theta and Siegel units", and the statement with its uniqueness is KatoEulerSystems §0.0. The id still resolves, so nothing breaks, but the contract describes content the cited section no longer holds. Cite KatoEulerSystems §0.0 in these four places, as the same pull request does in NonordinaryCMSpecialValues.

## C03 — The module structure that §§8.4, 8.6 and the scope paragraph take from §7.8 is not among the statements §7.8 says to prove

The "Prove" paragraph of §7.8 (line 656) lists the DVR, the generator of ray-tower `H¹_q`, `H²_q = 0` and `Z(ψ,T)_𝔭 = H¹(T̃)_𝔭`. The vanishing of cyclotomic `H²` at height zero and "the rational torsion-free rank-one statement over each character component" appear only inside the route, yet §8.4 cites §7.8 for freeness of rank one, §8.6 for torsion of `H²(V)`, and the scope paragraph says "Section 7.8 proves the rational CM module structure". Add one sentence to the "Prove" paragraph stating these two conclusions with their hypotheses (every `p`, rational coefficients), so that the cited statement can be found as a target.

## N01 — The Dependencies of Layer 7 do not list what §7.8 now needs

The *Needs* line of §7.8 adds SelmerIwasawaCohomology §3.13 and ArithmeticGaloisDuality §R02.4.4; the Dependencies of Layer 7 (line 703) still give SelmerIwasawaCohomology §§3.1–3.3 and no ArithmeticGaloisDuality entry. Bring the line into agreement with the *Needs* line as it stands after R01.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §7.8: `w` is a basis of ray-tower `H¹_q`, hence `H²_q = 0` | `A` a DVR with uniformizer `a`, `H¹_q = A·e`, `w = u·aⁿ·e`; `n = 0, 1` | `n = 0`: `length(H¹_q/Aw) = 0`, so §6.1 gives `length H²_q = 0` | `n = 1`: image of `w` in `H¹_q/a` is 0, so all but finitely many twisted values on the component vanish; KatoEulerSystems §4.2 gives infinitely many nonzero | Agree with Kato 15.15; none |
| §7.8: descent to the cyclotomic tower at height zero | §7.5(2),(3) with `H²_q = 0` | `H²(T̃)_𝔭 ≅ H²_q/a = 0`; `H¹(T̃)_𝔭 ≅ H¹_q/a ≅ A/a = Λ_𝔭`, dimension 1, spanned by `w` | Euler characteristic: induced from imaginary quadratic, `tr(c) = 0`, `d⁻ = 1`; `rank H¹ − rank H² = 1` | Both give rank 1; none |
| §7.8: invariants over the cyclotomic tower vanish | `k = 2`: weights `(0,1)`; `k = 1`: `(0,0)`; 32.2.a.a, `p = 2`, `K = ℚ(i) ⊂ ℚ(μ_{2^∞})` | `ψ`: labelled weights `0`, `k − 1`, unequal for `k ≥ 2` | A character trivial on `G_{K(μ_{p^∞})}` is restricted from `ℚ`: weights `(s,s)`. `k = 1` would allow equality; excluded | True; the torsion-equals-invariants step has no provider (R01) |
| §7.8 at `p = 2` | `Λ_ℚ` for `Δ = {±1}` | Two components; Tate's formula for the rational representation gives difference 1 on each | SelmerIwasawaCohomology §3.13 is odd `p` only; its use alone would not cover `p = 2` | Covered by ArithmeticGaloisDuality §R02.4.4, as KatoEulerSystems §4.4 does; none |
| §7.8 Hecke identity (unchanged, used by the new route) | split `ℓ = 𝔩𝔩̄`, `ψ` ramified only at `𝔩` | Left: factor `(1 − ψ̄(𝔩̄)χ₀(ℓ)ℓ^{−s})⁻¹` kept | Right: same factor of `f*`; deleting it gives 1 | Agree; none |
| §7.9: "non-CM rational Euler-system bound of KatoEulerSystems §7.2" | §7.2 at this head | `length H² ≤ length(H¹/Z(f)) + length H²_loc` at `𝔭 ∌ p` | §7.9: `Z(ψ,T)`, also at `𝔭 ∋ p` under condition (b) | The two differences named are the real ones; none |
| §8.4: free of rank one "(§7.8)", then the CM instance of KatoEulerSystems §5.1 | component `O′[[T]][1/p]` of `Λ_ℚ` | A PID; finitely generated torsion-free of rank 1 is free of rank 1 | §5.1 at this head opens "Using 4.4"; §4.4's CM branch needs the `H²` vanishing, which §7.8 proves without §5.1 | No cycle; conclusion to be stated in §7.8 (C03) |
| §8.6: both modules torsion | `H²(V)`; `H¹(V)/Z(f)` | `H²(T̃)_𝔭 = 0` at every height-zero `𝔭` | `Z(ψ,T)_𝔭 = H¹(T̃)_𝔭` and `Z(f) ⊗ L = Z(ψ,T) ⊗ ℚ` | Agree with Burungale–Tian, Theorem 2.6; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.8 | NonordinaryCMSpecialValues §2.6 | yes | yes | reciprocity law for elliptic units, every prime |
| §7.8 | KatoEulerSystems §4.2 | yes | yes | infinitely many nonzero twisted values, every sign and component |
| §7.8 | SelmerIwasawaCohomology §3.1 | yes | partly | `H⁰_Iw = 0` and corestriction limit; not torsion of `H¹` (R01) |
| §7.8 | SelmerIwasawaCohomology §3.13 | yes | yes | rank difference, cyclotomic, odd `p` |
| §7.8 | ArithmeticGaloisDuality §R02.4.4 | yes | yes | Tate's global Euler characteristic formula |
| §7.9 | KatoEulerSystems §7.2 | yes | yes | the non-CM rational bound |
| §8.4 | KatoEulerSystems §§4.2, 5.1, 5.3 | yes | yes | §5.1 is built on §4.4 |
| §8.6 | KatoEulerSystems §5.1 | yes | yes | `Z(f)` |
| §8.6 | ModularIwasawaMainConjectures §§0.1, 0.6, 0.7 | yes | yes | datum, `H^i`, `KMC_ℚ` |
| §8.6 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | characteristic ideals |
| scope paragraph | KatoEulerSystems §§4.4, 5.1, 5.3, 4.2, 7.2 | yes | yes | §4.4 CM branch conditional on degree-two vanishing, as the paragraph says |

- Source locators checked against the text: 4 (Kato 15.15, p. 265, Kato line 5738; Kato Proposition 15.17, p. 265, line 5762; Kato 13.8, pp. 227–228, line 4297; Burungale–Tian Theorems 2.3 and 2.6, BT lines 182, 208). Of the seeded sample, §§7.8 and 8.6 fall in changed passages and were checked; §7.6 and §8.5 are cited by them and were read; the other targets are untouched and unaffected.
- Earlier review: no finding, correction or note to account for.
- Cross-roadmap citations resolved at this head: 11 rows above, and PadicFamilies §§4.0.1, 4.0.3 (C01, C02).
- Record: 9 layers at the merge base, 9 at the head; no heading or item removed or retitled; the removed citation of Burungale–Tian Theorem 2.3 in §7.8 was a remark, not an item.
- Dependency check output: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output (exit 0); it has no declaration, so no signature comparison and no one-tactic probe applies.
- Changes outside the folder: only the seven other roadmap folders the pull request owns.
- Pull request text: the paragraph on the CM branches ("establishes CM rank and torsion by ray-tower calculation and cyclotomic descent before comparing the elliptic units with the modular zeta morphism") agrees with the head; no sentence about this folder is contradicted. Another open pull request that divides large layers conflicts with this one in two other folders, not here, and the description names it and the order.
- Downstream use: Kato's equality for CM newforms (§8.6), 4 clauses: `H^q(V)` → ModularIwasawaMainConjectures §0.6; `Z(f)` → KatoEulerSystems §5.1; both modules torsion → §7.8; equal lengths at height one → §§8.3–8.5.

Overlap check: read InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues, KatoEulerSystems (and PadicFamilies at this head). Shared objects: the rational module structure of CM cyclotomic Iwasawa cohomology, owner KatoEulerSystems §4.4 under the degree-two vanishing, which §7.8 here proves (R01); the theta unit `cθ`, owner KatoEulerSystems §0.0 (C02); the rational bound, owner KatoEulerSystems §7.2, with the condition-(b) lattice variant here in §7.9. Nothing shared with InertAnticyclotomicCMMainConjecture.

Source independence: changed passages only; 4 passages compared with 2 sources (the route and statement of §7.8 with Kato 15.15 and 13.8; the scope paragraph and §8.6 with Burungale–Tian §2.2), none shared; largest share Kato, 33 of about 98 locators (count of the earlier full review); contents not compared: no layer added, removed or reordered.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). Rests on the README's summary and sources, with Kato §15.15 and Burungale–Tian §2 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
