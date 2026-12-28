# Review of AbelianSchemesAndArithmeticModuli (pull request #9835 at ec8eeec)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `8c4420f`. The new §A4.15 (first étale cohomology of an abelian variety over a separably closed field, with its polarized form and its Galois equivariance) was checked by computation (the direction of the action on `H¹`, the Frobenius eigenvalues of its first Check, the reduction to A4.4 (2)), together with its supplier citation EtaleCohomologyFoundations §F.0.4, duplication on main, in the open pull requests and in the pinned libraries, and the automatic checks: there is no finding, so the folder is accepted. Three small corrections (A4.15 does not mention the overlapping A5.7; the roadmap's lists do not record A4.15; another open pull request also adds an §A4.15) and one format note remain, and nothing is left for a human to decide.

## C01 — A4.15 does not mention A5.7, which already states (1) and (2) under an extra hypothesis

A reader of A4.15 learns only that "A4.4 (2) states (1) over an algebraically closed field without the action" (lines 2399–2400). That reads as if the roadmap had no equivariant form of the comparison. But A5.7 (line 2691) already asserts, "for a polarized abelian variety over a field and `ℓ` prime to the characteristic and to the polarization degree", both `H¹_et(A_{K̄}, ℚ_ℓ) = V_ℓ(A)^*` and `V_ℓ(A) ≅ H¹_et(A_{K̄}, ℚ_ℓ)(1)` with multiplier `χ_ℓ⁻¹`. ArithmeticGaloisRepresentations, MordellLawrenceVenkatesh and ReductiveGroupsPartIII on main consume A5.7 for exactly this.

The two statements do not contradict each other. A4.15 is the general one: it drops the condition `ℓ ∤ deg λ`, which is not needed over `ℚ_ℓ`. For example, take `g = 1` and `λ = [ℓ] ∘ λ_can`: there `ℓ | deg λ = ℓ²`, so A5.7 does not apply but A4.15 does, and NeronModelsAndHeightsPartII §2.8 needs that case. One prose sentence after line 2400, outside the `*Needs:*` line, would let an implementer see that A5.7's first two clauses are a special case. Suggested wording: "A5.7 states (1) and (2) over an algebraic closure of a field for `ℓ` prime to the degree of the polarization; over `ℚ_ℓ` that condition is not needed."

## C02 — The layer's Dependencies, the supplier contracts and the downstream consumers do not record A4.15

A4.15 needs EtaleCohomologyFoundations §F.0.4 (line 2410), but neither of the following names §F.0.4:

- the `### Dependencies` of Layer A4 (lines 2428–2441), which lists §§F.0.1–F.0.3, F.2, F.3 and F.4 of EtaleCohomologyFoundations;
- `### From EtaleCohomologyFoundations` (line 5282).

Also, `## Downstream consumers` (line 4765) does not say that NeronModelsAndHeightsPartII §2.8 uses A4.15. A reader who goes by the layer's Dependencies or by the consumer list therefore misses one supplier section and one consumer. The rule for additions allows a sentence at the end of each of these lists. Suggested additions:

- at the end of the Dependencies paragraph and under `### From EtaleCohomologyFoundations`: "A4.15 uses EtaleCohomologyFoundations §F.0.4 for the invariance of étale cohomology under universal homeomorphisms";
- in `## Downstream consumers`: "**NeronModelsAndHeightsPartII** §2.8 uses the equivariant comparison `Hom(V_ℓ A, ℚ_ℓ) ≅ V_ℓ A(−1)` of A4.15 for its local Euler factors".

WeightsInEtaleCohomology §2.1 already names "A4's equivariant `H¹` comparison" as a prerequisite, so the consumer sentence could name it as well.

## C03 — The id A4.15 is also added, with another subject, by the pull request of CrystalsAndSyntomicWindowsPartII

The head of #9836 adds `### A4.15 The vector extension of a biextension` at the same place in this README. The second to merge renumbers its addition and its citations. The description's shared-folder order merges #9836 first. In that case this section becomes A4.16, and the six citations of §A4.15 in `TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md` (lines 123, 577, 597, 624, 920 and 1131) follow it.

## N01 — In the first Check of A4.15 (line 2414), `α` and `ᾱ` are not introduced

Say that they are the roots of `X² − aX + q`, the eigenvalues of the `q`-power Frobenius of `E` on `V_ℓ E`. The Check uses `αᾱ = q` when it writes `qα⁻¹ = ᾱ`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A4.15 (1) | `g = 0`; `Ω = 𝔽_p(t)^sep`, `g = 1`, `ℓ ≠ p` | `g=0`: `H¹(Spec Ω)=0=Hom(0,ℚ_ℓ)`. `g=1`: `A[ℓ^r](Ω)≅(ℤ/ℓ^r)²`; `H¹` rank 2 via `Ω̄`; limit `Hom(T_ℓ,ℤ_ℓ)` rank 2 | holds | none |
| A4.15 (1), transitions | `r+1 → r` | `[ℓ^{r+1}]` pushed out along `ℓ` is `[ℓ^r]`, so `χ ↦ ψ`, `ψ(ℓx)=χ(x) mod ℓ^r`; limit `Hom_{ℤ_ℓ}(T_ℓA,ℤ_ℓ)` | holds | none |
| A4.15 (2) | `λ = [ℓ]∘λ₀`, `g ≥ 1` | integral pairing `T×T→ℤ_ℓ(1)` has cokernel `(ℤ/ℓ)^{2g}`; after `⊗ℚ_ℓ` perfect, so `Hom(V,ℚ_ℓ)≅V(−1)` without `ℓ∤deg λ` | holds | none |
| A4.15 (3), variance | `σ, τ ∈ Aut(Ω/Ω₀)` | `id×Spec(στ)=(id×Spec τ)(id×Spec σ)`: pull-back is a left action; `χ↦χ∘σ_*⁻¹` left; `χ↦χ∘σ_*` would be right | holds | none |
| A4.15 (3), torsor | translations `t_h`, `φ_σ = id×Spec σ` | `t_g∘φ_σ=φ_σ∘t_{σ_*g}`; `φ_σ^*P ≅ P` acted on through `σ_*`; push-out along `χ` becomes along `χ∘σ_*⁻¹`, as the route says | holds | none |
| A4.15 (3), Frobenius | absolute Frobenius of `A₀×𝔽̄_q` | `F_abs=(F_A×id)(id×Spec φ)` acts trivially, so `(F_A×id)^*=(id×Spec φ⁻¹)^*`: geometric Frobenius pull-back is `F_A^*` | holds | none |
| Check 1 | `y²=x³−x` over `𝔽₃`: `a=0`, `α=i√3` | `σ_*` on `V_ℓ`: `∓i/√3` (abs `3^{−1/2}`); on `ℚ_ℓ(−1)`: `3`; on `V_ℓ(−1)`: `3α⁻¹=−i√3=ᾱ`, `α`; `F_E^*` on `H¹`: `±i√3` | holds | N01 |
| Check 2 | `Ω = 𝔽_p(t)^sep` | `t^{1/p}∉Ω`, so not algebraically closed; `A[ℓ^r]` finite étale of rank `ℓ^{2gr}`, constant over `Ω`: `ℓ^{2gr}` points | holds | none |
| Check 3 | `g = 0` | `A=Spec Ω`: `H¹_et=0` (separably closed); `V_ℓA=0` | holds | none |
| Route, reduction | `Ω̄/Ω` purely inseparable | `Spec Ω̄→Spec Ω` integral, surjective, injective on field points: universal homeomorphism; stable under base change; §F.0.4 transports cohomology | holds | none |
| A4.4 (2), as cited | `k` algebraically closed, `ℓ` invertible | torsor isomorphism, compatible `r+1→r`; agrees with Milne 2022 Thm 15.1(a), p. 27; Rem. 15.5, p. 29 gives separably closed, Galois-equivariant | holds | none |
| A5.7 (touched by C01) | `g=1`, `λ=[ℓ]∘λ_can` | A5.7 excludes this `ℓ` (`ℓ | ℓ² = deg λ`); A4.15 covers it; both agree where both apply | overlap, no contradiction | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | for every universal homeomorphism: étale-site equivalence, transport of sheaves and constants, and of cohomology through SchemeAndStackFoundations §2.1; no finiteness hypotheses |

- Source locators: A4.15 carries none; Milne 2022, Theorem 15.1 and Remarks 15.4–15.5 (pp. 27–29) read against (1) and (3); none of the sampled targets lies in the changed or affected text.
- Library at the pins: Tau Ceti `IsUniversalHomeomorphism.SpecMap_iff` and its base-change instance (`TauCeti/AlgebraicGeometry/Morphisms/UniversalHomeomorphism.lean`); neither pin has étale cohomology of abelian varieties.
- Cross-roadmap citations resolved: 7. These are EtaleCohomologyFoundations §F.0.4 and SchemeAndStackFoundations §§0.23 and 2.1 behind it (main), the citations of §A4.15 from NeronModelsAndHeightsPartII (head), A5.7's consumers on main, and WeightsInEtaleCohomology §2.1.
- Dependency check: `depcheck: 165 roadmaps, 1113 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. `Suggested.lean` is unchanged by the pull request.
- Elaboration: 21 `sorry` warnings, nothing else. `IsRosatiPositive` elaborates without the section binder `[StarModule ℝ E]`, which only widens that predicate, in untouched text.
- Filed text: none found.

Downstream use: NeronModelsAndHeightsPartII §2.8's equivariant `Hom(V, ℚ_ℓ) ≅ V(−1)`, `V = V_ℓ A(K_v^alg)`, 5 clauses: abelian variety over `K_v` → A4.15 (3) with `Ω₀ = K_v`, `Ω = K_v^alg`; `ℓ ≠ p` → "`ℓ` invertible in `Ω`"; polarization over `K` → AbelianSchemesAndArithmeticModuli §§A2.8 (1), A2.5; equivariance for inertia and Frobenius → A4.15 (3), every `σ ∈ Aut(Ω/Ω₀)`; action on `ℚ_ℓ(1)` → A4.15 (3) through roots of unity, EtaleCohomologyFoundations §F.0.3.

Overlap check: read NeronModelsAndSemistableAbelianVarieties (main and the open heads), JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory: nothing shared with A4.15. NeronModelsAndSemistableAbelianVarieties only fixes, in its Conventions item 9, `H¹` as the dual of the Tate module. Also read ArithmeticGaloisRepresentations §6.3, which defines `H¹_ℓ(A) = V_ℓA^∨` with no étale comparison, and WeightsInEtaleCohomology §2.1, which consumes Layer A4's equivariant comparison. The one overlap is A5.7 of this roadmap (C01); owner: this roadmap.

Source independence: changed passages only. Three passages of A4.15 (statement, route, Checks) were compared with 1 source (Milne 2022, Theorem 15.1 and Remarks 15.4–15.5, pp. 27–29): no shared wording. A4.15 carries no locator. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer A4's realizations, to which A4.15 adds Galois-equivariant first étale cohomology, are the `ℓ`-adic inputs to Galois representations and L-functions of abelian varieties (Milne 1986/2022, §§15–16). A4.15 serves the local Euler factors of the function-field Birch–Swinnerton-Dyer statement in NeronModelsAndHeightsPartII §2.8. Rests on the README's Summary and Milne 2022 §15.

Scope: mainstream mathematics — the added A4.15 is J. S. Milne, Abelian Varieties, Theorem 15.1 and Remark 15.5, in Cornell–Silverman (eds.), Arithmetic Geometry, Springer, 1986, pp. 103–150 (venue read in the author's 2022 revision, numbering unchanged); field algebraic geometry; no cited author matches the pull request's author; serves L-functions of abelian varieties.

## Not verifiable

- none

## Source issues

- **Misprint** in Milne 2022 at Remark 15.5, p. 29: the source says the displayed Galois-compatible isomorphism has `Hom(T_l, ℤ_t)`, with coefficient subscript t and no abelian variety on the Tate module; it should be `Hom(T_l A, ℤ_l)`, exterior algebra, mapping to `H*(A_{k^s}, ℤ_l)`; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
