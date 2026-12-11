# Review of GenusOneCurvesAndJacobians (pull request #5442 at 3460ee3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 122 changed lines since `eb02585`. I checked the rewritten §§1.4–1.5, the new §1.6 with its integral statement, the re-pointed citations in §§2.4, 2.6 and 7.2, their locators against [Fi], [CFS] and [Fi5m], the supplier citations, and the record of the merge-base README. Both findings of the previous review are repaired and no finding remains: the uniqueness of the normal form now stands in §1.5 with a route that uses only §§0.2, 1.1, 1.2 and 1.4, and §1.6 carries its own sources. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The supplier contracts do not list two items that §1.6 now cites

§1.6 (lines 439–440 and 461–463) cites ArithmeticStatisticsPartII §1.7 for the case m = 3 of the transitivity of `SL_m(O)` on `ℙ^{m−1}(K)`, and names Mathlib's `IsPrincipalIdealRing` in its *Needs:* line. Neither appears in the contracts at the end: the list "From §1.7" (lines 1461–1463) has no entry for the unit "Primitive vectors extend to special linear matrices", and the Mathlib list (lines 1421–1429) has `Matrix.SpecialLinearGroup` but not `IsPrincipalIdealRing`. A reader who takes the contracts as the complete list of what is consumed misses both. Adding the two names to those lists closes it.

## C02 — Untouched text: §7.2's route takes the model for `D = (n−1)O + P` from "the explicit models of §1.4", which states only the models for `n·O`

In the route of §7.2 (lines 1293–1294) the integral model of level 0 for `D = (n−1)O + P` is said to be built "by the explicit models of §1.4". §1.4 states the models `π_n` of `n·O` only; its locator names [CFS], Lemma 3.12, p. 14, which is the source's model for `(n−1)O + P` at an integral point, but the section does not state it. With the integral statement now in §1.6 the route does not need it: [CFS], p. 13, deduces every class from `n'·O` (with n' = n ± 1) by one unprojection or projection. Either say in §7.2 that the models for `n·O` come from §1.4 and every other class from §1.6, or state the models of Lemma 3.12 in §1.4.

## N01 — Convention 8 still defines `ω_Φ` "for non-singular Φ", while §1.5 now takes models whose curve is smooth of genus one

§1.5 (line 396) was reworded so that it does not rest on §1.3, but it refers to convention 8 (line 140), where `ω_Φ` is introduced for non-singular Φ, and convention 4 defines non-singular by `Δ(Φ)`. The two classes agree by §1.3, so nothing is false; wording convention 8 as "for Φ whose curve is smooth of genus one" would make §1.5 read without §1.3, as its *Needs:* line says.

## Verified sound

Previous findings, at this head:

- R01 (uniqueness in §1.4 hid a cycle): repaired. §1.4, lines 385–387, now reads "properly equivalent to `π_n(0, 0, 0, A, B)` for some A, B. The uniqueness of A and B is in §1.5"; §1.5, lines 403–406, states uniqueness, with the route of lines 410–413. Needs graph: §1.4 → 1.1–1.2; §1.5 → 0.2, 1.1, 1.2, 1.4; §1.3 → 1.4, 1.5; §1.6 → 1.1–1.5. Acyclic, and no statement uses a section its line omits.
- R02 (sources of §1.6 left in §§1.4–1.5): repaired. §1.6, lines 465–467, has the locators; §1.4 keeps [Fi] 4.7, 4.13 (existence), §6 and [CFS] 3.11–3.12; §1.5 cites [Fi] 5.19, 5.20–5.22 and the proof of 4.13.
- C01 (heading of §1.4): repaired by the sentence at lines 386–387. C02 (perfect field): repaired, line 446. C03 (integral unprojection): repaired, lines 439–444 and 450–457. N01 (lost "For the proof"): repaired, line 457.

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §1.5 uniqueness of the normal form (new place) | `π_3(0,0,0,1,0)`, `π_3(0,0,0,16,0)`; `u = i`; `u = −1` | properly equivalent ⇒ `(A, B) = (A', B')` | `γ_3([1/2;0,0,0])`: det 2, invariants `(−48, 0)` vs `(−768, 0)`; `u = i`: `(A, −B)`, det `−i`; `u = −1`: det `−1`. Only `u = 1` has det 1 | agrees; route uses §0.2 only |
| §1.4 existence, *Needs* §§1.1–1.2 | `Φ = gπ_n(φ)`, `det g = λ` | properly equivalent to a short Weierstrass model | `g·γ_n([λ;0,0,0])` has det `λ·λ⁻¹ = 1`; `[λ;0,0,0]` sends `(A, B)` to a short model again | agrees |
| §1.6 transitivity of `SL_m(O)` | `O = ℤ`, `(2 : 3)`; `O = ℤ[√−5]`, `(2 : 1+√−5)` | PID ⇒ transitive | `[[2,1],[3,2]]`, det `4 − 3 = 1`; over `ℤ[√−5]` the ideal `(2, 1+√−5)` is not principal, no primitive representative | agrees; hypothesis used |
| §1.6 integral unprojection 2 → 3 | `π_2(0,0,0,A,B)`, `P = (1 : 0 : 0)` | integral model of degree 3, same Δ | `f₁ = z`, `f₂ = 0`, `f₃ = x³ + Axz² + Bz³`; cubic `zY² − f₃ = π_3`; `c₄ = −48A` both | agrees |
| §1.6 integral unprojection 3 → 4 | Weierstrass cubic, `P = (0 : 1 : 0)`, `ℓ = (x, z)` | integral, same Δ | `q₁ = −y² + Axz + Bz²`, `q₂ = −x²`; pair is `[M, I]π_4`, `M = [[0,−1],[1,0]]`, det 1; `c₄ = −48A` both | agrees |
| §1.6 integral projection 4 → 3, 3 → 2 | model through a coordinate point | no pure power of that coordinate | quadrics `ℓ_i x₄ + q_i`; cubic `f₁y² − f₂y − f₃`; quartic `(f₂, f₁f₃)`, `P² + 4Q = f₂² + 4f₁f₃ = F_U` | agrees with ArithmeticStatisticsPartII §1.7 |
| §1.6 n = 2, `y ← y + ηx²` | `P = (1 : 0 : η)` | `η ∈ O` | `η² + P(1,0)η − Q(1,0) = 0`, monic over O; substitution `[1, (η,0,0), I]` has det 1 | agrees |
| §1.6 unprojection 4 → 5 | `π_4(0,0,0,A,B)`, `P = (0:0:0:1)` | integral model of degree 5 | `Q₁ = x₁·x₄ + x₂·(−x₂)`, `Q₂ = x₁(−Ax₂ − Bx₁) + x₂(−x₄) + x₃·x₃`: integral `α_i`, `β_i` | integral part agrees; equality of Δ rests on [Fi5m] Lemma 2.4 |
| §1.6 geometric invariants, perfect K | Weierstrass cubic; `λU` | `c₄(Φ)`, `c₆(Φ)` | `(E, dx/2y)`: `(−48A, −864B)`; `ω_{λU} = λ⁻¹ω_U`, both sides `×λ⁴`, `×λ⁶` | agrees |
| §2.4 route via §1.6 | Fermat cubic, `(c₄, c₆) = (0, 5832)` | `Y² = X³ − 314928` | `54·5832 = 291600 + 23328 = 314928` | agrees |
| §2.6 via §1.6 | plane cubic with `(0 : 1 : 0)` | compatible with `β_2` | `E⟨2⁴c₄, 2⁶c₆⟩ → E⟨c₄, c₆⟩` is `β_u` with `u = 2` | agrees |
| §7.2 route via §1.6 | DVR, n = 3, `D ∼ 2·O + P` | level 0 kept | DVR is a PID; `π_2` of a minimal equation, then 2 → 3 keeps integrality and Δ | agrees (C02 on the §1.4 clause) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | AlgebraicCurves §§9.1–9.3 | yes, on main | yes: one-dimensional `Ω[F⁄k]`, expansions, comparison | clause unchanged |
| §1.5 | JacobianChallenge Layer B (§B.3) | yes, on main | yes: genus as `h⁰(Ω¹)` | clause unchanged |
| §1.6 | ArithmeticStatisticsPartII §1.7, projection of a plane cubic from a rational point | yes, on main | yes: `U = f₁y² − …`, `F_U`, `(I, J)(F_U) = (c₄, 2c₆)` | moved from §1.4 |
| §1.6 | ArithmeticStatisticsPartII §1.7, case m = 3 of transitivity | yes, on main | yes: primitive vector in `O³` over a PID is a column of a matrix in `SL₃(O)` | new; missing from the contracts (C01) |
| §2.6 | ArithmeticStatisticsPartII §1.5, soluble binary quartic forms | yes, on main | yes | clause unchanged |
| §7.2 | RelativeJacobiansAndIntegralCurveModels Layers 0 and 3 | yes, on main | yes: Dedekind models; Néron comparison | clause unchanged |
| §7.2 | EllipticCurves Layer 4 | yes, on main | yes: minimal models over a DVR | clause unchanged |

- Source locators checked against the text: 19, all with printed pages. [CFS]: Lemmas 3.9–3.10 p. 13, 3.11–3.12 pp. 13–14, 3.13 p. 14, 3.14–3.15 pp. 15–16, proofs of 3.9–3.10 pp. 16–17, Theorems 2.8, 3.4–3.6, 3.8, 4.2, 4.3, 4.13 (CFS lines 225, 361–413, 466, 496–630, 687, 737, 1013). [Fi5m]: Lemmas 2.3–2.4 pp. 4–5, proof of Theorem 2.2 p. 5, Theorems 1.1, 2.1, 3.1 (Fi5m lines 53, 103, 129–176, 188). [Fi]: Proposition 4.7 p. 10, Lemmas 5.20–5.22, proof of Proposition 4.13 and Proposition 5.23 p. 24, Proposition 2.3 p. 4, Theorem 4.4 p. 9 (Fi lines 139, 339, 373–380, 1025–1058).
- Sampled targets that fall in the change: §§2.4, 2.6, 7.2, checked as above. The other sampled targets lie in text the change neither touches nor affects.
- Record: 35 lines of the merge-base README are removed or rewritten; each statement, Check and locator among them stands in §§1.4–1.6 at the head. No layer or item is removed, no id changes subject; the heading of §1.4 is unchanged.
- Library: `IsPrincipalIdealRing` and `Matrix.SpecialLinearGroup` exist at the pinned Mathlib; it has the two-dimensional case only (`IsCoprime.exists_SL2_col`, `Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), and neither library nor another roadmap on main states general m.
- Dependency check: `depcheck: 27 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else; the file is unchanged since the merge base, so the earlier padding probe and signature comparison stand.
- Pull request's text against the head: the paragraph on this roadmap agrees with it (seven citations of §1.6 counted: two in §2.4, three in §2.6, two in §7.2; §1.4 needs §§1.1–1.2; the listed locators are those of §1.6). Headline theorems: no statement of one changes.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartI and EllipticSurfacesAndUniruledness (main). The projection quartic and the case m = 3 of transitivity belong to ArithmeticStatisticsPartII §1.7 and are cited; the general-m statement, the unprojections and their integrality are stated nowhere else; nothing is owned twice. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 8 passages compared with 3 sources ([Fi], [CFS], [Fi5m]), none shared beyond statements of a dozen words that the mathematics forces; the route for integrality is arranged differently from the proofs of [CFS] Lemmas 3.9–3.10. Largest share [Fi]. No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010); Layer 7 is their minimisation and reduction, with Fisher (2013) in degree 5. The integral unprojection of §1.6 is the step by which those papers prove the minimisation theorem. Rests on the README and the texts read.

## Not verifiable

- [We] (§2.6, on a changed line): the citation has no theorem number and the text is behind a paywall; not read.
- Equality of the discriminants of the degree-4 and degree-5 models in §1.6: not recomputed (it needs the degree-5 invariants); it rests on [Fi5m], Lemma 2.4, p. 5, read at its locator.

## Source issues

- **Misprint** in CFS at the proof of Lemma 3.10(i), p. 16: the source says the point may be taken to be `(0 : 0 : 1)` and the cubic is then of the form (3.5); it should be `(0 : 1 : 0)`, the point of (3.5) in Lemma 3.14; affects nothing.

## For the human reviewers

- none
