# Review of HigherLocalFieldRamification (pull request #9705 at b8ef23d)
**Verdict:** needs changes

**Summary.** Changes are needed: the newly discussed inseparable example makes the vector-index convention incompatible with the valuation-scaling law. The revised Witt-vector Check also uses a scalar action that does not descend to the quotient and states ordinary homogeneity where weighted homogeneity is required. There are three findings, no small corrections and one format note. The published source remains inaccessible, and specialist verification of the corrected co-Epp theorem remains for the human reviewers.

## R01 (P1) — The compositum-degree indices contradict the valuation-scaling law on the new inseparable example

The distinction introduced in 2.2 of `TauCetiRoadmap/HigherLocalFieldRamification/README.md`, lines 402–408, matters to the canonical valuation immediately below it: the chosen indices do not multiply in towers, whereas `v_{L'} = ē(L'/L)v_L` (line 411) requires that compatibility. This also matters now that 1.3 and Prop. 3.1 explicitly permit inseparable standardizing extensions.

Use the fields of the new Check in 1.3: `E = 𝔽_p((s))((t))`, `K_0 = 𝔽_p((u))((s))((t))`, `K = K_0(θ)`, `θ^p = t + su^p`. Put `M = K(s^{1/p}) = K_0(s^{1/p}, t^{1/p})`. Both `K_0` and `M` have standard F-structures; their first two constant fields are respectively `𝔽_p((t)), E` and `𝔽_p((t^{1/p})), E^{1/p}`. The constants of `K` are those of `K_0`. The compositum definition gives

`ē(K/K_0) = (1, 1, p)`, `ē(M/K) = (p, p, 1)`, `ē(M/K_0) = (p, p, 1)`.

Consequently, applying the scaling law twice gives `v_M(u) = (0, 0, p)`, but the standard parameters of `M` give `v_M(u) = (0, 0, 1)`.

Keep the source's degree quotient `[M(r):L(r)]/[M(r−1):L(r−1)]` for general finite extensions, allowing positive rational coordinates, and assert the compositum formula and the stated `e_N = 1` criterion under linear disjointness, in particular for separable extensions. Here the quotient gives `ē(M/K) = (p, p, 1/p)`, restoring the tower identity. The preceding review's suggestion that this `1/p` was itself a source error was mistaken; that alleged erratum is withdrawn. The quotient is what the accessible source defines (Abrashkin2007, §3.2(a), printed p. 13).

## R02 (P2) — Multiplication by `W_M(𝔽_q)` does not descend to the Artin–Schreier–Witt quotient

The new “`W_M(𝔽_q)`-span of the classes” in the Check of 0.2, README line 142, is not defined in the stated generality. Already let `M = 1`, `K = 𝔽_9((t))`, and write `𝔽_9 = 𝔽_3(i)` with `i² = −1`. Then `i³ − i = i`, so the class of `i` is zero, but multiplying its representative by `i` gives `−1`, whose trace to `𝔽_3` is `1`, so its class is nonzero. It remains nonzero in `K/(x³ − x)K`: a solution with a pole cannot give a constant, and the constant coefficient of a solution without poles would solve the equation in `𝔽_9`.

Use the `ℤ/p^M`-span of the images of the finitely many representatives `[c t^{−b}]`, with `c ∈ 𝔽_q`, `p ∤ b ≤ −p^{M−1}a`, together with the constant classes. Equivalently, take the image of the coefficient-module span before quotienting. This retains the finite-image argument and the enlarged bound without claiming a scalar action on the quotient.

## R03 (P2) — Witt addition is weighted homogeneous, not homogeneous of ordinary degree `p^n`

The justification of the enlarged bound in the Check of 0.2, README lines 140–141, states a false polynomial identity about degrees. For `p = 3`, the second-coordinate addition polynomial is

`S_1 = X_1 + Y_1 − X_0²Y_0 − X_0Y_0²`.

Setting `X_0 = Y_0 = Y_1 = 0` leaves `X_1`, of degree `1`, not `3`. Specify weighted homogeneity of weight `p^n`, assigning weight `p^i` to each coordinate `X_i, Y_i`. Then every monomial has ordinary degree at most `p^n`; for `a ≤ 0` its valuation is at least `p^n a`, which is the bound the argument needs. The native operations use these addition polynomials (`WittVector.wittAdd` and `WittVector.add_coeff`, `Mathlib/RingTheory/WittVector/Defs.lean`, lines 129 and 323).

## N01 — The remaining reading notes describe the writing process

The earlier note remains for “not read here” and “not read either” in README 2.1, lines 380–382, 2.4, line 513, and the References, lines 652–654. A timeless attribution such as “cited through Abrashkin 2007, §3.1, which gives no locator” would convey the limitation; the description can retain the reading history.

## Previous findings

- R01 — repaired: 1.3 permits finite standardization generally, restricts separable standardization to separable pairs, and includes the counterexample; 2.2 limits its separability assertion accordingly. The vector-index compatibility problem is this report's R01.
- R02 — repaired: 1.4 begins at `N = 1`; 1.3 uses Epp only for finite standardization and computes a separate separable extension in dimension two.
- R03 — partly repaired: the bound is now `−p^{M−1}a` and the length-two counterexample is included. The new scalar-span and homogeneity claims need R02–R03 above.
- C01 — repaired: the description names Prop. 2.12 for Artin–Hasse integrality and distinguishes Epp's finite extension from separable standardization.
- N01 — partly repaired: the two Lean names now appear in the README; the reading notes remain as N01 above.
- N02 — repaired: 2.1 needs 1.1 rather than all of Layer 1; 1.3 and 1.4 now separate the general reduction from the separable theorem without a dependency cycle.

## Verified sound

Here `K_0`, `K`, `E`, and `M` denote the fields in R01.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: index-type identification | `N = 0, 1, 2` | Empty; `ℚ≥0`; `J_1` precedes `J_2` | Matches Lean | None |
| 0.2: positive Witt coordinates | `M = 1`, `x = t` | `y = −Σ t^{p^n}` gives `y^p − y = t`; quotient class `0` | Positive part vanishes | None |
| 0.2: enlarged finite bound | `p = 3`, `M = 2`, `a = −1` | Bound `3`; generators with pole orders `1, 2` and constants give at most `9³` classes | Finite after scalar repair | R02 |
| 0.2: negative-control sum | `[t⁻¹] + [1]` in `W_2`, `p = 3` | Second coordinate `−t⁻²−t⁻¹`; adding `(0,t⁻²+t⁻¹)` gives `(t⁻¹+1,0)` | Old bound `1` misses pole `2` | Bound repaired |
| 0.2: coefficient scalar action | `M = 1`, `𝔽_9`, `i² = −1` | `[i] = 0`; `[i·i] = [−1] ≠ 0`, trace `1` | Scalar action fails | R02 |
| 0.2: addition degrees | `p = 3`, `S_1(0,X_1,0,0)` | Polynomial `X_1`: ordinary degree `1`, required `3`; weighted degree `3` | Ordinary homogeneity false | R03 |
| 1.3: separability criterion | Standard `K_0/E`; nonstandard `K/E` | `[K_0E^{1/p}:K_0] = p²`; `[KE^{1/p}:K] = p` | Criterion separates the examples | None |
| 1.3: automatic low-dimensional hypothesis | `N = 1, 2`, characteristic `p` | Finite `E`: p-rank `0`; `E = 𝔽_q((t))`: degree `p`, since `t^{1/p} ∉ K` | Automatic | None |
| 1.3: general reduction | `m = 1`, `K_1 = K_0` | `E_m = E^{1/p}`, `E'' = E_m`, `KE_m = M ⊂ K_0^{1/p}`, last degree `p` | Inclusion and separability agree | None |
| 1.3: finite versus separable standardization | Counterexample, `p = 2, 3` | Separable standardization requires degree `p²`, available degree at most `p`; `E^{1/p}` has degree `p²` and works | Counterexample retained correctly | None |
| 1.3: two-dimensional Check | `s^p + t_1s − t_1 = 0`, `θ^p = t_1t_2` | Derivative `t_1 ≠ 0`; `t_1 = s^p/(1−s)`; `(θ/s)^p = t_2/(1−s)` | Parameters `s, θ/s` | None |
| 1.4: induction base | `N = 1` | Number of shared parameters `N−1 = 0`; extension degree `1` suffices | Correct base | None |
| 1.4: separability under base change | Standard three-dimensional field; unramified quadratic constants | Constants' p-rank `2` before and after; adjoining their p-th roots has degree `p²` | Stable in the test | None |
| 1.4(a0): residue-field induction | Identity extension of `K_0/E` | Residue pair `𝔽_p((u))((s))/𝔽_p((s))`; adjoining `s^{1/p}` has degree `p` | Separable residue pair | None |
| 1.4(c): missing last-parameter term | `ξ = t + su^p` | Every `u` exponent divisible by `p`; `[KE^{1/p}:K] = p`, whereas separability requires `p²` | Added hypothesis excludes failure | None |
| 2.2: corrected Prop. 3.1 | `K ∈ LF_p(3)` | `M = KE^{1/p}` standard; `[E^{1/p}:E] = p²`; no separable standardizing constants | Finite formulation fits | None |
| 2.2: quotient versus compositum degree | `M/K`; separable `K_0(u^{1/ℓ})/K_0`, `ℓ ≠ p` | Third coordinates `1/p` versus `1`; separable case gives `ℓ = ℓ` | Difference is real | R01 |
| 2.2: valuation scaling in towers | `K_0 ⊂ K ⊂ M`, element `u` | Direct `v_M(u) = (0,0,1)`; two compositum-index scalings give `(0,0,p)` | Incompatible | R01 |
| 2.3: added Lean-function identification | `p = 2`, `α = 1`, `j = 0, 1, 3` | Prose and Lean give `0, 1, 2`; inverse sends `2` to `3` | Formula agrees | None |

Rows for untouched statements stand as in the previous review, of `d85e53f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FunctionFieldArithmetic §3.1 | Yes, main | Yes | Additive Witt quotient and pairing, lines 656–720; scalars `ℤ/p^M` |
| 1.3 | EtaleDualityAndPerverseSheavesPartII §1.3 | Yes, main | Yes | Finite extension, lines 311–327; used only in the Check |
| 1.4 | HigherLocalClassFieldTheoryFoundations §0.5 | Yes, main | Yes | Finite extensions, including inseparable ones, lines 199–220 |
| 1.4 | FunctionFieldArithmetic §3.1 | Yes, main | Yes | Artin–Schreier–Witt theory, lines 656–720 |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | Yes, main | Yes | Artin–Hasse integrality and inverse, lines 3336–3355 |
| 2.1 | HigherLocalClassFieldTheoryFoundations §0.5 | Yes, main | Yes | Finite extensions, lines 199–220 |
| 2.1 | PadicPeriodRings §2.1 | Yes, main | Yes, dimension one | Completion and fixed-field inputs through §§1.1–1.2, lines 278–292 |
| 2.3 | RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2 | Yes, main | Yes, dimension one | Absolute filtration and finite-separable comparison, especially lines 800–836 |

- Sources: eight locators in arXiv:math/0503200v1 checked for the changed sample: §2.1, Theorem 1 (§2.2), §§2.3–2.4, §2.8, Prop. 3.1, §3.2(a), §8.1; published numbering remains unverified.
- Libraries: opened `WittVector.wittAdd` and `WittVector.add_coeff`, `Mathlib/RingTheory/WittVector/Defs.lean:129,323`; four elaborated signatures compared with the README, no lost binders. Lean statements are unchanged.
- Suppliers: eight changed-section citations resolved above; downstream uses of standardization in LocalAnabelianGeometryPartIII §§4.1–4.2, 5.3–5.5 and 9.3 retain the dimension-two or characteristic-zero hypotheses.
- Automatic checks: all passed, including the targeted build and supplier-gap check; none set aside. Independent dependency check: `depcheck: 158 roadmaps, 1036 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: direct `lake env lean` and a copy with `#check @` for all four declarations both pass with only two `sorry` warnings. Unchanged one-tactic results stand from the previous review.
- Scope and change: only repairs and their consequences were added; no layer changed order. No change outside the three named PR folders; no fingerprint transition for this folder; `core = true`. The description now records the corrected co-Epp theorem and Epp/Artin–Hasse inputs.
- Headlines: co-Epp standardization, the filtration with comparison properties, and Krasner; the unchanged docstring names all three and their unavailable higher-field carriers. No new Lean headline was introduced.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII (main and open #6810), FieldOfNorms (#6810), HigherLocalClassFieldTheoryFesenko and HigherLocalClassFieldTheoryKato; the higher topology belongs to Fesenko §1.1 and is cited, classical field-of-norms theory belongs to FieldOfNorms, and the higher-dimensional standardization and filtration remain owned here. Object searches found no second owner for the changed targets.

Source independence: changed passages only, 11 passages compared with one source, Abrashkin2007's legal arXiv preprint; no copied expression or reused material identified. Largest share: Abrashkin2007, 38 of 54 bracketed source citations. No layer was added, removed or reordered, so the earlier dependency-based arrangement comparison stands. The published text could not be compared.

Research link: the co-Epp theorem, the `J(N)`-filtration and the P-topology are the inputs of Abrashkin's higher field-of-norms functor and analogue of the Grothendieck conjecture (Abrashkin 2007, §§4–9, read in the preprint; Abrashkin 2004, §2); the README's Summary names LocalAnabelianGeometryPartIII as the consumer.

Scope: mainstream mathematics — number theory. Abrashkin, J. Algebraic Geom. 16 (2007), DOI resolves to the AMS (text not readable); Abrashkin, J. Théor. Nombres Bordeaux 16 (2004), read on Numdam. Cited authors do not match the contributor. Lowest rung: higher local fields of HigherLocalClassFieldTheoryFoundations.

## Not verifiable

- The published Abrashkin 2007 text: the sources service reached DOI 10.1090/s1056-3911-07-00470-5, but AMS returned HTTP 403; the changed printed-page locators and the asserted additional equality in §3.2(a) could only be compared with arXiv:math/0503200v1, which has different numbering.
- The complete proof of the separable version of the corrected Theorem 1: the new p-basis obstruction, low-dimensional example and reduction to separable pairs were checked, but the full reduction through cases (a0)–(c) was not certified by the accessible source.
- Unchanged source limitations from the preceding review remain: Abrashkin 2002 and 2003, Hyodo 1986, Ax 1970, Zhukov 2003, Zhukov–Koroteev 1999, Epp 1973 and Serre were not reopened in this incremental review.

## Source issues

- **Error** in Abrashkin2007 at Theorem 1 (§2.2, printed p. 6), §2.8 (printed p. 10), and Proposition 3.1 (§3.2, printed p. 13): the source says every pair admits separable standardization, excluding no inseparable relation between constants; it should exclude the inseparable counterexample from the separable conclusion; affects a stated result.

## For the human reviewers

- The counterexample in README 1.3, lines 276–287, contradicts Abrashkin's unrestricted separable-standardization assertion. Specialist confirmation of the corrected theorem and its induction remains appropriate.
- The published Abrashkin 2007 text, carrying 38 of 54 bracketed source citations, was unreadable; comparison used [arXiv:math/0503200v1](https://arxiv.org/abs/math/0503200v1), whose numbering differs.
- The description's point 2 says the route for group invariance (README 2.4) is the contributor's own; the first-residue-field statement is stated without proof in Abrashkin 2004 §2.2 and rests on the unread Abrashkin 2002.
