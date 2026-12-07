# Review of SpidersAndWebs (pull request #4036 at 4e90ca2)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (fullness of the type `BCD` functors stated in the Summary for every `so_n`) is repaired, and so are its three small corrections and its format note; the repairs were recomputed and introduce no new problem. There are no findings, no small corrections and no format notes. Two facts are left for the human reviewers, as before.

## Previous findings

- R01 — repaired: the Summary now reads "full for `sp_n` and for `so_n` with `n` odd (for `n` even after adding one intertwiner)", which is Sartori–Tubbenhauer's Theorem B with their Remark 1.2 and agrees with §9.3.
- C01 — repaired: "multiplies the right dimension of `Δ(λ)` (formed with the pivotal isomorphism) by `χ(λ)` and the left dimension (formed with its inverse) by `χ(λ)⁻¹`, which agree when `χ(λ) = ±1`"; §3.1 follows it.
- C02 — repaired: at `n = 1` the category is `Rep_(q²)(SL₂)` "with the root `s = q` of `q²` for its braiding … (`s = −q` gives another braiding)".
- C03 — repaired: §9.2 defines `Web_D` and `Web_C` "both over `ℚ(v)[z^(±1)]`", and the Conventions say "type `BD` and type `C` webs over `ℂ(q)[z^(±1)]`".
- N01 — repaired: the `*Needs:*` line of Layer 8 now lists QuantumGroupsAtRootsOfUnity 10.2 and, "for the Checks only, §7.1 and TemperleyLieb §3.1".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, twist by `χ` (and its use in §3.1) | `SL₃`, `χ(ω₁) = ζ` of order 3; `SL₂`, `χ_ST` | right dimension `ζ[3]`, left `ζ⁻¹[3]`, unequal; `SL₂`: both `−[2]`. Library: `rightDim` uses the evaluation with `pivotalIsoApp.hom`, `leftDim` the coevaluation with `.inv` | true, names agree with the pin | none |
| Conventions, indicator of self-dual `L(λ)` | `λ = −w₀λ` | `2λ = λ − w₀λ ∈ Q`, so `χ(λ)² = 1` | true | none |
| Layer 8, `n = 1`, root `s` | `Δ(ω) ⊗ Δ(ω)` highest weight vector | supplier at parameter `q²`: `L = 2`, `s² = q²`, factor `s^(2(ω,ω)) = s`; form `(ε₁,ε₁) = 1`: `q^((ε₁,ε₁)) = q`; so `s = q`; `s = −q` gives `−q` | true | none |
| Layer 8, `n ≥ 2`, `L = 1` | `C_n`, `X = ℤⁿ`, `(εᵢ,εⱼ) = δᵢⱼ` | `(X, X) ⊆ ℤ`, short roots `εᵢ − εⱼ` of square length `2`; supplier Conventions: `L = 1` for `C_n`, `s^L = q` | true | none |
| §9.2, ground ring of `Web_C` | Sartori–Tubbenhauer Definitions 3.2, 4.1, §1D | both defined as `ℂ(q)[z^(±1)]`-linear; §9.3 specializes `z` for both | true | none |
| Summary bullet 5 with §9.3 | `n` odd; `n` even | Theorem B: full in types `B`, `C`; Remark 1.2: `End_(O_n)(V^⊗k) = End_(SO_n)(V^⊗k)` for all `k` if `n` odd, iff `n ≥ 2k + 1` if `n` even | true | none |

The rows for the untouched statements stand as in the previous review, of `9da3048`.

- Source locators read in the text (arXiv versions): Sartori–Tubbenhauer Theorem B, Remark 1.2, §1D, Definitions 3.2 and 4.1 (SartoriTubbenhauer lines 225–228, 260–267, 280, 737, 1353); Bodish–Elias–Rose–Tatham Theorem 1.4, Propositions 2.5, 2.6 (lines 87, 377–378, 393); Cautis–Kamnitzer–Morrison Theorem 3.2.1 (line 576). Of the seeded sample, 3.1 and 9.3 fall in or are cited by the changed passages; both are supported.
- Library declarations opened at the pin: `TauCeti.rightDim`, `TauCeti.leftDim`, `TauCeti.rightTrace`, `TauCeti.leftTrace` (`CategoryTheory/Monoidal/Pivotal/Trace.lean`), `TauCeti.pivotalExactPairing_evaluation`, `TauCeti.pivotalExactPairing_coevaluation` (`CategoryTheory/Monoidal/Pivotal/Basic.lean`), `TauCeti.PivotalCategory.instMulAction` (`CategoryTheory/Monoidal/Pivotal/Torsor.lean`, precomposition).
- Cross-roadmap citations resolved for the changed passages: QuantumGroupsAtRootsOfUnity Conventions (`L`, `s^L = q`), 1.1, 2.2, 2.3, 3.2, 10.2 at its open head; TemperleyLieb §3.1 on main; §7.1 of this README. The supplier contract lists 10.2 and TemperleyLieb §3.1.
- Dependency check: `depcheck: 53 roadmaps, 236 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Elaboration: `Suggested.lean` (unchanged since `9da3048`) elaborates against the pins, `sorry` the only warning (four theorems); no `set_option`; imports `Mathlib` and two `TauCeti` modules.
- Automatic checks on this head: all passed.
- Pull request text: the title and description agree with the head (a new roadmap; the open supplier QuantumGroupsAtRootsOfUnity is named); the change since `9da3048` alters nothing they describe.

Overlap check: read TemperleyLieb (main and its open revision), QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, EquivariantGlNLinkHomology, TensorProductAlgebrasAndKnotHomology, Foams, QuantumGroups in the previous review; the change adds no object, and the owners stand: the `n = 2` comparison with tilting modules, QuantumGroupsAtRootsOfUnity 10.2–10.7 (cited); categorified skew Howe duality, TwoKacMoodyAlgebras (named, not a supplier); the raw web syntax, Foams 0.9 (cited); the `SL_n` spiders for `n ≥ 3`, this roadmap.

Source independence: changed passages only; 5 passages compared with 2 sources (Sartori–Tubbenhauer, Bodish–Elias–Rose–Tatham), none shared beyond standard names; largest share Elias, about 25 of 105 source citations, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again (independent there).

Research link: Layers 2–5 are Cautis–Kamnitzer–Morrison's presentation theorem and skew Howe duality (2014) and Elias's light ladder basis (2015); Layers 6–9 are Tubbenhauer–Vaz–Wedrich (2017), Kuperberg (1996) with Sikora–Westbury (2007), Bodish–Elias–Rose–Tatham (2021) and Sartori–Tubbenhauer (2019). Rests on the README's Summary and References and on the texts read.

## Not verifiable

- Doty 2003, Theorem 4.2; Berenstein–Zwicknagl, Propositions 2.28 and 2.33; Andersen–Stroppel–Tubbenhauer; Robert–Wagner, Theorem 3.30: not opened at their locators (untouched by this change).
- Numbering in the published versions was not compared: the arXiv versions were read.
- That Bodish–Elias–Rose–Tatham's braiding at `n = 1` is the one with `s = q` was computed from their form `(ε₁, ε₁) = 1` and the supplier's formula, not read as a statement of theirs.

## Source issues

- none

## For the human reviewers

- Scope: the integral presentation theorem of Layer 3 rests on Elias, arXiv:1510.06840, for which the README gives no journal reference; the source calls its proof of Theorem 2.58 a sketch quoting standard facts (README References, Elias entry).
- Licence: the README gives no journal reference for Bodish–Elias–Rose–Tatham, arXiv:2103.14997; both texts were read on arXiv.
