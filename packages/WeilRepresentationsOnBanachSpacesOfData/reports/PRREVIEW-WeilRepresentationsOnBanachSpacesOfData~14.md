# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 97 changed lines since `c5393aa`. I checked every changed passage against the sections it cites. That covers the new proof route of 3.9 through AutomorphicLFunctionsAndLocalFactors §AL.1.3.4, the derivation of 9.3 (a) from ThetaKernelsForUnitaryDualPairs §3.21a, the reading of splitting characters in 3.1, the paragraph on the proof of 7.2 in 3.4, and the new Origin of 7.4. The computations hold, including the segment exponents and `q^{k/2}c/α = q^k/β` in 9.3 and the integrability that the 3.4 paragraph relies on. Accepted with no finding, one small correction (a missing qualifier in a sentence of 3.4) and two format notes on untouched text for a separate pull request; one fact on scope is noted for the human reviewers.

## C01 — The new sentence in 3.4 says clauses 3 and 4 of 7.2 quantify over every theta kernel on `𝒮(V)`; clause 3 quantifies only over those whose real points act through `ω_∞`

A reader who takes the sentence at its word would think a half-edge must satisfy a condition for every theta kernel on the space of data, which is stronger than what 7.2 defines. The last sentence of the new paragraph in 3.4 (line 647) reads "conditions on every `f ∈ 𝒮(V)` and every theta kernel on `𝒮(V)`". Clause 3 of 7.2 (line 1951) says instead "every theta kernel (6.4) on `𝒮(V)` whose real points act on real insertions through `ω_∞`", and clause 4 refers back to "such kernels". The point of the sentence (the clauses are not limited to data of the finite part) is right. It would be accurate as "…on every `f ∈ 𝒮(V)` and every theta kernel on `𝒮(V)` whose real points act on real insertions through `ω_∞`, not only on the data of the finite part."

## N01 — Untouched text: the heading of 8.8 (line 2419) says "over a Bessel group"; the overview (line 61) and the Layer 8 introduction (line 2162) say "Bessel or Fourier–Jacobi"

This is carried from the previous reviews. For even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi group. A heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3108, writes `m(a)` and `n(0, z)` for 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

This is carried from the previous reviews. Saying so once would help a reader coming from 5.1.

## Previous findings

The previous review (of the earlier pull request, at `ff95b0a`) had no finding.

- C01 was about that pull request's description. That pull request has since merged into `main` (it is in the merge base), so nothing here repairs it and nothing needs to.
- N01 is not repaired. It is untouched text and is carried as N01.
- N02 is not repaired. It is untouched text and is carried as N02.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 3.9, *Proof route* | `F = ℚ₃`, `η` quadratic, `t = 3⁻¹`, `ψ_R(x) = e^{2πix/3}` | route: `𝔤·3^{−1/2}`; direct: `(1/3)(ζ − ζ²) = i/√3`, so `𝔤 = i`, `|γ|² = 1/3 = 1/#R` | holds |
| 3.9, boundary cases | `t ∈ O`; `t ∈ ϖ⁻²O^×`; empty product; a factor with residue field `𝔽₂` | `0` (nontrivial `η_i`); `0`; `γ = 1`, `#R = 1`; primitivity unsatisfiable (no nontrivial `η_i`) | holds; no false instance |
| 3.9 against §AL.1.3.4 | `ν = 0`, `c = 1`, conductor convention of §AL.1.3.1 | §AL.1.3.4: `f̂ᵒ(x) = 𝔤q^{−1/2}ω(ϖx)1_{O^×}(ϖx)`, `|𝔤| = 1`; route's formula identical; `ω_i(ϖ_i) = 1` makes `ω_i` unitary as required | agrees |
| 9.3 (a), new derivation | `n = m = 1`, `k = 0` | `ω(1,ϖ)φ₀ = a(ϖ)q^{1/2}1_{ϖO}`, `ω(ϖ,1)φ₀ = b(ϖ)q^{1/2}1_{ϖO}`; ratio `c = a(ϖ)/b(ϖ)`, as derived | holds |
| 9.3 (a) | `n = 0`, `m = k` | `T_j f = [k, j]_q α^j f`; `P^T(X/α)f = (X; q)_k f`; segment of §3.21a gives `(αX; q)_k` | holds; matches §3.21a Check `n = 0` |
| 9.3, exponents | general `n`, `k` | `(m−1)/2 + (k−1)/2 − i = n/2 + k − 1 − i`; `q^{k/2}c/α = q^{(k−n)/2}/b_m(ϖ) = q^k/β` | holds |
| 9.3, transpose and moduli | `Ψ(u′⁻¹xu)`, `φ(y) = Ψ(ᵗy)` | gives `φ(g⁻¹yᵗh⁻¹)` at `g = ᵗu⁻¹`, `h = u′`; `L²`-unitarity factor `|det g|^{−m/2}|det h|^{−n/2}` equals 6.3 (a)'s | holds |
| 9.3, Satake inputs | `t_{r,j}`, SR.4.3 | `q^{j(j−1)/2}·q^{j(r−j)/2} = q^{j(r−1)/2}`, so `Sat(𝒫_r(X)) = ∏(1 − q^{(r−1)/2}z_iX)`; `t_{r,j}^∨ = ϖ⁻¹·t_{r,r−j}` | holds |
| 3.1, *In standard terms* | idele of `E⁺` equal to `−1` at one real place; a norm `yȳ`; the converse | `υ = −1 = η`; `υ(yȳ) = 1 = η`; `χ(xx̄) = η(N x) = 1` gives `χ(x̄) = χ(x)⁻¹` | holds; IdelicReciprocity §7.2 (b) states it |
| 3.4, new paragraph (headline (4), 7.2) | `n = n′ = 1`; general | exponent `a = n·n′`; gap `500(n+n′)³` (HolomorphicDiscreteSeries §8.6) gives `A + 1 ≥ n·n′`, so `e_λ‖x‖^a` integrable (§5.4 (c)) | holds |
| 3.4, Schwartz topology sentence | `M_N` bound of 2.3 (a) | `|Δ_∞(u)|(1+‖u‖)^N M_N(e)M_N(Φ) ≲ ‖x‖^{a+N}`; integrability only for `C ≤ A + 1` | as stated (a sufficient condition, not claimed to fail) |
| 3.4, last sentence | clause 3 of 7.2 | 7.2: kernels "whose real points act … through `ω_∞`"; 3.4: "every theta kernel" | qualifier missing: C01 |
| 7.4, Origin | MetaplecticAutomorphicForms §6.15; SeesawForThetaChains §6.3 | §6.15 equates iterated theta pairings; §6.3 is totally definite spaces with a line summand | citations accurate |
| 6.10 (seeded) | `F = E_w`, `π` the projection, `A = {w}` | `π(x) ∈ O_w` iff `e_Ax ∈ Ô`; `F` is 3.9's finite product of local fields | consistent |
| 9.1 (b), 9.2 (a) (seeded, cited by 9.3) | `T_{w̄,j}` through `g = ᵗu⁻¹` | `u⁻¹ ∈ D_j` iff `g ∈ D_j` (transpose-stable); cosets `uK ↦ gK`; so `T_{w̄,j} = t_{n,j}` | holds |
| 1.2 (a), 2.3 (a), 10.2 (a), (e) (seeded, cited by 3.4) | completeness; moment of `ω_ε(u)v`; density and properness | `M` Banach; moment bound as cited; 10.2 (e) needs `n` nonempty, 7.2 assumes `n, n′` nonempty | support the sentences |
| Conventions, *Proof route:* label | occurrences in the README | one *Proof route:* (3.9); nine *Route:* (Layer 10) | consistent |

The rows of the previous reviews for untouched statements stand.

- Changed passages: 9 places in the README (overview, Conventions, 3.1, 3.4, 3.9, 6.10, 7.4, 9.3, the list of results taken from other roadmaps); `Suggested.lean` is unchanged. No heading or layer was removed, retitled or added, and no Lean declaration changed.
- Cross-roadmap citations resolved: 14 on main or at this head (AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.4; MetaplecticAutomorphicForms §§3.3, 3.18, 6.15; ThetaKernelsForUnitaryDualPairs §§3.21a, 4.4a; SmoothRepresentationsOfLocalGroups §SR.4.3; EndoscopicTransferAndUnitaryTraceComparison §§11.2–11.3, as §3.18 cites them; SeesawForThetaChains §6.3; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b); HolomorphicDiscreteSeriesOfUnitaryGroups §§5.4 (c), 8.6). The open revisions of those suppliers keep every cited heading.
- Internal citations of the new text checked: 1.2 (a), 2.3 (a), 2.4 (b), 5.4 (a), 6.1, 6.3 (a), 6.4 (a), (b), 7.2, 9.1 (b), 9.2 (a), 10.2 (a), (e), 10.4 (a).
- Consumers of the changed sections cite unchanged statements: SiegelWeilAndRallisFormulasOnUnitaryGroups (3.9, twice; 9.3), CompositeThetaLiftsAndShortForms and DeterminantsOfThetaLiftChains (9.3).
- Library declarations opened: none. `Suggested.lean` declares nothing, and its docstring names each headline as not statable at the pins, so there was no one-tactic probe and no `#check` comparison to run.
- Dependency check: `depcheck: 50 roadmaps, 242 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The automatic checks on this head all passed. My own run of the gate gave zero on every check except the folder-boundary check (set aside below).
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: read ThetaKernelsForUnitaryDualPairs (ownership paragraph, §§3.21a, 4.4a), SeesawForThetaChains §6.3, MetaplecticAutomorphicForms, AutomorphicLFunctionsAndLocalFactors (Layer AL.1); ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups, DeterminantsOfThetaLiftChains and ThetaLiftsForDefiniteUnitaryGroups as in previous reviews. Shared objects: the local Gauss sum, owned by AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 and now cited by 3.9; the split unramified correspondence, owned by ThetaKernelsForUnitaryDualPairs §3.21a, with 9.3 keeping its operator identity on the space of data (an item on main) and comparing without depending; the seesaw identity, owned by MetaplecticAutomorphicForms §6.15 and cited by 7.4. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. I compared 5 passages (3.1, 3.4, 3.9 route, 7.4 Origin, 9.3 derivation) with the supplier sections they paraphrase; none follows their wording. No new external source locator was added. The largest share of locators is [ShortProof] (its closing lines), unchanged. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: 9.3 is the split case of the unramified theta correspondence (Rallis 1982; Mínguez 2008, Théorème 1). 3.9 is Tate's local Gauss sum (Tate 1950, §2.5). Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). This rests on the README's Origin lines and References.

## Not verifiable

- The seeded targets 1.3, 3.6, 5.1, 5.2, 5.7, 8.4, 8.8 and 10.1 lie in untouched text that the change does not affect, so they are outside this review.
- Tate (1950), §2.5 (Origin of 3.9, a locator kept from `main`) and Kudla (1984) (Origin of 7.4, unchanged): not re-read. No legal copy was found in earlier rounds, and the locators did not change.

Automatic checks set aside as false positives: the folder-boundary check, when run by hand on this folder alone, listed the 34 files of the family's other folders and of its index. The pull request names those files as its own, and the automatic checks on this head passed.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication. The family's scope was decided when it merged, and this pull request does not change it.
