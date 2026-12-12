# Review of YangMillsConnectionsAndCaloricGauge (pull request #5317 at 9a0f7e4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 145 lines changed since `0ef49f3`, with the pull request's title and description read against this head. The five supplier gaps on PDE are closed by citations that resolve and state what is used (GeneralEllipticBoundaryProblems §8.2, FunctionSpacesOnDomainsAndBoundaries §3.1, HardyAndRellichInequalitiesInSeveralVariables §1.1, PDE §§7.1–7.2, Tau Ceti's `TauCeti.MemWkp`), and the new unit-ball div–curl estimate of §4.3 is correct as stated, with a route that goes through. Accepted with no finding; one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The `Suggested.lean` docstring says the pins have only closed subgroups of `GL_N(ℂ)` for a general structure group, but the pinned Tau Ceti declares the triple of §1.1

Item (b) of the module docstring (lines 32–38 of `Suggested.lean`, edited in this change) says "The pins have closed subgroups of `GL_N(ℂ)` and their Lie algebras […], but a general-`G` statement here would rebuild Layer 1 and §7.1 as definitions." A reader concludes that Layer 1 has no carrier in the library. At the pin, `TauCeti/Analysis/PDE/YangMills/StructureGroup/Basic.lean` declares `TauCeti.CompactMatrixStructureGroup` (a closed subgroup of `U(n)` with a symmetric, positive definite, `Ad`-invariant form on its Lie algebra: the triple of §1.1), with `ofTraceForm`, `restrict`, `prod` and the isometry `Ad`, which are §1.1's bullets; and `TauCeti/Analysis/PDE/YangMills/GaugeIdentities.lean` declares `TauCeti.gaugeAction`, `TauCeti.connectionCurvature_gaugeAction` and `TauCeti.connectionCurvature_bianchi`, which are identities of §1.3. The README names none of them; this change added an *In Tau Ceti:* line to §1.6 only.

The smallest change: in item (b), say that the pins have the triple (`TauCeti.CompactMatrixStructureGroup`) and the smooth gauge identities, and that what the headlines still lack is the norm of forms, the characteristic number and the weak Yang–Mills equation for a general `G`; and give §1.1 and §1.3 an *In Tau Ceti:* line as §1.6 now has. The headlines the docstring lists as needing (b) alone (§6.3, §7.5, §7.7) would be worth reading again against that carrier.

## N01 — Untouched text: about 140 README lines and two `Suggested.lean` docstrings cite sources by line numbers of a text extraction

For example "OhTataru-TopClass Theorem 3.11, lines 1358–1395" in §4.1. The theorem, equation and section numbers are what a reader can use; the line ranges would be dropped.

## Previous findings

The previous report (of `0ef49f3`) had no finding (no R-numbered point). Its small corrections and notes:

- C01 (five PDE gaps declared) — repaired: no gap token or contract remains in the folder; "*Needs:* GeneralEllipticBoundaryProblems §8.2; FunctionSpacesOnDomainsAndBoundaries §3.1; PDE §1.4 and §1.6; 2.3, 2.4, 3.1; 4.3."
- C02 (§1.6 and the pinned `lieBracketNorm`) — repaired: "*In Tau Ceti:* `QuadraticMap.lieBracketNorm`, `QuadraticMap.exists_sqrt_apply_lie_eq_lieBracketNorm`, …"; the docstring now says "`γ₀` is Tau Ceti's `QuadraticMap.lieBracketNorm` of that form".
- N01 (line-number locators) — not repaired, untouched text: N01 above.
- N02 (LieGroups §5.5 added under one id by several pull requests) — repaired: the section this pull request adds is now §5.6; no id it adds is added by another open pull request.

The repairs introduced no new problem; C01 above is about a docstring sentence the repair edited without bringing it up to the pin.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3, new: `‖a‖_{W^{1,p}(B₁)} ≤ C(‖∂^ℓa_ℓ‖_p + ‖da‖_p)` for `x^ℓa_ℓ = 0` on `∂B₁` | `a = dx₁` (no normal condition); `a = (−x₂, x₁)`, `d = 2` | `dx₁`: `da = 0`, `div = 0`, `a ≠ 0`, but `x·a = x₁ ≠ 0` on `∂B₁`: excluded. Rotation field: `x·a = 0`, `da = 2`, `div = 0`: bound holds | hypothesis needed and present | none |
| §4.3 route: inversion `ι(x) = x/|x|²` | boundary value; conformal factor | `dι = |x|^{−2}(I − 2xxᵀ/|x|²)`; on `∂B₁`, `ι*a = a − 2ν(ν·a) = a`. `ι*g = |x|^{−4}g`, so `δ(ι*a) = |x|^{−4}(δa)∘ι + (d−2)⟨d(−2 log|x|), ι*a⟩`: zero-order remainder, `0` at `d = 2` | as README says | none |
| §4.3 route: compactness step | limit `a` with `da = 0`, `div a = 0`, `ν·a = 0` | `a` harmonic, `a = ∇φ`, `Δφ = 0`, `∂_νφ = 0`; §8.2's kernel is the constants, so `a = 0`, against `‖a‖_{L^p} > 0` | closes | none |
| §4.1: Neumann problem `Δu = f`, `∂_νu = ν·w`, `∫f = ∫ν·w` | sign against §8.2's `(−Δu, ∂_νu)`, `∫f′ + ∫h = 0` | `f′ = −f`, `h = ν·w`: `−∫f + ∫ν·w = 0` ✓; `u = x₁`: `f = 0`, `w = e₁`, `∫_{∂B₁} ν₁ = 0` ✓ | consistent | none |
| §§5.2, 5.3, 6.1: Hardy from §1.1, `s = 0`, `p = d/2` | `d = 3, 4` | constant `p/(d − p)`: `1.5/1.5 = 1`, `2/2 = 1`; `1 ≤ p < n + s` is `d/2 < d` ✓ | constant `1` as stated | none |
| §4.3 Check: PDE §7.1's blocks at `|ξ| = 2` | `χ(D)`, `ψ(2^{1−j}D)` against `ψ(2^{−j}D)` | `χ(ξ) = 0`, `j = 1`: `ψ(ξ) = χ(ξ/2) − χ(ξ) = 1`; telescoping sum `χ(2^{−J}ξ) → 1`. With `ψ(2^{−j}·)`, `j ≥ 1`: `ψ(ξ/2) = χ(ξ/4) − χ(ξ/2) = 0` | total `1` against `0` | none |
| §2.1: `W^{k,p}(X; V)` is `TauCeti.MemWkp` / `TauCeti.sobolevGraph` | `k = 0`, `k = 1` | `sobolevGraph … 0` is `Lᵖ` (`sobolevGraph_zero`), order `k+1` is `WeakDerivStep` over the highest field (`SobolevGraphStage.next`) | as README says | none |
| §1.6 *In Tau Ceti:* line | the six names against bullets 1 and 3 | attained, ratio supremum, `c^{−1/2}` scaling, zero iff abelian, product is `max`: each statement read at the pin | match | none |

The rows for the untouched statements stand as in the previous review, of `0ef49f3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.1, Needs | GeneralEllipticBoundaryProblems §8.2 | yes, on `main` | yes: bounded connected `C^{1,1}` domain, `1 < p < ∞`, kernel the constants, range `∫f + ∫h = 0` for `−Δ`, `∂_ν` | bound through the open mapping theorem, as §4.1 says |
| §4.1, Needs | FunctionSpacesOnDomainsAndBoundaries §3.1 | yes, on `main` | yes: trace `W^{1,p}(Ω) → W^{1−1/p,p}(∂Ω)` bounded and onto, `1 < p < ∞` | applied to `x·w` |
| §4.3, Needs | GeneralEllipticBoundaryProblems §8.2 | yes | yes: Neumann kernel in `W^{2,p}` is the constants | compactness step |
| §4.3, Needs | PDE §1.6 (Rellich); §7.1–7.2 | yes, on `main` | yes: Rellich on bounded Lipschitz domains for `1 ≤ p ≤ ∞`; §7.1 has `P_0 = χ(D)`, `P_j = ψ(2^{1−j}D)`, `Σ P_j = I`; §7.2 builds `B^s_{p,q}` on them | PDE unchanged by this pull request |
| §§5.2, 5.3, 6.1, Needs | HardyAndRellichInequalitiesInSeveralVariables §1.1 | yes, on `main` | yes: `p ≥ 1`, `p < n + s`, compact support, values in a normed space, operator-norm gradient | extension to `Ẇ^{1,d/2}` by density (Conventions) and Fatou |
| Layers 4, 5, 6, Dependencies | the same sections | yes | yes | as above |

- Source locators checked: 1 in OhTataru-TopClass, Theorem 3.11 with its proof (lines 1358–1395); the seeded sample's §1.6 and §4.1 fall in changed passages, §1.6's source sentence is unchanged.
- Library declarations opened at the pin: 6 in `TauCeti/Algebra/Lie/BracketNorm.lean`; `TauCeti.MemWkp`, `TauCeti.sobolevGraph`, `TauCeti.memWkp_iff_existsUnique_sobolevGraph_value_eq` in `TauCeti/Analysis/Sobolev/GraphStep/Iterated.lean`; `TauCeti.hasWeakFDerivOn_iff_coordinates` in `TauCeti/Analysis/Sobolev/WeakDeriv/Coordinates.lean`; `TauCeti.CompactMatrixStructureGroup` in `TauCeti/Analysis/PDE/YangMills/StructureGroup/Basic.lean`.
- Cross-roadmap citations resolved: 5 sections in 4 roadmaps, all on `main`; GeometricWaveEquations §11.1 still speaks of the two ball estimates as contracted from PDE, as the description says.
- Automatic checks: every check passed; no gap token or contract wording remains in the folder; no file outside the pull request's own folders differs from `main`.
- Dependency check: `depcheck: 37 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 140 and 153); no declaration changed, only the docstring.
- Pull request text against the head: 5 gaps closed with the owners the table names; three suppliers added and named; no heading, layer or declaration removed (10 layers at the merge base, all kept); 7 READMEs changed; title's count `6 + 5 = 11`. No sentence contradicted, nothing a reader must know unstated.

Overlap check: read GeometricWaveEquations, PDE and IncompressibleFluids on `main`; nothing shared. The unit-ball div–curl estimate is stated by no roadmap and is owned by §4.3 here; the `L^p` Neumann problem is GeneralEllipticBoundaryProblems §8.2's, Hardy's inequality HardyAndRellichInequalitiesInSeveralVariables §1.1's, the vector-valued Sobolev classes Tau Ceti's. The other pull request that touches this folder, #5417, merges cleanly and the description gives the order.

Source independence: changed passages only; 4 changed passages compared with 1 source (OhTataru-TopClass Theorem 3.11 and its proof), none shared beyond notation; the §4.3 route is the roadmap's own and has no source; largest share OhTataru-TopClass, 56 of 150 source citations; no layer added, removed or reordered, so contents not compared again.

Research link: the headline targets are the gauge-theoretic inputs of Oh and Tataru's proof (2017) of the threshold conjecture for the energy-critical hyperbolic Yang–Mills equation: topological classes, the energy gap and `E_GS = 16π²/γ₀²`, the Dichotomy and Threshold Theorems for the heat flow, the caloric manifold. Rests on the README Summary and OhTataru-TopClass Theorem 1.32.

## Not verifiable

- Uhlenbeck-LpCurvature Theorem 1.3, cited beside Theorem 3.11 in §4.1: settled as uncertified, text not read; OhTataru-TopClass cites it for the existence claim.
- Whether the headlines that need only item (b) are statable against `TauCeti.CompactMatrixStructureGroup` with a few definitions: not attempted in an incremental re-review (C01).

## Source issues

- none

## For the human reviewers

- none
