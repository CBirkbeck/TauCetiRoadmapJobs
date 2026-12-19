# Review of HomogeneousDynamicsOnHyperbolicManifolds (pull request #7159 at 5bc6b35)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. The `n = 3` clause of §7.3 is now an inequality for a density supported over an arc of bounded length and bounded height, with the counterexample kept as a negative control; the limit in the route of §7.2 is `vol(Γ\G)⁻¹`; the three equidistribution headlines are stated in `Suggested.lean`. There is one format note, not blocking, and nothing is left for a human to decide.

## N01 — The hypothesis of `totallyGeodesic_equidistribution` is written differently in the README and in Lean, and no sentence says they agree.

§2.6 assumes that `Γ ∩ gHg⁻¹` is a lattice in `gHg⁻¹` and deduces the closed orbit and its probability; the Lean statement assumes an `H`-invariant probability `ν` carried by the orbit `x H`. The two agree (such a `ν` pulls back to an invariant probability on `(H ∩ g⁻¹Γg)\H`, so the stabilizer is a lattice in `H`, the orbit is closed and `ν` is its unique invariant probability), so nothing is wrong; one clause in §2.6 after the name would let a reader match the two forms.

## Previous findings

- R01 — repaired: "for every such `γ`, every `C¹` function `ψ` on `N¹(γ)` supported over an arc of `γ` of length at most `1` … whose points have height at most `q t`", with an explicit inequality and the `p^k g` negative control.
- R02 — repaired: "each contributing at most `K(ε) e^{−L}` …, while the sum tends to `vol(Γ\G)⁻¹`."
- C01 — repaired: `horosphere_equidistribution`, `sphere_equidistribution` and `totallyGeodesic_equidistribution` are stated, and the docstring says how the Haar measures of `K` and `N⁺` enter.
- C02 — repaired: "ProbabilisticAndMetricNumberTheory §4.9b proves that it is a lattice, and FuchsianOrbifolds §2.1 gives its covolume `π/3`"; the supplier contract line says the same.
- C03 — repaired: "the homogeneous form obtained by applying the printed bound to `f/‖f‖_{C¹}`" in §7.3 and "both print `χ(S)` where the positive count needs `|χ(S)|`" in §7.4.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.3, `n = 3` (new inequality) | `γ_k` = axis of `p^k g`; thickening scale `ε = e^{−q't}` | `ψ` over height `≤ qt` excludes the high arcs; overlaps of a unit box at height `h`: `≤ C e^{2h}`; error `e^{2qt} e^{−q₀t} ε^{−k} + ε`, exponentially small for small `q, q'` | true | none |
| 7.3 partition of unity | arc of length `ℓ` | `≤ ℓ + 1` pieces, each `‖ψχᵢ‖_{C¹} ≤ C‖ψ‖_{C¹}`; sum `C e^{−qt}(1 + ℓ)` | true | none |
| 7.3 Check | `t` fixed, `f` below height `1` | below height `1 + t`: length `O(t + 1)` of `2 log k + O(1)`; average `→ 0` vs `∫ f > 0` | true | none |
| 7.3, `n = 2` clause | `f ↦ f/‖f‖_{C¹}` | printed `C₂e^{−qt/5}(1/a + ‖f‖)` (KM2015 line 2981) at norm 1: `C₂(1/a + 1)`; rescaled: `C₂(1 + 1/a)‖f‖` | true | none |
| 7.2 route | `∫ f dm_G = 1` | `∫ f_F dμ_Γ = vol⁻¹`; `vol · vol⁻² = vol⁻¹`; README now `vol(Γ\G)⁻¹` | true | none |
| 7.4 clause | sign of `χ(S)` | KM2015 lines 662 and 3160 print `χ(S) < 0`; count `> 0` needs `|χ(S)|` | true | none |
| 1.5 Check | `PSL(2, ℤ)` | §4.9b: lattice only; FuchsianOrbifolds §2.1: area `π/3` of `{|x| ≤ 1/2, |z| ≥ 1}` | true | none |
| `symmetricSubgroup n k` | `g = 1`; `a_t` in `n = 3, k = 2`; `k = n`; `k = 0` | `1 ∈ H` (proved in a probe); `a_t ∉ H` for `t ≠ 0`, entry `(0,1) = sinh t` (proved); `k = n`: `H = G`; `k = 0`: `H = K`; both excluded by `1 ≤ k < n` | `SO₀(k,1) × SO(n−k)`: block determinants `1·1`, `x₀ > 0` preserved | none |
| README 2.6 conjugation | permutation `e_{k+1} ↦ e₁`, `e_1..e_k ↦ e_{n−k+1}..e_n` | odd permutation: flip the sign of one `e_i`, `i ≤ k`, so `det = 1` and `c_t ↦ a_t` (not `a_{−t}`) | true | none |
| `horosphere_equidistribution` | `ν = 0`; `N⁻` in place of `N⁺`; signed `ψ` | `ν = 0`: `0 → 0`; `ν` is `c·`Haar of the closed `N⁺ ≅ ℝ^{n−1}`; `x u a_t = x a_t (a_{−t} u a_t)` expands exactly when `a_t u a_{−t} → 1`; bounded `f`: no mass escapes since total mass is `∫ψ` | true | none |
| `sphere_equidistribution` | `n = 1` (excluded); uniqueness of `κ` | stabilizer of `e₀` is `SO(n)`, compact; a left-invariant Borel probability on it is Haar; subtype σ-algebra equals Borel (proved in a probe for `n = 3`) | true | none |
| `totallyGeodesic_equidistribution` | orbit not closed; `k = 1` | invariant probability on `x H` forces `H ∩ g⁻¹Γg` to be a lattice, hence orbit closed and `ν` unique; `X₁ ∈ 𝔭 ∩ 𝔮` since `e₀ ∈ V`, `e₁ ∈ V^⊥`, so `H a_t → ∞` in `H\G` | true | N01 |

The rows for the untouched statements stand as in the previous review, of `905443c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 Check | ProbabilisticAndMetricNumberTheory §4.9b | yes | yes | `modularQuotient_existsUnique_invariant`: the modular group is a lattice |
| 1.5 Check | FuchsianOrbifolds §2.1 | yes | yes | covolume `π/3` |
| 1.5 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | `lattice_invariant_probability_unique` and the quotient topology, for second countable locally compact `G` and discrete `Γ`; covers `G_n` |
| 1.5 | GeometricTopology §7.1 | yes | yes | a complete hyperbolic manifold is `ℍⁿ/Γ` with `Γ` discrete torsion-free; its volume is that of a fundamental domain; isometries transitive on orthonormal frames |
| 1.5 | GeometricTopology §7.3 | yes | yes | Margulis lemma for `ℍⁿ` and the cusp ends of finite-volume hyperbolic 3-manifolds; used for the cusps when `n = 3` |
| 1.5 | FuchsianOrbifolds §3.3 | yes | yes | horodiscs at the cusps, the `n = 2` case of the finite-generation route |
| 1.5 | FuchsianOrbifolds §4.1 | yes | yes | cusp neighbourhoods of the quotient, `n = 2` |

- Source locators checked against the text this round: 4 (Kahn–Markovic 2015 Lemma 3.1, Theorems 3.2, 11.1, 11.3; KM2015 lines 462, 660, 2980, 3156).
- Cross-roadmap citations resolved on main: 7 (the rows above; §§2.4, 2.6, 7.2 and 7.3 cite no other roadmap on their `*Needs:*` lines); §7.3's new `*Needs:*` items §1.5 (injectivity radius `c_Γ e^{−ht}`) and §4.4 (height) read in this README.
- Dependency check: `depcheck: 46 roadmaps, 156 edges, 0 problem(s)`; no upward or cyclic line. No change outside the folder.
- Automatic checks: all passed at this head.
- Elaboration: `Suggested.lean` elaborates at the pins with 12 `sorry` warnings and nothing else. `#check @…` of the three new theorems compared with README §§2.4 and 2.6: same hypotheses (`n ≥ 2`, lattice, invariant probability, `1 ≤ k < n`), every binder in the signature.
- Padding: `simp` and `aesop` close none of the three new theorems.
- Pull request text: title and description agree with this head (the three equidistribution statements and the Layer 7 docstring bullet are described).

Overlap check: read SurfaceSubgroupsOfHyperbolicThreeManifolds, GeometricallyFiniteKleinianGroups, GeometricConvergenceOfHyperbolicManifolds (open) and SpecialFunctionsRankOneSymmetricSpaces, BallQuotientsAndComplexHyperbolicLattices, SpecialFunctionsGroupModels (main) in the previous round; the change adds no object, so owners stand: Layer 7 counts and exponential mixing → this roadmap; Patterson–Sullivan theory → GeometricallyFiniteKleinianGroups; `ℍⁿ`, `SO₀(n,1)`, spherical functions → SpecialFunctionsRankOneSymmetricSpaces; Selberg's lemma → BallQuotientsAndComplexHyperbolicLattices §6.3.

Source independence: changed passages only: 5 passages compared with 2 sources (Kahn–Markovic 2015, Kahn–Wright 2021), none shared; largest share Kahn–Wright 2021, 7 of about 20 theorem-level locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layers 6 and 7 are the exponential-mixing and counting inputs of Kahn–Markovic's surface subgroup theorem (2012, Theorem 4.2, Lemma 4.4), of their proof of the Ehrenpreis conjecture (2015, Theorem 3.2, Appendix 2) and of Kahn–Wright's cusped theorem (2021, Lemma 3.1, Theorem 3.2); this rests on the sources read.

Scope: mainstream mathematics — the headline targets are stated in Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), Kahn–Wright, Duke Math. J. 170 (2021), and Eskin–McMullen, Duke Math. J. 71 (1993); venues as verified in the first round on the journal pages and arXiv journal references. The cited works' authors do not include the pull request's author.

## Not verifiable

- Eskin–McMullen 1993, Theorem 1.2 (named in the docstrings of the two new statements of §2.6): no legal copy was found in the first round; the statements were checked as mathematics (rows above), not against the text.
- Kahn–Wright, *Counting connections in a locally symmetric space*, Theorem 3.11 (§7.5): no legal source; unchanged since the previous review.

## Source issues

- **Misprint** in KM2015 at Theorem 3.2 (arXiv v4, p. 16) and Theorem 11.3 (p. 76): the source says the count is `δ⁶e^L/(8π²χ(S))`, which is negative since `χ(S) < 0`; it should be `δ⁶e^L/(8π²|χ(S)|)`; affects nothing.
- **Error** in KM2015 at Theorem 11.1 (arXiv v4, p. 72): the source says the error is `C₂e^{−qt/5}(1/a + ‖f‖_{C¹})`, which is not homogeneous in `f` and by scaling would give a bound with no `1/a` term; it should be `C₂e^{−qt/5}(1 + 1/a)‖f‖_{C¹}`; affects a stated result.

## For the human reviewers

- none
