# Review of AffineLieAlgebraTensorCategories (pull request #7192 at 2b2273d)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and this incremental re-review of the 38 lines changed since `ab63dbb` found no new one. §0.2 now states `D(L(k, λ)) ≅ L(k, −w₀λ)` with an `sl₃` Check that separates it from the earlier claim, and §4.2 carries the same convention to the quantum side. There are no small corrections and no format notes; one question for the author is carried over, and nothing is left for a human to decide beyond the final approval.

## Deferred findings

- D01 — stands

## Questions for the author

- Carried over, the change does not bear on it. §4.1 assumes `p ≥ p_KL(g)` with `p_KL(E₈) = 32`, so it covers `κ = −32`, the level opposite to `(E₈, 2)`; §5.1 nevertheless excludes `(E₈, 2)`, and Ciamprone–Giannone–Pinzari §1 say the Kazhdan–Lusztig construction does not apply at the levels of the four excluded cases. Is the bound for `E₈` strict, or does Finkelberg's argument need more than §4.1? I could not read Kazhdan–Lusztig IV, Tanisaki or Finkelberg.

## Previous findings

- R01 — repaired: §0.2 now reads "an exact contravariant involution of `O_κ` (Zhang Definition 2.3 and Theorem 2.5), and `D(L(k, λ)) ≅ L(k, −w₀λ)`", with the Check `D(L(k, ω₁)) ≅ L(k, ω₂)` for `sl₃`. The repair introduced no new problem: §§1.1, 2.2, 3.2–3.4 and 4.2 use the same involution `λ ↦ −w₀λ`.
- The small correction of the previous report (the locator "KL I, Theorem 7.9") is applied as proposed: §2.1 reads "(Zhang Theorem 2.5; KL I, Theorem 7.9, as cited by Huang, arXiv:1702.00133, §4)". Its format note is applied: Conventions no longer uses `h` for the Coxeter number, and `w₀` is introduced there.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §0.2 `D(L(k, λ)) ≅ L(k, −w₀λ)` | action at `n = 0`; `sl₃`, `λ = ω₁`; `sl₂`; `κ ∉ ℚ` | `x ⊗ t⁰ ↦ −x*`, so top space `L(λ)*`; `L(ω₁)* = L(ω₂)`; `−w₀ = 1`; `D(M(k, λ)) = M(k, −w₀λ)`, consistent with semisimplicity | true | none |
| §0.2 Check, conformal weights for `sl₃` | `(ω₁, ω₁ + 2ρ)/(2κ)` and the same for `ω₂` | `(2/3 + 2)/(2κ) = 4/(3κ)` on both; at `k = 1`, `κ = 4`: `1/3` | true; the Check fails for "`D` fixes each simple" | none |
| §4.2 `F_κ(D(M(k, λ))) = ∇_q(−w₀λ) = Δ_q(λ)*` | QuantumGroupsAtRootsOfUnity §1.4: `∇(μ) := Δ(−w₀μ)*` at `μ = −w₀λ`; socles; `sl₂` | `∇(−w₀λ) = Δ(λ)*`; socle `D(L(k, λ)) = L(k, −w₀λ)` ↦ `L_q(−w₀λ)` = socle of `∇_q(−w₀λ)`; for `sl₂`, `∇_q(λ)` | true; agrees with `D` as rigid dual (first bullet of §4.2) | none |
| §2.1 closure item, locators | Zhang Theorem 2.5; Huang 1702.00133 §4 | Zhang gives no theorem number of KL I; Huang's proof of Proposition 4.1 names Theorem 7.9 | attribution now correct | none |
| Conventions | uses of the Coxeter number and of `w₀` | Coxeter number used nowhere after the change; `w₀` used in §§0.2, 2.2, 3.2–3.4, 4.2 | consistent | none |

The rows of the untouched statements stand as in the previous review, of `ab63dbb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | AffineLieAlgebras A3.1 | yes, on main | yes | smooth modules |
| 2.1 | VertexOperatorAlgebrasAndTensorCategories §§1.6–1.7, §§9.1–9.2 | yes, on main | yes for real `κ`; the complex-weight form is §2.1's own target | numbered paragraphs on main |
| 4.2 | QuantumGroupsAtRootsOfUnity §§1.3–1.5, 8.1–8.2, 9.1–9.2 | yes, on main | yes | §1.4 defines `∇(λ) := Δ(−w₀λ)*`, the convention §4.2 now uses |

- Source locators checked against the text this round: 3 (Zhang07 Definition 2.3 with its action formula, lines 205–212; Zhang07 Theorem 2.5, lines 228–234; Huang17 §4, lines 296–302); wrong: none.
- Library declarations opened at the pin: none new; the change touches no library name other than `RootPairing.Base.dualCoxeterNumber`, checked in the previous review.
- Cross-roadmap citations resolved for the changed sections: 3 roadmaps, 13 section ids, all found on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AffineLieAlgebraTensorCategories/Suggested.lean` gives no message; the file is unchanged and declares nothing, so there is no signature to compare and nothing to probe with one tactic.
- Dependency check output: `depcheck: 51 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- `metadata.toml` gained `core = true` after `topic = "math.QA"`: the roadmap is algebra (representation theory and tensor categories), so the key is right.
- The pull request's title and description agree with this head: a new roadmap, `Suggested.lean` declaring nothing, the three general inputs of §§2.1, 3.2, 3.4, the secondary locator for KL I Theorem 7.9 as §2.1 now states it. The change since `ab63dbb` is a correction and needs no mention.

Overlap check: read FiniteTypeAVOARealization, TypeAFusionReconstruction, QuantumGroupsAtRootsOfUnity, QuantumGroupModularData, BraidedFusionWittAndCores, SpecialFunctionsTheta; shared: the type-A integral-level statements with FiniteTypeAVOARealization (D01, deferred); nothing else shared, and the change adds no object.

Source independence: changed passages only; 4 passages compared with 2 sources (Zhang07, Huang17), none shared beyond the forced formula for the contragredient action; largest share Zhang07, 13 of about 62 locators; the arrangement was not compared again, since the change adds, removes and reorders no layer.

Research link: §§2.1, 4.1 and 5.1 are the Kazhdan–Lusztig (1993–94) and Finkelberg (1996) equivalences and their vertex-algebraic realization (Zhang 2008, Huang 2017); Huang (2018, §4) poses the remaining cases as Problems 4.2 and 4.4, taken up by Ciamprone–Giannone–Pinzari (2026). Rests on those texts, read.

Scope: mainstream mathematics — Kazhdan–Lusztig I–IV, J. Amer. Math. Soc. 6–7 (1993–94); Finkelberg, Geom. Funct. Anal. 6 (1996); Huang, Commun. Contemp. Math. 10 (2008); Zhang, New York J. Math. 14 (2008); Frenkel–Zhu, Duke Math. J. 66 (1992). Zhang checked on the journal's volume page, the others from Zhang's and Huang's bibliographies; no author matches kim-em.

## Not verifiable

- Kazhdan–Lusztig I–IV (J. Amer. Math. Soc.): not readable legally; KL I Theorem 7.9 only through Huang 1702.00133 §4. The statement `D(L(k, λ)) ≅ L(k, −w₀λ)` was derived from Zhang's Definition 2.3 and Theorem 2.5 instead.
- Finkelberg 1996 and its erratum, Frenkel–Zhu 1992, Kac's book and Kac–Peterson 1984: as in the previous review; the change does not touch what they are cited for.

Automatic checks set aside as false positives: the check that every cited section of another roadmap can be found reported twenty citations as unresolved. Nineteen cite sections of VertexOperatorAlgebrasAndTensorCategories that main has as numbered paragraphs (`0.3a`, `2.2a`, `9.1`, `10.3b`, …) rather than headings, which the check does not read as definitions; each was opened on main. The twentieth cites BraidedFusionWittAndCores §3.2, a new roadmap in another author's open pull request, which has that section at its head. None is in a line the change touched.

## Source issues

- none

## For the human reviewers

- none
