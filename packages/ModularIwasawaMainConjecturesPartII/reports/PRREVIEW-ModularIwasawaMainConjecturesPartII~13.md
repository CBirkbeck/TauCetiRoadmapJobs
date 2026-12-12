# Review of ModularIwasawaMainConjecturesPartII (pull request #5337 at 7c3a59e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 68 lines changed since `7659f44`. The earlier finding is repaired (§7.8 now takes torsion-freeness and rank one from the CM branch of KatoEulerSystems §4.4, applied to the degree-two vanishing it proves), and the new §8.7a applies the conditional CM statements of KatoEulerSystems §§7.2, 7.3a and 7.9 with hypotheses that §§7.8, 7.9 and 8.4 here do supply. There are two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — In §8.7a, "the finite-order twists that occur in §7.9" points at this roadmap's §7.9, which has no twists

A bare `§7.9` in this README is its own §7.9, Kato's lattice inequality, which involves no finite-order twist; the twists meant are the newforms `f_ψ` of the reduction to `ℚ` in KatoEulerSystems §7.9, named one sentence earlier (line 808). A reader following the reference finds nothing to apply the inputs to. Write "the finite-order twists that occur in KatoEulerSystems §7.9".

## C02 — The description does not say that this roadmap drops PadicFamilies as a supplier

The head removes the supplier subsection "From PadicFamilies" and re-points the theta unit `cθ` (§2.1, the Dependencies of Layer 2, the scope paragraph) to KatoEulerSystems §0.0; PadicFamilies is no longer cited anywhere in this README. The description records the same move only for NonordinaryCMSpecialValues ("the theta-unit reference in `NonordinaryCMSpecialValues` cite the KatoEulerSystems sections directly"). Add this roadmap to that sentence, for example "the theta-unit references in `NonordinaryCMSpecialValues` and `ModularIwasawaMainConjecturesPartII` cite KatoEulerSystems §0.0 directly, and the latter no longer takes anything from `PadicFamilies`".

## N01 — "From KatoEulerSystems" does not list §0.0

§2.1, the Dependencies of Layer 2 and the scope paragraph now take the theta unit from KatoEulerSystems §0.0, but the supplier contract (line 948) lists §§4.2, 4.4, 5.1, 5.3, 7.2, 7.3a and 7.9 only; the sentence that described the theta unit went with the removed PadicFamilies subsection. Add §0.0 (divisor `c²[0] − [c]⁎[0]`, distribution law, isogeny norm, Tate expansion).

## N02 — "Downstream consumers" does not name the use of §8.7a

EllipticCurveModularityPartII §6.0e and KatoEulerSystems §§7.3 and 7.9 at this head cite §8.7a for the CM case; the consumers paragraph names only the uses of §§5.4–5.5, 6.2, 7.6, 7.8, 8.6 and 8.7. A sentence for §8.7a would complete it.

## Previous findings

- R01 — repaired: "Apply the CM branch of KatoEulerSystems §4.4 to this degree-two vanishing to obtain the torsion-free rank-one structure in degree one"; the *Needs* line now reads "KatoEulerSystems §§4.2, 4.4".
- C01 — repaired: the four sentences now give the head's division ("Its §4.4 deduces CM rank one and torsion-freeness from the degree-two vanishing established in §7.8 here"); the PadicFamilies contract is removed.
- C02 — repaired: `cθ` is cited from KatoEulerSystems §0.0 in §2.1, the Dependencies of Layer 2 and the scope paragraph; the contract list lacks it (N01).
- C03 — repaired: "Also prove that rational cyclotomic `H²(T̃)` is torsion and that rational cyclotomic `H¹(T̃)` is free of rank one on each character component."
- N01 — repaired: the Dependencies of Layer 7 read "KatoEulerSystems §§4.2, 4.4".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §7.8: degree-one structure through KatoEulerSystems §4.4 (CM branch) | `p` odd, component `O′[[T]][1/p]`; `p = 2`, `Λ_ℚ = O[±1][[T]][1/2]` | §7.8: `H²(T̃)_𝔭 ≅ H²_q/a = 0` at each height-zero `𝔭`, the hypothesis of §4.4 | §4.4 then gives `H¹(V)` free of rank 1 over each PID component, `p = 2` included (Tate's formula); zero module has rank 0, excluded | Agree; §4.4 does not use §5.1 or §7.8, no cycle; none |
| §7.8: the new "Prove" sentence | 27.2.a.a, `p = 5`: four components of `ℤ_5[[ℤ_5^×]][1/5]` | `H²` torsion, `H¹` free of rank 1 on each of 4 components (Examples of Layer 7) | Same statement as §8.4 "free of rank one over it (§7.8)" and §8.6 "H²(V) by §7.8" | Agree; none |
| §2.1: `cθ` from KatoEulerSystems §0.0 | `c = 5`; `c = 1` | §0.0: divisor `c²[0] − [c]⁎[0]`; order at 0 is `25 − 1 = 24`, simple poles at the 24 nonzero 5-torsion points, degree 0 | Constant 1 has divisor 0 ≠ `24[0] − …`; `c = 1` gives the unit 1 by §0.0's convention | §0.0 states what §2.1 uses; none |
| §8.7a, finiteness (Kato 14.2) | 32.2.a.a (`y² = x³ − x`), `K = ℚ`, `k = 2`, `r = 1 = k/2`, `p = 2`; `y² = x³ − 25x` | `L(E,1) ≈ 0.655 ≠ 0`: `E(ℚ) = ℤ/2 × ℤ/2`, rank 0, Selmer finite, consistent | `(−4, 6)`: `36 = −64 + 100`, rank ≥ 1, Selmer infinite; `L(E,1) = 0`, so the central hypothesis excludes it. `k = 3`: `r = 1, 2`, `k/2 ∉ ℤ`, both noncentral | True as stated with hypotheses of KatoEulerSystems §7.9; C01 |
| §8.7a: inputs to KatoEulerSystems §7.2 (CM branch) | `𝔭` height one, `p ∉ 𝔭` | §7.2 asks: degree-two vanishing of §4.4; elliptic-unit inequality with span equal to `Z(f)` at `𝔭` | §7.8 gives the vanishing; own §7.9 gives `length H² ≤ length(H¹/Z(ψ,T))` at `p ∉ 𝔭`; §8.4 gives `Z(ψ,T) ⊗ ℚ = Z(f) ⊗ L` | Hypotheses covered; twists `f_ψ` of a CM newform are CM newforms, covered by "every CM newform"; none |
| §8.7a, ordinary part (Kato 17.4) | 32.2.a.a: `p = 5` (`a_5 = −2`, unit, `5 ∤ 32`); `p = 3` (`a_3 = 0`); `p = 2` | `p = 5`: good ordinary, statement applies: `X` torsion, rational bound at `𝔭 ∌ p` | `p = 3` supersingular and `p = 2 ∣ N`: excluded by "good ordinary", as KatoEulerSystems §7.3a (`p ∤ N`, `a_p` unit) requires | Agrees with Kato 17.4(1),(2) and ModularIwasawaMainConjectures §0.3(2); none |

Rows for untouched statements stand as in the previous review, of `7659f44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | KatoEulerSystems §0.0 | yes | yes | theta unit with divisor, distribution, isogeny norm, Tate expansion, uniqueness |
| §2.1 | AutomorphicPadicLFunctionsPartII §§3.3–3.4 | yes (on main) | yes | §3.3 defines `K^ν(H, z, w, s, Λ)`, §3.4 its continuation; `d = 1`, `w = 0`, `ν = k` at `k + s/2` gives Kato's `E(k, τ, z, s)`; regular at `s = 0` for `k ≥ 1`, zero there for `k = 0`, `z ∉ Λ` |
| §7.8 | KatoEulerSystems §4.2 | yes | yes | infinitely many nonzero twisted values |
| §7.8 | KatoEulerSystems §4.4 | yes | yes | CM branch: generic `H²` vanishing gives `H¹` torsion-free, rationally free of rank one, every `p` |
| §7.8 | NonordinaryCMSpecialValues §2.6 | yes | yes | unchanged since the previous review |
| §8.7a | KatoEulerSystems §7.2 | yes | yes | rational bound; CM branch conditional on vanishing and span comparison |
| §8.7a | KatoEulerSystems §7.3a | yes | yes | ordinary Selmer torsion and rational bound, CM case under the §7.2 bound |
| §8.7a | KatoEulerSystems §7.9 | yes | yes | Selmer finiteness, Corollary 14.3 and Theorem 14.4 with CM inputs as hypotheses |
| §8.7a | ModularIwasawaMainConjectures §0.3 | yes | yes | (2): torsion of `X`, CM case under the §7.2 bound and §4.4 structure |

- Source locators checked against the text: 6, all in §8.7a (Kato Theorem 14.2 and Corollary 14.3, p. 235, Kato lines 4590, 4609; Theorem 14.4, p. 236, line 4630; Theorem 17.4, p. 273, line 6071; 17.13, pp. 279–280, line 6301; 15.15–15.17 and 15.23, pp. 265–267, lines 5762, 5833). Of the seeded sample, §8.7a is new and was checked in full; §§7.8 and 2.x fall in changed passages and were re-read; §§7.9, 8.6 are cited by §8.7a and were read; the other targets are untouched.
- Cross-roadmap citations resolved at this head: the 9 rows above.
- Record: 9 layers at the merge base, 9 at the head; one section added (§8.7a) at the end of Layer 8; the removed heading is a supplier-contract subsection, not a layer or item.
- Dependency check output: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output (exit 0); it has no declaration, so no signature comparison and no one-tactic probe applies. Its docstring change agrees with §7.8.
- Changes outside the folder: only the seven other roadmap folders the pull request owns.
- Pull request text: "Its §8.7a uses that comparison to give the unconditional CM finiteness and good-ordinary Selmer applications" and the sentence on CM rank and torsion agree with the head; the dropped supplier is unstated (C02). The conflicting open pull request that divides large layers conflicts in two other folders, not here, and the description names it.

Overlap check: read InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues, KatoEulerSystems. Shared objects: the CM cyclotomic module structure, owner KatoEulerSystems §4.4 under the vanishing §7.8 proves; `cθ`, owner KatoEulerSystems §0.0; Selmer finiteness and the ordinary bound, stated conditionally for CM forms in KatoEulerSystems §§7.2, 7.3a, 7.9 and made unconditional here in §8.7a (that the elliptic Lean statements of KatoEulerSystems cover CM curves through §8.7a is a matter for that folder's review). Nothing shared with InertAnticyclotomicCMMainConjecture.

Source independence: changed passages only; 3 passages compared with 1 source (the two paragraphs of §8.7a with Kato 14.2–14.4 and 17.4, 17.13; the new sentence of §7.8 with Kato 15.15), none shared; largest share Kato, about 38 of about 103 locators (the earlier count plus the five added); contents not compared: a section was added, no layer added, removed or reordered.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). Rests on the README's summary and sources, with Kato §15.15 and Burungale–Tian §2 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
