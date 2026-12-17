# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. The change adds AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 to the *Needs:* line of 6.12; I checked that the section is on `main` and states what 6.12 uses (a ramified character has local `L`-factor `1`, so the Euler factors of `ν` at `T` are `1`), re-resolved the four other supplier citations of that line, and read the three formal-proof statements 6.12 cites at the cited commit. Accepted, with one small correction (the line still omits ThetaKernelsForUnitaryDualPairs §3.47b, which the statement cites), no format note, and nothing left for a human to decide.

## C01 — The *Needs:* line of 6.12 still omits ThetaKernelsForUnitaryDualPairs §3.47b, which the statement cites

A reader who takes the needs of 6.12 from its own line misses one section the statement relies on. The statement fixes "the local matching data at the real places (ThetaKernelsForUnitaryDualPairs §3.47b)" (line 2459), and §3.47b, "Local matching at real places", is a section of its own in that roadmap, separate from §3.47. The rewritten line (lines 2500–2501) ends "ThetaKernelsForUnitaryDualPairs §3.47". The build order is unaffected, since 6.11, which the line lists, already needs §3.47b. Writing "ThetaKernelsForUnitaryDualPairs §§3.47 and 3.47b" would complete the line as the change completes it for §AL.1.2.3.

## Previous findings

- The previous review, of this same head, had no finding. Its one small correction is C01 above; the head has not changed, so it stands as it was.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.12, "the Euler factors of `ν` at `T` are `1`" (the new citation) | `F_v = ℚ_7`, `v = ww̄`, `ν_w` of order 3 on `ℤ_7^×`, `ν_{w̄} = ν_w⁻¹` | §AL.1.2.3: `L(s, ν_w) = L(s, ν_{w̄}) = 1`; product `1`, so omitting `T` or only part of it gives the same `L`-value | holds |
| same, negative control | `ν_w` unramified with `ν_w(ϖ) = 1` at `v ∈ T`, `ε₀ = 2`, `q_v = 7` | §AL.1.2.1: `L_v(2) = (1 − 1/49)^{−2} = 2401/2304 ≠ 1`; excluded since `ν_v` is ramified on `T` | hypothesis needed and stated |
| 6.12, `L`-values finite and nonzero | `p = q = 0`: `1 < ε₀`, so `ε₀ ≥ 2`; arguments `ε₀`, `ε₀ + 1` | `Re s ≥ 2 > 1`; each factor `(1 − x)^{−1}`, `|x| ≤ q_v^{−2} ≤ 1/4`, lies within `[4/5, 4/3]` in modulus | holds |
| 6.12, `T = ∅` | the Example with `ε₀ = 4` | `c_T(G)` is the empty product `1`; §AL.1.2.3 unused; first step gives `C·ν(𝔟𝔠)·L(4, ν)·c(G₁)` | consistent |
| 6.12 against [FormalProof] `StepBeta`, `StepAlpha`, `stepFac` | `WeilTensorModels.lean` at commit `40e56ba` | `StepBeta`: `charL` at `(a−b−2)/2 + 1`, `eps` exponent `−(a−b−2)/2`; `StepAlpha`: `charL` at `(b+2−a′)/2`, exponent `1 − (b+2−a′)/2` | matches `ε₀ + 1`, `n = −ε₀`; `ε₀`, `n = 1 − ε₀` |
| 6.12, which places `L^T` omits | `charL X.ν X.S₀` omits `S₀`; `Chars.T = S₀ ∪ Q`; `Chars.IsGood.ram`: `ν` not unramified above `T` | the factors at `Q` are `1` by §AL.1.2.3, so the value omitting `S₀` equals `L^T` | this is the use the new citation covers |
| 6.12, rescaling of `ν^T(𝔠)` | `k = 1`, `ν_w(ϖ) = i`, `ν_{w̄} = ν_w⁻¹` | `ν_w(ϖ)ν_{w̄}(ϖ)^{−1} = i·i = −1 = ν_w(ϖ)²` | holds |
| 6.12, third Check against ThetaKernelsForUnitaryDualPairs §3.47 | `g₀ = ϖ·1_{a′}` | §3.47: factor `ν_w(det g₀)⁻¹|det g₀|^{−N/2} = ν_w(ϖ)^{−a′}q^{a′N/2}`; the Check states the same law | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | yes, on main | yes: `z(s, ω; f)` converges absolutely on `Re s > 0`; used at `ε₀ ≥ 2`, `ε₀ + 1 ≥ 3` | — |
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, on main | yes: `L(s, ω) = (1 − ω(ϖ)q^{−s})^{−1}` for `ω` unramified, the factors of `L^T` at `P` outside `T` | — |
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 (added) | yes, on main | yes: `F` nonarchimedean, `ω` ramified gives `L(s, ω) = 1` | covers `ν_w`, `ν_{w̄}` at `v ∈ T`, either characteristic |
| 6.12 | HermitianFormsAndLattices §4.7 | yes, on main | yes: (a′) unimodular lattices at split places, (c) skew-Hermitian forms | — |
| 6.12 | ThetaKernelsForUnitaryDualPairs §3.47 | yes, on main and at this head (unchanged there) | yes: the scaling of `P′` under `Y₀ ↦ g₀Y₀` | §3.47b is cited by the statement and not listed (C01) |

- Source locators checked against the text: 3 ([FormalProof] `stepFac`, `StepBeta`, `StepAlpha` in `GlobalTheory.IndefiniteRowSideFullHecke.WeilTensorModels` at the cited commit). The README flags no locator as unverified; none of the seeded sample's targets lies in the changed or affected text.
- Supplier sections opened: §§AL.1.1.2, AL.1.2.1, AL.1.2.3; HermitianFormsAndLattices §4.7; ThetaKernelsForUnitaryDualPairs §§3.47, 3.47b. The supplier contract "AL.1: Tate's local theory (6.5, 6.12)" and the Layer 6 Dependencies already cover §AL.1.2.3.
- Library declarations opened: none (the change cites none; `Suggested.lean` declares nothing, its docstring naming each headline as not statable).
- Record: 7 layers at the merge base and at the head; no heading, layer or Lean declaration added, removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 150 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: exit 0, no message.
- The pull request's text: its bullet "ThetaLiftsForDefiniteUnitaryGroups 6.12 (§AL.1.2.3)" and "No section is added, renumbered or relabelled" agree with the head; no file outside the folders the pull request names as its own changes.
- The other open pull request that changes this roadmap has the same *Needs:* line for 6.12 at its head; the two heads merge without conflict in this folder.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups; nothing shared (the change adds a citation and no object).

Source independence: changed passages only; 1 passage compared (the *Needs:* line of 6.12, a list of section ids) with 1 source ([FormalProof]), none shared; largest share [FormalProof], 34 locator lines; contents not compared, as no layer is added, removed or reordered.

Research link: The roadmap develops, for definite unitary groups, the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and the Rallis inner product formula (Rallis 1984; Gan–Qiu–Takeda 2014), supplying the family's theta-chain roadmaps toward Alpöge's formal proof (2026). Rests on the README's Summary and References.

## Not verifiable

- The proofs of `StepBeta` and `StepAlpha` in [FormalProof]: only the statements were read; the change does not depend on the proofs.

## Source issues

- none

## For the human reviewers

- none
