# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. The change adds AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 to the *Needs:* line of 6.12. I checked that this section exists on `main` and gives exactly what 6.12 uses: for a ramified character the local `L`-factor is `1`, so by (P3) of 6.1 the Euler factors of `ν` at `T` are `1`. I also checked the other four supplier citations on that line, the formal-proof locators of 6.12 at the cited commit, and the record (no layer, heading or declaration touched). Accepted, with one small correction (the same *Needs:* line still omits ThetaKernelsForUnitaryDualPairs §3.47b, which the statement cites), no format notes and nothing left for the human reviewers to decide.

## C01 — The *Needs:* line of 6.12 rewritten here still omits ThetaKernelsForUnitaryDualPairs §3.47b, which the statement uses

A reader who takes 6.12's needs from its own line, as the line is meant to be read, does not see one section the statement relies on. The statement fixes "the local matching data at the real places (ThetaKernelsForUnitaryDualPairs §3.47b)" (line 2459). On `main`, §3.47b ("Local matching at real places") is a section of its own, separate from §3.47. The rewritten line (lines 2500–2501) lists only "ThetaKernelsForUnitaryDualPairs §3.47". The build order does not change, because 6.2 and 6.11 list §3.47b and 6.12 needs both. Writing "ThetaKernelsForUnitaryDualPairs §§3.47 and 3.47b" would complete the line in the same way the change completes it for §AL.1.2.3.

## Previous findings

- The previous review of this folder had no finding. Its one small correction asked for locators on three origin citations (Rallis 1982, Weil 1965, Kudla–Rallis 1994). Those origin labels are not part of this pull request and do not appear at this head, so there is nothing here to repair.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.12, "Euler factors of `ν` at `T` are `1`" (new citation AL.1.2.3) | `F_v = ℚ_5`, `v = ww̄` split, `ν_w` of order 4 on `ℤ_5^×` (conductor exponent 1), `ν_{w̄} = ν_w⁻¹` | AL.1.2.3: `L(s, ν_w) = L(s, ν_{w̄}) = 1`, so `L_v(s, ν_v) = 1` and `L^T = L` | holds; AL.1.2.3 covers it |
| same, negative control | `ν_w` unramified and trivial at a place of `T`, `ε₀ = 2`, `q_v = 25` | `L_v(2) = (1 − 1/25)^{−2} = 625/576 ≠ 1`; ruled out by (P3), `ν_v` ramified on `T` | the hypothesis is needed and is stated |
| 6.12, `L`-values finite and nonzero | `p = q = 0`: `2(p + q) + 1 < ε₀` gives `ε₀ ≥ 2`; arguments `ε₀`, `ε₀ + 1` | `Re s ≥ 2 > 1`: absolute convergence; each factor `(1 − x)^{−1}` has `|x| ≤ q_v^{−2}`, so it is nonzero | holds |
| 6.12, degenerate `T = ∅` | the Example: `F = ℚ(√69, √37)`, `E = F(√−3)`, `ε₀ = 4` | `c_T(G)` is the empty product `1`; AL.1.2.3 is not used; the step value is `L(4, ν)` | consistent |
| 6.12, seeded sample: [FormalProof] locators | `WeilTensorModels.lean` at commit `40e56ba`, lines 552–579 | `stepFac`, `StepBeta`, `StepAlpha` in `GlobalTheory.IndefiniteRowSideFullHecke.WeilTensorModels`; `StepBeta`: `L` at `ε₀ + 1`, `eps` exponent `−ε₀`; `StepAlpha`: `L` at `ε₀`, exponent `1 − ε₀` | matches README: `n = −ε₀`, `1 − ε₀`; `L^T(ε₀ + 1)`, `L^T(ε₀)` |
| 6.12 vs formal proof, which places are omitted | `charL X.ν S₀` omits `S₀` only; `T = S₀ ∪ Q`; `Chars.IsGood.ram`: `ν` ramified on `T` | factors at `Q` equal `1` by AL.1.2.3, so `charL X.ν S₀ = L^T` | this is exactly what the new citation supplies |
| 6.12, rescaling of `ν^T(𝔠)` | `k = 1`, `ν_w(ϖ) = i`, `ν_{w̄} = ν_w⁻¹` on `F_v^×` | `ν_w(ϖ)^k ν_{w̄}(ϖ)^{−k} = ν_w(ϖ)^{2k} = −1` | holds |
| 6.12, Check 3 vs ThetaKernelsForUnitaryDualPairs §3.47 | `g₀ = ϖ·1_{a′}` | §3.47: `P′` scales by `ν_w(det g₀)⁻¹|det g₀|^{−N/2} = ν_w(ϖ)^{−a′} q^{a′N/2}`; the Check states the same law | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | yes, on main | yes: the Tate integral converges absolutely on `Re s > 0`, used at exponents `ε₀ ≥ 2` and `ε₀ + 1 ≥ 3` | — |
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, on main | yes: the unramified factor `(1 − ω(ϖ)q^{−s})^{−1}`, the factors of `L^T` at `P` outside `T` | — |
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 (added) | yes, on main | yes: `ω` ramified gives `L(s, ω) = 1` | hypotheses (nonarchimedean, `ω` ramified) hold for `ν_w`, `ν_{w̄}` at `v ∈ T` |
| 6.12 | HermitianFormsAndLattices §4.7 | yes, on main | yes: (a′) multiples by `(ϖ^b, ϖ^{−b}) ∈ E_v^1` at split places; (c) skew-Hermitian forms | — |
| 6.12 | ThetaKernelsForUnitaryDualPairs §3.47 | yes, on main | yes: the scaling of the zeta integral `P′` under `Y₀ ↦ g₀Y₀` (Check 3) | §3.47b is used by the statement but not listed (C01) |

- Source locators checked against the text: 3 ([FormalProof] `StepBeta`, `StepAlpha`, `stepFac` at the cited commit). The README flags no locator as unverified.
- Supplier sections opened on main: AL.1.1.2, AL.1.2.1, AL.1.2.3; HermitianFormsAndLattices §4.7; ThetaKernelsForUnitaryDualPairs §§3.47, 3.47b. The supplier contract "AL.1: Tate's local theory (6.5, 6.12)" and the Layer 6 Dependencies ("AutomorphicLFunctionsAndLocalFactors AL.1") already cover §AL.1.2.3.
- Library declarations opened: none needed (the change cites none; `Suggested.lean` declares nothing).
- Record: 7 layers, as at the merge base; no heading, layer or Lean declaration added, removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 157 edges, 0 problem(s)`.
- `lake env lean` on `Suggested.lean`: exit 0, no messages.
- Files changed outside the folders this pull request names as its own: none. The family index is unchanged.
- The other open pull request that changes this roadmap has the same *Needs:* line for 6.12 at its head; the two do not conflict in this folder.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData and SiegelWeilAndRallisFormulasOnUnitaryGroups. The change adds a citation and no object, so nothing new is shared; ownership stands as on main.

Source independence: changed passages only. 1 passage compared (the *Needs:* line of 6.12, a list of section ids with no prose), so there is no source wording to share. The largest share of locators is [FormalProof], 34 lines of the README, 6.12's three among them. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: The roadmap specialises to definite unitary groups the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996), the Rallis inner product formula (Rallis 1984; Li 1992; Gan–Qiu–Takeda 2014) and the constant-term method of Kudla–Rallis (1994). It is a supplier for the family's theta-chain roadmaps. Based on the README summary and References, and GQT §§1.7, 11.

## Not verifiable

- The proofs of `StepBeta` and `StepAlpha` in [FormalProof]: only the statements were read, and the change does not depend on the proofs.

## Source issues

- none

## For the human reviewers

- none
