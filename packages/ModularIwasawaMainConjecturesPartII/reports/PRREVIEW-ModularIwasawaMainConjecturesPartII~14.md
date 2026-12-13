# Review of ModularIwasawaMainConjecturesPartII (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 18 lines changed since `7c3a59e`. The two small corrections and two format notes of the previous report are all repaired, and the two new sentences of §8.7a (the CM case of Kato's Theorem 14.5(1)–(2), and the CM input to Schneider's formula in ModularIwasawaMainConjectures §3.9) agree with Kato §§14.13 and 15.16–15.18 and with the supplier sections as they stand at this head. There is one format note, not blocking; nothing is left for a human to decide.

## N01 — "Theorem 12.5(3) in Kato §14.13" reads as if the theorem stood in §14.13, and the CM case has a locator of its own

In §8.7a (line 812) the sentence "The bound also supplies Theorem 12.5(3) in Kato §14.13 for CM forms" means the use of Theorem 12.5(3) made in §14.13 (p. 242); the theorem itself is on pp. 221–222. Kato states the CM case of Theorem 14.5(1)–(2) in §15.18 (p. 266), after reducing 12.5(3) to Proposition 15.17 in §15.16. The sentence would be exact as, for example, "The bound also supplies, for CM forms, the instance of Theorem 12.5(3) that Kato §14.13 uses (Kato §§15.16–15.18, pp. 265–266)".

## Previous findings

- C01 — repaired: "Apply the same inputs to the finite-order twists that occur in KatoEulerSystems §7.9, including those for CM modular abelian factors."
- C02 — repaired: the description now reads "EllipticCurveModularityPartII and ModularIwasawaMainConjecturesPartII drop PadicFamilies as a supplier", and names this roadmap in the theta-unit sentence.
- N01 — repaired: "§0.0 supplies the theta unit with divisor `c²[0] − [c]⁎[0]`, its distribution and isogeny norm laws, and its Tate expansion."
- N02 — repaired: "Section 8.7a supplies the CM cases of the elliptic conclusions in KatoEulerSystems §§7.3 and 7.9, the rank-zero application of EllipticCurveModularityPartII §6.0e, and torsion of the ordinary Selmer dual …".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §8.7a: CM case of Kato 14.5(1)–(2) from 12.5(3) | 32.2.a.a, `k = 2`, `r = 1 = k/2`, `p = 5` and `p = 2`; `y² = x³ − 25x` | `L(E,1) ≈ 0.655 ≠ 0`; Euler characteristic of rank-2 `T`: `rk H¹ − rk H² = 1 + rk H⁰ = 1`, so `H²` finite gives `rk H¹ = 1` | `(−4, 6)` on `y² = x³ − 25x`: `36 = −64 + 100`, `L(E,1) = 0`; excluded by the central hypothesis "with its stated L-value hypotheses" | Agrees with Kato 14.13 and 15.18 (no parity condition; 15.17 under `p ∉ 𝔭`); N01 |
| §8.7a: 12.5(3) for CM forms has no local term | CM newform, `k = 2` | 12.5(3): `length H² ≤ length(H¹/Z) + length H²_loc`; `H²_loc ≠ 0` needs `k = 2` and not potentially good reduction | CM forms have potentially good reduction everywhere, so the term is 0 and own §7.9 with §8.4 gives the full inequality at `p ∉ 𝔭` | Agree; none |
| §8.7a: CM input to ModularIwasawaMainConjectures §3.9 | 32.2.a.a: `p = 5` (`a_5 = −2`, unit, `5 ∤ 32`); `p = 3` (`a_3 = 0`); `p = 2` | §3.9 asks, for a CM curve, the inputs of §0.3(2): bound of KatoEulerSystems §7.2 and structure of its §4.4; odd `p` | §7.8 (vanishing, hence §4.4), §7.9 with §8.4 (bound) supply both; `p = 3` supersingular and `p = 2` excluded by "odd good ordinary"; CM curves are never multiplicative | Agree; none |
| Contract: `cθ` from KatoEulerSystems §0.0 | `c = 5`; `c = 1` | Divisor `c²[0] − [c]⁎[0]`: order `25 − 1 = 24` at 0, simple poles at the 24 nonzero 5-torsion points, degree 0 | Constant 1 has divisor 0 ≠ that; `c = 1` gives the unit 1 by §0.0's convention | §0.0 states all four items the contract lists; none |

Rows for untouched statements stand as in the previous review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.7a | KatoEulerSystems §7.2 | yes | yes | rational bound; CM branch conditional on the vanishing and the span comparison |
| §8.7a | KatoEulerSystems §7.3a | yes | yes | ordinary Selmer torsion and rational bound, CM case under the §7.2 bound |
| §8.7a | KatoEulerSystems §7.9 | yes | yes | Theorem 14.5 stated there with the CM inputs as hypotheses of parts (1)–(2), "§8.7a discharges these CM inputs"; `r = k/2` needs `L(f,k/2) ≠ 0`, part (2) at `r > k/2` needs `L_{p}(f,k−r) ≠ 0` |
| §8.7a | ModularIwasawaMainConjectures §0.3 | yes | yes | (2): torsion of `X` under admissibility, CM case under the bound and structure of KatoEulerSystems §§4.4, 7.2 |
| §8.7a | ModularIwasawaMainConjectures §3.9 | yes | yes | odd `p`; "For a CM curve, assume the good-ordinary CM inputs of §0.3(2)"; a consumer of §8.7a, not a need, so no cycle |
| Downstream consumers | KatoEulerSystems §§7.3, 7.9 | yes | yes | both cite §8.7a for CM curves |
| Downstream consumers | EllipticCurveModularityPartII §6.0e | yes | yes | its *Needs* names §8.7a for the CM case |
| From KatoEulerSystems | KatoEulerSystems §0.0 | yes | yes | theta unit: divisor, distribution, isogeny norm, Tate expansion |

- Source locators checked against the text: 5, all in the changed sentences of §8.7a (Kato Theorem 12.5(3), pp. 221–222, Kato line 4077; Theorem 14.5, pp. 236–237, line 4638; §14.13, p. 242, line 4850; §15.16 and Proposition 15.17, p. 265, lines 5754–5772; §15.18, p. 266, line 5776; Theorem 15.2(a), line 5199). Of the seeded sample, only §7.9 is touched by the change (it is the bound the new sentence uses) and was re-read against Proposition 15.17; the other targets lie in untouched text.
- Cross-roadmap citations resolved at this head: the 8 rows above.
- Record: 9 layers at the merge base, 9 at the head; no layer or item removed or renumbered; the change since `7c3a59e` adds sentences only.
- Dependency check output: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged since `7c3a59e` and elaborates with no output; it has no declaration, so no signature comparison and no one-tactic probe applies.
- Changes outside the folder: only the eight other roadmap folders the pull request owns.
- Pull request text: "Its §8.7a discharges those hypotheses for the finiteness and good-ordinary Selmer applications, including the CM input to Schneider's formula, and gives the CM case of Theorem 14.5(1)–(2)" agrees with the head. The two other open pull requests that change this folder merge cleanly with this one.

Overlap check: read InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues, KatoEulerSystems. Shared objects: the CM cyclotomic module structure, owner KatoEulerSystems §4.4 under the vanishing §7.8 proves; `cθ`, owner KatoEulerSystems §0.0; Selmer finiteness, Theorem 14.5 and the ordinary bound, stated conditionally for CM forms in KatoEulerSystems §§7.2, 7.3a, 7.9 and made unconditional here in §8.7a. Nothing shared with InertAnticyclotomicCMMainConjecture.

Source independence: changed passages only; 2 passages compared with 1 source (the two new sentences of §8.7a on Theorems 12.5(3) and 14.5 with Kato §§14.13 and 15.16–15.18), none shared; largest share Kato, about 40 of about 105 locators; contents not compared: no layer added, removed or reordered.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). Rests on the README's summary and sources, with Kato §15.15 and Burungale–Tian §2 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
