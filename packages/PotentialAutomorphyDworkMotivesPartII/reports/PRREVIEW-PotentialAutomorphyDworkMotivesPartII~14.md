# Review of PotentialAutomorphyDworkMotivesPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three changed lines narrow citations of EllipticCurves Layer 3 to EllipticCurves §3.3, the new section this pull request cuts out of that layer. They are in the proof sketches of §9.11 and §9.12 (the ordinary or supersingular type of a reduction with a given `j`-invariant) and in the statement paragraph of §9.13 (the trace criterion for supersingularity). §3.3 at this head exists and states both facts, so the change is accepted with no finding. There is one small correction about untouched text (the four "must provide" contracts inherited from `main`, two of which suppliers on `main` now state) and one format note; nothing is left for a human to decide.

## C01 — Untouched text: the four supplier contracts in "must provide" form, inherited from `main`, can now be cited or stated as sections, and two of them already are

The supplier contracts (README lines 1683, 1705, 1719 and 1721, used at lines 388, 1233 and 1266) still ask ComplexComparisonPartII, LefschetzPencilsAndVanishingCycles and PadicDifferentialEquationsAndRigidCohomology to provide four statements. This pull request did not write them and they do not block. Two now stand on `main`:
- LefschetzPencilsAndVanishingCycles §1.13 (specialization of tame local monodromy at a point) states the tame-point specialization: inertia acts by `ρ_∞(t(σ)^d)`, and the monodromy operator is `d·N_∞`.
- ComplexComparisonPartII §C5.8 states Griffiths's residue isomorphism onto `gr_F^{m−q} H^m(X, ℂ)_prim`. It does not state the clause that an automorphism `g` with `F ∘ g = F` acts by `P ↦ det(g)·(P ∘ g)`.

A separate pull request would:
- cite §1.13;
- cite §C5.8 and state the equivariance clause, either as a new section at the end of ComplexComparisonPartII Layer C5 or here (it follows from `g*Ω₀ = det(g)·Ω₀`);
- state the crystalline-companion and Drinfeld–Kedlaya slope statements as new sections at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (after its last unit, next to §RD.3.34 on convergent `F`-isocrystals), and cite them.

## N01 — §3.3 covers the supersingularity half of "same `j`-invariant, hence the same type" in §§9.11–9.12; naming the library declarations for the other half would help

In the proof sketches of §9.11 (line 1513) and §9.12 (line 1538), a reader who opens EllipticCurves §3.3 finds the geometric definition and its invariance under base change, but not that curves with equal `j` become isomorphic over an algebraic closure. Mathlib `WeierstrassCurve.exists_variableChange_of_j_eq` (separably closed field) and Tau Ceti `WeierstrassCurve.isSupersingular_variableChange_iff` give that step, and could be named beside §3.3.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §9.13 sentence: trace 1 ⇒ ordinary, trace 0 ⇒ supersingular, by §3.3 | `y² = x³ + 3x + 2`, `y² = x³ + 1` over 𝔽₅; `y² + y = x³ + x` over 𝔽₂ | 5 points, trace 1, `5 ∤ 1`: ordinary; 6 points, trace 0, `5 ∣ 0`: supersingular; 5 points, trace −2, `2 ∣ −2`: supersingular with trace ≠ 0 | holds; criterion is `p ∣ a`, not `a = 0`, as cited |
| EllipticCurves §3.3 trace criterion (cited supplier) | `y² = x³ − x` / 𝔽₃; `y² = x³ + x` / 𝔽₅ | 4 points, trace 0, supersingular; 4 points, trace 2, `5 ∤ 2`, ordinary; Tau Ceti `isSupersingular_iff_dvd_frobeniusTrace` matches | holds |
| §§9.11–9.12: same reduced `j` ⇒ same type | `y² = x³ + 1`, `y² = x³ + 2` over 𝔽₅ (both `j = 0`); char 2 | 6 and 6 points, traces 0, 0: both supersingular; char 2: supersingular ⇔ `j = 0` (Tau Ceti) | holds; type depends on `j` only |
| headline `exists_ellipticCurve_frobeniusTrace` | `p = 2`, `β ∈ {0, 1, −2, 3}` | `y²+y=x³`: 3 pts, β=0; `y²+xy=x³+x²+1`: 2 pts, β=1; `y²+y=x³+x`: 5 pts, β=−2; β=3: `9 > 8`, 0 points impossible | README and Lean agree (`b^2 ≤ 4p`, `ZMod p`) |
| Waterhouse Thm 4.1 at `q = p` (§9.13 parenthesis) | `p = 2, 3, 5, 7` | `p∣β` with `β² ≤ 4p`: {0,±2}, {0,±3}, {0}, {0}; admissible: 0, ±p only for `p ≤ 3` | union is all `β² ≤ 4p`, as stated |
| §5.12 (seeded sample, cited by changed §9.12 sketch) | Qian Prop 3.7 hypotheses vs §9.12 use | source: two distinct residue characteristics, max > 10; §9.12: `p ≠ q`, `max(p, q) > 10` | locator and hypotheses match |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.11 sketch | EllipticCurves §3.3 | yes, at this head | yes: geometric supersingularity, invariance under any field extension | new citation; this pull request creates §3.3 |
| 9.12 sketch | EllipticCurves §3.3 | yes | yes, same use | new citation |
| 9.13 | EllipticCurves §3.3 | yes | yes: supersingular ⇔ characteristic divides trace | new citation |
| 9.11, 9.12 | EllipticCurves Layers 3–4 | yes | yes; §4.3(iii) good reduction from unramified `E[N]`, `N ≥ 3` prime to residue characteristic | Needs line, unchanged |
| 9.11, 9.12 | ModularCurves §5.3 | yes, main | yes: twisted curve `Y(ρ)` | unchanged |
| 9.11, 9.12 | ModularCurvesPartII §§5.14, 6.8 | yes, main | yes: §6.8(1)–(4), `r ≥ 3`, geometric irreducibility, mod-`p` monodromy `SL₂(𝔽_p)` for `p ∤ r` | unchanged |
| 9.11, 9.12 | PotentialModularityAndCompatibleSystems §2.20 (§1.7 for 9.12) | yes, main and head | yes: CM `F` Galois over ℚ, smooth geometrically irreducible `T`, local opens, surjective finite quotient | unchanged |
| 9.11, 9.12 | LocalGaloisDeformationRings §§6.8, 6.19 | yes | yes: "connects", `ρ_{n,m,0}` for `p > nm` | unchanged |
| 9.13 | EndoscopicTransferAndUnitaryTraceComparison §8.3 | yes | yes: Honda–Tate, invariants, `2 dim A = e[K:ℚ]` | unchanged |
| 9.13 | FaltingsFinitenessAndIsogenyTheorems §R28.6.1 | yes | yes: elliptic curves as one-dimensional abelian varieties | unchanged |

- Source locators checked against the text: 4 (WATERHOUSE69 Theorem 4.1, printed p. 536, line 619; QIAN23 Proposition 3.7, p. 16, line 738; BCGNT25 Proposition 4.4.2, p. 47, line 2388, and Remark 4.4.3, pp. 47–48, line 2410; BCGNT25 proof of Theorem 6.2.4, pp. 66–67, lines 3253–3347).
- Library declarations opened at the pins: Mathlib `WeierstrassCurve.exists_variableChange_of_j_eq` (AlgebraicGeometry/EllipticCurve/IsomOfJ.lean); Tau Ceti `WeierstrassCurve.IsSupersingular`, `isSupersingular_baseChange_iff`, `isSupersingular_variableChange_iff` (AlgebraicGeometry/EllipticCurve/Supersingular.lean), `isSupersingular_iff_dvd_frobeniusTrace` (Isogeny/Frobenius/Supersingular.lean).
- Cross-roadmap citations resolved: 11 (the table above), plus ComplexComparisonPartII §C5.8 and LefschetzPencilsAndVanishingCycles §1.13 for C01.
- Record: README at the merge base against the head: 10 layers, none removed or retitled, no heading or item removed; `Suggested.lean` unchanged since `66d1f26`; `main` has not changed this folder or EllipticCurves since `66d1f26`.
- Automatic checks: all passed. The four inherited supplier gaps are C01.
- Dependency check: `depcheck: 35 roadmaps, 169 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, with only `declaration uses 'sorry'` warnings (9).
- Pull request text: 87 READMEs changed against `main`, matching the description; every changed file is in a folder this pull request names. The sentence on citations that now name a single section covers the three changed lines.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII. One shared object: the self-dual Dwork switch and its pencil data (§§1.1, 6.8, 7.8, 7.10, 9.4), owned here and consumed by PotentialAutomorphyInfrastructurePartII. Nothing else is shared. The open pull requests that change this folder at other lines (the gap-closing one and the core-roadmap marking) keep "EllipticCurves Layer 3" in these lines, drop no id cited here, and are ordered by the description's shared-folder paragraph.

Source independence: changed passages only. 3 passages compared with 2 sources (BCGNT25 pp. 66–67; WATERHOUSE69 Theorem 4.1), none shared beyond formulas. Largest share: Qian (QIAN23/QIAN21), about 120 of roughly 350 source mentions. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layer 9 builds the auxiliary systems in the `p`–`r` switch of Boxer–Calegari–Gee–Newton–Thorne (2023), proof of Theorem 6.2.4, toward Ramanujan and Sato–Tate for Bianchi modular forms. It rests on the Dwork motives of Qian (2021) and Barnet-Lamb–Geraghty–Harris–Taylor (2011), and §9.13 is Deuring–Waterhouse (1969, Theorem 4.1). This rests on the README overview and BCGNT25 §6.2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
