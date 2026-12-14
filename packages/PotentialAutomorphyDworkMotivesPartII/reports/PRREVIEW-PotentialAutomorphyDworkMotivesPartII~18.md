# Review of PotentialAutomorphyDworkMotivesPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 79 lines changed since `e08abbd`: accepted, with no finding. Every changed line of the README is `main`'s text, brought in by the merge of `main`: three of the four "must provide" contracts are now citations of ComplexComparisonPartII §C5.8, LefschetzPencilsAndVanishingCycles §1.13 and PadicDifferentialEquationsAndRigidCohomology §RD.3.55, each of which exists and states what §§2.1, 7.10 and 7.12 use, and the new step of §7.12 that passes the slope bound to coefficients in `L` is correct. Against `main` the folder still differs only by the three "EllipticCurves §3.3" lines the previous review accepted. There is one small correction (the one contract still in "must provide" form, inherited from `main`) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Untouched by this pull request: the crystalline-companion contract is still in "must provide" form, and no roadmap states Abe's theorem

§7.12 (line 1266) says that it "uses the requirement `gap:curve-crystalline-companions` stated in the contract with PadicDifferentialEquationsAndRigidCohomology", and the contract (line 1723) asks that roadmap for a crystalline companion of an irreducible lisse `ℚ̄_ℓ`-sheaf with finite-order determinant on a smooth curve over a finite field. The text is `main`'s and this pull request did not write it, so it does not block; but an implementer of §7.12(iii) has no section to build on. PadicDifferentialEquationsAndRigidCohomology has no section on companions at this head, and the one roadmap on `main` that states companions on curves, GlobalShtukasAndFunctionFieldLanglands §§6.2 and 6.6, gives `ℓ′`-adic ones for `ℓ′ ≠ p` and says of its argument that it does not give crystalline companions.

The repair, in a pull request of its own: state Abe's theorem as a new section at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (after §RD.3.55), with the locator this README already gives through Drinfeld–Kedlaya §5.1 (Abe, Theorem 4.4.1), and cite that section from §7.12's *Needs:* line, its route and the supplier contract. Nothing is asked of this pull request.

## N01 — §3.3 gives the invariance of the type under field extension, not the step "equal `j`, hence isomorphic over an algebraic closure" that §§9.11–9.12 also use

Carried from the previous review; the lines (1517 and 1541) are unchanged. "…has the `j`-invariant of that of `D_v`, hence the same ordinary or supersingular type (EllipticCurves §3.3)" uses two facts, and §3.3 supplies one. The other is Mathlib's `WeierstrassCurve.exists_variableChange_of_j_eq`, with Tau Ceti's `WeierstrassCurve.isSupersingular_variableChange_iff` carrying the type across it; naming them beside §3.3 would let a reader find the whole step.

## Previous findings

- none: the previous review, of `e08abbd`, accepted with no finding. Its small correction C01 (four "must provide" contracts) is repaired for three of the four by `main`'s text; the fourth is C01 above. Its format note is N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §2.1 route: "§C5.8 with `m = N − 2`, `d = N`, `q = k − 1`" | general `N`; `N = 5` | `deg X^{b−1} = kN − N`; `(q+1)d − m − 2 = kN − N`. `F^{m−q} = F^{N−1−k}`. `N = 5`: Jacobian pieces of degree 0, 5, 10, 15 have dimension 1, 101, 101, 1 | agrees with `gr_F^{N−1−k}` and the quintic's Hodge numbers 1, 101, 101, 1 |
| §2.1: range of `q` against §C5.8's `0 ≤ q ≤ m` | `bᵢ ∈ {1, …, N−1}`, `N ∣ ∑bᵢ` | `k = ∑bᵢ/N ∈ {1, …, N−1}`, so `q ∈ {0, …, N−2} = {0, …, m}`; `m ≥ 1` needs `N ≥ 3` | inside §C5.8's range |
| §2.1: Jacobian ring of the Fermat form | `F = ∑Xᵢᴺ` | `∂F/∂Xᵢ = N·Xᵢ^{N−1}`; quotient basis: exponents `0 … N−2`, i.e. `bᵢ − 1` with `1 ≤ bᵢ ≤ N−1` | as stated |
| §7.10(2) through LefschetzPencilsAndVanishingCycles §1.13 | `t = ϖ⁻¹`, `t = ϖ⁻²` over `R = O_{F_v}` | `z = 1/t`: `d = v(z) = 1`, resp. `2`; operator `N_∞`, resp. `2N_∞`; both a single Jordan block over `ℚ̄_{l′}`; `v(t) < 0` gives `t ∉ μ_N`, generic point in `U` | hypotheses of §1.13 met: `R` complete hence henselian, `l′` invertible in `R`, `d = −v(t) ≥ 1` |
| §7.10: tameness "because the generic point of the section has residue field `F_v`" | §1.13's definition | tame ramification along `D` in codimension one; residue field at the generic point of `D` is `F_v`, characteristic 0, so every cover is tame there | holds |
| §7.12 new step: gap `> 1` ⇒ `L`-linear idempotent | `𝟙 ⊕ 𝟙` with Frobenius `1`, `p²`; `𝟙 ⊗ L`; Legendre `H¹` | slopes `2, 0`: gap 2, parts `𝓔₁` (slope 2), `𝓔₂` (slope 0), `Hom = 0` both ways, projector commutes with every endomorphism. `𝟙 ⊗ L`: slopes all 0, no gap. Legendre: `1, 0`, gap 1, not `> 1` | consistent with §RD.3.55 and its Checks |
| §7.12: "each summand has all slopes `≥ a_i` or all `≤ a_{i+1}`" | summand with slopes on both sides | underlying slope set has no value strictly between `a_{i+1}` and `a_i`; such a summand has two consecutive slopes `≥ a_i` and `≤ a_{i+1}`, difference `> 1`, against §RD.3.55 | holds |
| headline `exists_ellipticCurve_frobeniusTrace` (cited by the three lines this pull request changes) | `p = 2`, `β = 3` | `9 > 8`: excluded by `β² ≤ 4p` on both sides | README and Lean agree, as in the previous review |

The rows of the previous review for untouched statements stand as in that review, of `e08abbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ComplexComparisonPartII §C5.8 | yes (heading "C5.8 Griffiths's residue description of the Hodge filtration of a hypersurface") | yes: residue of `P·Ω₀/f^{q+1}` in `F^{m−q}H^m_prim`, Jacobian-ring isomorphism, residue induced by logarithmic forms | new citation; the `H`-equivariance is derived in §2.1 from naturality and `g*Ω₀ = (∏ξᵢ)Ω₀` |
| 2.1 | ComplexComparisonPartII §§C5.3, C6.6 | yes | yes: `properPureHodge`; integral Artin comparison | unchanged |
| 2.1 | EtaleCohomologyFoundations §§F.2.1, F.3, F.4.2, F.4.5 | yes | as in the README on `main` | unchanged, existence checked |
| 2.1 | EtaleDualityAndPerverseSheaves §4.3(c); InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | as in the README on `main` | unchanged, existence checked |
| 7.10 | LefschetzPencilsAndVanishingCycles §1.13 | yes | yes: inertia acts by `ρ_∞(t(σ)^d)`, monodromy operator `d·N_∞`; henselian `R`, `ℓ` invertible, finite `L/K` | new citation; used with `L = K` |
| 7.10 | LefschetzPencilsAndVanishingCycles §§0.5, 1.1, 1.6; ArithmeticGaloisRepresentations §2.4; EtaleCohomologyFoundations §F.0.2 | yes | as in the README on `main` | unchanged, existence checked |
| 7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.55 | yes | yes: `aᵢ − a_{i+1} ≤ 1` for indecomposable convergent `F`-isocrystals over `W(k)[1/p]`, `k` perfect; also the form with `L`-action | new citation; a finite field is perfect |
| 7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.1.32 | yes | yes: slope decomposition over algebraically closed `κ`, `Hom(M_s, M_{s′}) = 0` | new citation |
| 7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.33 | yes | yes: abelian category, objects locally free | new citation |
| 7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.34 | yes | yes: fibre functor at a perfect point, into `F`-isocrystals over `W(Ω)[1/p]` | unchanged id, new use (geometric generic point) |
| 7.12 | PadicDifferentialEquationsAndRigidCohomology §§RD.2.3, RD.3.37, RD.3.43, RD.5.8, RD.7.7 | yes | as in the README on `main` | unchanged, existence checked |
| 7.12 | crystalline companions (Abe) | no section in any roadmap | no | C01, inherited from `main` |

- Source locators checked against the text: 8 in the changed passages, all in DK17 (Theorem 1.1.5, p. 3, line 122; Propositions 4.1.1 and 4.1.3, Remarks 4.1.2 and 4.2.2, §4.2.1, Proposition 4.2.3, Corollary 4.2.4, pp. 10–11, lines 505–539; §5.1, p. 11, line 545). Of the seeded sample, only 7.12 falls in the changed passages.
- Cross-roadmap citations resolved: 12 rows above; the consumer lines for this roadmap in LefschetzPencilsAndVanishingCycles and PadicDifferentialEquationsAndRigidCohomology name §7.10 and §7.12.
- Record: `Suggested.lean` unchanged since `e08abbd`; no heading added, removed or retitled; against `main` the folder differs by three README lines only.
- Automatic checks: all passed at this head; the one supplier gap inherited from `main` is C01. Dependency check: `depcheck: 24 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, nine `declaration uses 'sorry'` warnings and nothing else.
- Pull request text: 87 READMEs changed against `main`, as the description says; its sentence that citations naming a single section's object now name that section covers this folder's three lines; nothing in it describes the passages `main` brought in, and nothing needs to.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII; the self-dual Dwork switch and its pencil data (§§1.1, 6.8, 7.8, 7.10, 9.4) are owned here and consumed by PotentialAutomorphyInfrastructurePartII; nothing else shared. The open pull request #5417 changes this folder and merges cleanly with this head; it drops no id cited here.

Source independence: changed passages only; 4 passages compared with 1 source (DK17 §§4.1–4.2 and 5.1 against the new step of §7.12), none shared: the README argues by Krull–Schmidt summands and an `L`-linear idempotent, the source by a central idempotent; largest share Qian (QIAN23/QIAN21); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 9 builds the auxiliary compatible systems for the `p`–`r` switch of Boxer–Calegari–Gee–Newton–Thorne (2023) toward Ramanujan and Sato–Tate for Bianchi modular forms, on the Dwork motives of Qian (2021) and Barnet-Lamb–Geraghty–Harris–Taylor (2011); §9.13 is Deuring–Waterhouse (1969, Theorem 4.1). Rests on the README overview and its sources.

## Not verifiable

- Abe's Theorem 4.4.1 (the companion on a curve): not in the sources held for this roadmap; read only as Drinfeld–Kedlaya §5.1 quotes it. No stated result changed in this review depends on it.

## Source issues

- none

## For the human reviewers

- none
