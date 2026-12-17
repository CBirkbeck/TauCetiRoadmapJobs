# Review of SeesawForThetaChains (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SeesawForThetaChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. I checked the citation added to the route and the *Needs:* line of 6.2c (ThetaKernelsForUnitaryDualPairs §3.3b (a), with the roles of the two spaces exchanged) and the widened supplier-contract entry against that section on `main` and at this head, the use of the same section in 6.3, and the statement of 6.2c that the changed route serves. All are correct; nothing is removed, renumbered or retitled, and `Suggested.lean` is unchanged. Accepted, with no finding and no small correction; one format note on untouched text. The questions left to the humans are the standing ones of scope and licence about the formal proof.

## N01 — Untouched text: ten *Needs:* lines write this roadmap's own sections as bare numbers right after a supplier's section

For example "RowTowerAndRallisIdentities §5.4, 6.6, 6.7, 6.8, 6.10, 6.11" at 6.12 (line 301) and "ThetaChainsOnDefiniteUnitaryGroups §2.2, 6.2" at 6.4 (line 187) read as sections of the supplier. A semicolon before the roadmap's own sections would avoid it. This text is on `main` and the change does not touch it; it is for a separate pull request.

<details><summary>What was checked</summary>

The worker's automatic checks all passed on this head; their only note is that `Suggested.lean` imports all of Mathlib, which is never a finding. The previous review of this head raised no finding. Its remark that the identification `w ↦ (τ∘w)^*` of 6.2c does not compose is not repeated: with `w ∈ Hom(W₀, L′)` the composite `τ∘w` lies in `Hom(W₀, L)` and its adjoint in `Hom(L, W₀)`, the space of the pair `(U(L), U(W₀))`, and the stated factor `δ₂/δ₁` then gives exactly the sign the text asserts (the row of the table below); the formal proof's `Link.κ` composes in that order. The description names the 6.2c correction, and its merge-order paragraph states the rule for the other open pull request that changes this folder (whichever merges second is rebased on the first). The dependency check reports no upward citation and no cycle. `Suggested.lean` elaborates with no message.

</details>

## Verified sound

| Statement | Instances tried | Values computed (README / supplier) | Result | Change |
|---|---|---|---|---|
| 6.2c route: `ω₀ = ω_{V_A,W₀} ⊗ ω_{L,W₀}` by §3.3b (a), roles exchanged | `dim V_A = a`; `V_A = 0`; `W₀ = 0` | Character of `V′₀` restricts to `η^{a+1} = η^a·η`, product of the two. `V_A = 0`: factor `S(0) = ℂ`, `η⁰ = 1`. `W₀ = 0`: both sides trivial | agrees | none |
| Contract entry for §3.3b (a), (b), "likewise … exchanged", "Used in 6.2c, 6.3" | (a), (b); exchanged roles | Supplier: (a) restriction to `U(V)`; (b) to `U(W′)×U(W″)`; "Both hold likewise with the roles of `V` and `W` exchanged". 6.3 uses (a), (b) and (a) exchanged | agrees | none |
| 6.3 (a): `ω_{V_S,V_T} ⊗ ω_{V_S,L″} = ω_{V_S,V_T⊕L″}` on `U(V_T)×U(L″)` | chain: `V_X = X^h ⊥ ⟨z⟩`, `dim V_T = n_T` | `η^{n_T+1} = η^{n_T}·η` for (a); (b) with the same `χ_{V_S}` on both factors | agrees | none |
| 6.2c: identification `w ↦ (τ∘w)^*`, factor `c = δ₂/δ₁`, form negated | `w ∈ Hom(W₀, L′)`; `c = 1`, `δ₁ = δ₂`; `c = −1` | With `s = w₂w₁^* ∈ E`: `B₁(Tw₁, Tw₂) = Tr(δ₁cs) = Tr(δ₂s)`; `B₂(w₁, w₂) = Tr(δ₂s̄) = −Tr(δ₂s)`. `c = −1`: `+B₂`, centre by `ψ_F²` | agrees (`B₁∘T = −B₂`) | none |
| 6.2c: formal-proof condition `⟨ζ,ζ⟩ = ξ₀ξ̄₀⟨ζ′,ζ′⟩`, "a positive rescaling" | `ξ₀ = √−d`; general trace-zero `ξ₀` | `ξ₀ξ̄₀ = −ξ₀² = d > 0`; at every real place `ξ₀ξ̄₀ = |ξ₀|² > 0`. `Link.norm` reads `xi0 * star xi0` | agrees | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2c | ThetaKernelsForUnitaryDualPairs §3.3b (a), roles exchanged | yes, on `main` and at this head (§3.3b is not changed by this pull request) | yes | (a), "the other member decomposed", with the closing sentence on exchanged roles: `V′₀ = V_A ⊥ L` decomposed, `U(W₀)` acting |
| 6.2c | ThetaKernelsForUnitaryDualPairs §4.4a | yes | yes | global Weil representation; theta functional invariant under rational points |
| 6.2c | MetaplecticAutomorphicForms §3.3 | yes | yes | unitary dual-pair splittings |
| 6.2c | MetaplecticAutomorphicForms §6.17 | yes | yes | Jacobi group `H(W)⋊Mp(W)`, Schrödinger–Weil representation `(h,g) ↦ ρ_ψ(h)ω_ψ(g)` |

- Record: no heading, layer or item removed, retitled or renumbered against `2eed295`; `Suggested.lean` unchanged; the folder, ThetaKernelsForUnitaryDualPairs §3.3b and MetaplecticAutomorphicForms are the same on `main` now as at the merge base.
- Source locators checked: 3, those on the changed line of 6.2c ([FormalProof]: `GlobalTheory.Unf.LinkLaw` in `IsQuasiFam.lean`; `GlobalTheory.T.bessel_level_step_fourierJacobi_period_link` in its file, of type `∀ D : D7, LinkLaw D`; `Link` in `IsThetaFam.lean` with fields `τ`, `map : τζ′ = −ζ`, `norm`), read in a copy at a later commit than the one the README cites.
- Cross-roadmap citations resolved: 4 (the table above).
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message. The file declares nothing (its docstring names the headlines as not statable), so the `#check` comparison and the one-tactic probe have nothing to act on.
- Outside the folder: every other changed file lies in a folder this pull request revises (the family's sub-roadmaps and DiamondsAndVStacks); the family index is unchanged.
- Automatic checks: all passed.

Overlap check: read RowTowerAndRallisIdentities, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality, BesselPoincareSeriesAndGramBounds; nothing shared. The change adds no object; it cites an existing section of an existing supplier, which the scope paragraph already lists as not owned here.

Source independence: changed passages only; 2 passages compared with 1 source (the parenthetical of the 6.2c route and the contract entry for §3.3b, beside [FormalProof] `IsThetaFam.lean` and ThetaKernelsForUnitaryDualPairs §3.3b), none shared; largest share [FormalProof], nearly all of the README's bracketed source citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 of the chain of theta lifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (Announcement, 2026; FormalProof); 6.2a–6.2d exchange Bessel and Fourier–Jacobi periods of theta lifts, the periods of GanGrossPrasadUnitaryGroups §4.1. Rests on the README's summary, 6.2a–6.2d and References.

## Not verifiable

- The [FormalProof] locators of the seeded targets other than 6.2c: not opened; the change alters none of them and none lies in the changed or affected passages.
- The [FormalProof] files at the exact commit the README cites: read at a later commit only.

## Source issues

- none

## For the human reviewers

- Scope: the README's only sources are [FormalProof], an unrefereed Lean development announced on 20 November 2026, and that announcement (README, References). No published work is cited.
- Licence: the family index (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`) records that the formal proof was published without a licence; this README cites its file paths and declaration names only.
