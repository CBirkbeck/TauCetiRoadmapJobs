# Review of SeesawForThetaChains (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SeesawForThetaChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. I checked the new citation in the route of 6.2c, ThetaKernelsForUnitaryDualPairs §3.3b (a) with the roles of the two spaces exchanged, and the wider supplier-contract entry against that section as it stands on `main` and at this head. Both are correct, and the entry also covers the use in 6.3; nothing was removed, renumbered or retitled, and `Suggested.lean` is unchanged. Accepted, with no finding. There are three small corrections: two on the description (the order with #3027, which changes the same line, is not stated; the description does not mention the changes to the route and the contract) and one on untouched text in 6.2c. There is also one format note on untouched text. The questions left to the humans are the standing ones of scope and licence about the formal proof.

## C01 — The description does not say which of #6707 and #3027 is rebased on the other, and the two change the same line of this README

The two heads conflict, so whichever merges second has to be rebased. The 6.2c route paragraph is line 119 here and line 142 at the head of #3027. Both pull requests add the same citation of §3.3b to it. #3027 also deletes "*KNOWN* in kind;" from it, and this pull request keeps that phrase. The description says only that #3027 "stays open and is unchanged". A sentence such as "#3027 is rebased on this part once it merges" would settle it.

## C02 — For SeesawForThetaChains, the description lists only the corrected *Needs:* line, but the change also adds the citation to the route of 6.2c and widens a supplier contract

The description reads "*Needs:* lines that omitted a section their route uses: … SeesawForThetaChains 6.2c (§3.3b)". At this head the route of 6.2c also names §3.3b (a), read with the roles exchanged. The ThetaKernelsForUnitaryDualPairs entry under the supplier contracts now adds "and likewise with the roles of `V` and `W` exchanged" and "Used in 6.2c, 6.3". One clause would cover it, for example: "6.2c cites §3.3b in its route and *Needs:* line, and the contract entry for §3.3b records the exchanged form it uses".

## C03 — Untouched text: in 6.2c (README lines 117 and 119) the identification `w ↦ (τ∘w)^*` does not compose, and the similitude factor it needs depends on which map is meant

The text has `τ : L′ → L` and `w ∈ Hom(W₀, L)`, so `τ∘w` is not defined in either order of composition. An implementer has to guess the map, and the stated factor `δ₂/δ₁` holds for only one of the natural guesses. Take the normal form of the Conventions, `B(x, y) = Tr(δ·tr(x^†y))`, and identify `Hom(W₀, L)` with the space `Hom(L, W₀)` of the pair `(U(L), U(W₀))` through the adjoint. Write `c` for the similitude factor, so that `ττ^* = c`. Then:

- `w ↦ τ^{−1}∘w` pulls `B₂` back to `−(δ₂/(cδ₁))·B₁`;
- `w ↦ τ^*∘w = (w^*∘τ)^*` pulls `B₂` back to `−(cδ₂/δ₁)·B₁`.

With `c = δ₂/δ₁`, as stated, only the first gives `−B₁`, which is what the next sentence of 6.2c asserts. The second gives `−(δ₂/δ₁)²·B₁`, which is `−4B₁` when `δ₂ = 2δ₁`. For the chain, `δ₁ = δ₂` and every reading agrees, but 6.2c is stated for general unitary pairs. Writing the map as `w ↦ τ^{−1}∘w` would make the sentence consistent with the stated factor. If the adjoint form is meant, the factor would be `δ₁/δ₂`. This text is on `main` and the change does not affect it; it belongs to a separate pull request.

## N01 — Untouched text: ten *Needs:* lines write this roadmap's own sections as bare numbers right after a supplier's section

Examples are "RowTowerAndRallisIdentities §5.4, 6.6, 6.7, 6.8, 6.10, 6.11" at 6.12 (line 301) and "ThetaChainsOnDefiniteUnitaryGroups §2.2, 6.2" at 6.4 (line 187). The others are at lines 159, 203, 215, 231, 257, 269, 328 and 351. These read as sections of the supplier. A semicolon before the roadmap's own sections would avoid this.

<details><summary>What was checked</summary>

The worker's automatic checks all passed on this head. Their only note is that `Suggested.lean` imports all of Mathlib, which is never a finding. The previous review was of this folder at the head of #3027. It raised no finding and no small correction. Of its three format notes, two (the `*Sources:*` labels and the origin labels) concern text that #3027 adds, which `main` and this head do not have, so they do not apply here. The third, on the *Needs:* lines, still applies to untouched text and is N01 above. Every supplier this roadmap cites comes earlier in the merge order, and no citations form a cycle: the dependency check read 38 roadmaps and 151 citation edges and found no problem. `Suggested.lean` elaborates with no message.

</details>

## Verified sound

| Statement | Instances tried | Values computed (README / supplier) | Result | Change |
|---|---|---|---|---|
| 6.2c route: `ω₀ = ω_{V_A,W₀} ⊗ ω_{L,W₀}` by §3.3b (a), roles exchanged | `dim V_A = a`; `V_A = 0`; `W₀ = 0` | `χ_{V′₀}` restricts to `η^{a+1} = η^a·η`. For `V_A = 0`, the factor on `S(0) = ℂ` is trivial and `χ_{V_A}` restricts to `1`. For `W₀ = 0`, `Hom = 0` and both sides are trivial | agrees | none |
| Contract gloss of §3.3b (a), (b), "likewise … exchanged" | `W″ = 0`; exchanged roles | Supplier: (a) on `U(V)`, (b) on `U(W′)×U(W″)`, "Both hold likewise with the roles of `V` and `W` exchanged" (its line 59). For `W″ = 0`: `η⁰ = 1`, factor `ℂ` | agrees | none |
| 6.3 (a), (b): uses of §3.3b named by "Used in 6.2c, 6.3" | chain: `V_X = X^h ⊥ ⟨z⟩`, `V₀ = X_{m−2} ⊥ ⟨z_m⟩` | Restriction to `U(V_S)` is (a) and to `U(V_T)×U(L″)` is (b). Splitting along `V_A ⊥ L` is (a) exchanged. `χ` restriction: `η^{n_T+1} = η^{n_T}·η` | agrees | none |
| 6.2c statement: identification `w ↦ (τ∘w)^*` and factor `δ₂/δ₁` | `δ₁ = δ₂`; `δ₂ = 2δ₁`; `τ^{−1}∘w` and `τ^*∘w` | `τ∘w` is undefined. Pullback of `B₂`: `−(δ₂/(cδ₁))B₁` or `−(cδ₂/δ₁)B₁`. With `c = δ₂/δ₁`: `−B₁` or `−4B₁` (`δ₂ = 2δ₁`) | ill-typed; consistent only with `τ^{−1}` | C03 (untouched) |
| 6.2c formal-proof condition `⟨ζ,ζ⟩ = ξ₀ξ̄₀⟨ζ′,ζ′⟩`, "a positive rescaling" | `ξ₀ = √−d`; a general trace-zero `ξ₀` | `ξ₀ξ̄₀ = −ξ₀² = d > 0`. At each real place `ξ₀` is purely imaginary, so `ξ₀ξ̄₀ = |ξ₀|² > 0` | agrees | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2c | ThetaKernelsForUnitaryDualPairs §3.3b (a), roles exchanged | yes, on `main` and at this head (the pull request does not change §3.3b) | yes | (a) with `V′₀ = V_A ⊥ L` decomposed and `U(W₀)` acting; the exchanged form is stated in its last paragraph |
| 6.2c | MetaplecticAutomorphicForms §3.3 | yes | yes | unitary dual-pair splittings; unchanged citation on a changed line |
| 6.2c | MetaplecticAutomorphicForms §6.17 | yes | yes | Jacobi group and Schrödinger–Weil representation `(h, g) ↦ ρ_ψ(h)ω_ψ(g)` |
| 6.2c | ThetaKernelsForUnitaryDualPairs §4.4a | yes | yes | global Weil representation; theta functional invariant under rational points |

- Record: no heading, layer or item removed, retitled or renumbered against `2eed295`; `Suggested.lean` unchanged; the Dependencies and the scope already list §3.3b.
- Source locators checked: 0. The change adds no locator, and the seeded sample falls in the changed text only through 6.3's use of §3.3b, which was checked against the supplier.
- Cross-roadmap citations resolved: 4 (the table above). The family on `main` (`c37ec46`) is unchanged since `2eed295`.
- Dependency check: `depcheck: 38 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message. The file declares nothing, and its docstring names the three headlines as not statable, so the `#check` comparison and the one-tactic probe do not apply.
- Outside the folder: the other changed files are all in folders this pull request revises (the family's sub-roadmaps and DiamondsAndVStacks). The family index is unchanged.
- Automatic checks: all passed.

Overlap check: read RowTowerAndRallisIdentities, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality and BesselPoincareSeriesAndGramBounds; nothing shared. The change adds no object and only cites an existing section of an existing supplier. #3027 is the only other open pull request that changes this folder (C01).

Source independence: changed passages only; 2 passages compared (the parenthetical of the 6.2c route and the contract entry for §3.3b). Neither cites a source or carries source prose; what they paraphrase is ThetaKernelsForUnitaryDualPairs §3.3b. Largest share: [FormalProof], 46 of 49 bracketed source citations. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: this is Layer 6 of the chain of theta lifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (Announcement, 2026; FormalProof). Its unfoldings 6.2a–6.2d exchange Bessel and Fourier–Jacobi periods of theta lifts, the periods of Gan–Gross–Prasad (GanGrossPrasadUnitaryGroups §4.1). The line rests on the README's summary, 6.2a–6.2d and References.

## Not verifiable

- The [FormalProof] locators of the seeded targets: not opened. The change alters none of them, and none lies in the changed passages.

## Source issues

- none

## For the human reviewers

- Scope: the README's only sources are [FormalProof], an unrefereed Lean development announced on 20 November 2026, and that announcement (README, References). No published work is cited.
- Licence: the family index (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`, line 16) records that the formal proof was published without a licence. This README cites its file paths and declaration names only.
