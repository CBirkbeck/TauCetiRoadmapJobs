# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 97 changed lines since `c5393aa`. The folder has not changed since the previous review, but sibling folders of the family have, so I re-read every changed passage against the sections it cites as they are now: the proof route of 3.9 through AutomorphicLFunctionsAndLocalFactors §AL.1.3.4, the derivation of 9.3 (a) from ThetaKernelsForUnitaryDualPairs §3.21a, the reading of splitting characters in 3.1 against IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b) at this head, the paragraph on 7.2 in 3.4, and the Origin of 7.4. The computations hold. Accepted with no finding, one small correction (the missing qualifier in 3.4, carried from the previous review) and two format notes on untouched text for a separate pull request; one fact on scope is noted for the human reviewers.

## C01 — The new sentence in 3.4 says clauses 3 and 4 of 7.2 quantify over every theta kernel on `𝒮(V)`; clause 3 quantifies only over those whose real points act through `ω_∞`

A reader who takes the sentence at its word would think a half-edge must satisfy a condition for every theta kernel on the space of data, which is more than 7.2 defines. The last sentence of the new paragraph in 3.4 (line 647) reads "conditions on every `f ∈ 𝒮(V)` and every theta kernel on `𝒮(V)`". Clause 3 of 7.2 (line 1951) says "every theta kernel (6.4) on `𝒮(V)` whose real points act on real insertions through `ω_∞`", and clause 4 refers to "such kernels". The point of the sentence (the clauses are not limited to data of the finite part) is right. It would be accurate as "…on every `f ∈ 𝒮(V)` and every theta kernel on `𝒮(V)` whose real points act on real insertions through `ω_∞`, not only on the data of the finite part."

## N01 — Untouched text: the heading of 8.8 (line 2419) says "over a Bessel group"; the overview and the Layer 8 introduction say "Bessel or Fourier–Jacobi"

For even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi group. A heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3108, writes `m(a)` and `n(0, z)` for 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1.

## Previous findings

The previous review (at `8ccf5b3`) had no finding.

- C01 (the qualifier in 3.4) is not repaired: the sentence at line 647 is unchanged, "every `f ∈ 𝒮(V)` and every theta kernel on `𝒮(V)`". Carried as C01.
- N01 and N02 are not repaired; both are untouched text and are carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 3.9, *Proof route* | `F = ℚ₃`, `η` quadratic, `t = 3⁻¹`, `ψ_R(x) = e^{2πix/3}` | route: `𝔤·3^{−1/2}`, `|γ|² = 1/3`; direct: `(1/3)(ζ − ζ²) = i/√3`, modulus squared `1/3 = 1/#R` | holds |
| 3.9, boundary cases | empty product; a factor with residue field `𝔽₂`; `t ∈ O` | `γ = 1 = 1/#R`; primitivity fails (`η(1) = 1`, `η(0) = 0`), so vacuous; sum of nontrivial `η_i` is `0` | no false instance |
| 3.9 against §AL.1.3.4 | `ν = 0`, `c = 1` | §AL.1.3.4: `f̂ᵒ(x) = 𝔤q^{−1/2}·conj(fᵒ(ϖx))` = `𝔤q^{−1/2}ω(ϖx)1_{O^×}(ϖx)` for unitary `ω`; route identical; both characteristics covered | agrees |
| 9.3 (a), derivation, exponents | general `n`, `k`, `m = n + k` | `(m−1)/2 + (k−1)/2 − i = n/2 + k − 1 − i`; `(n−1)/2 + k/2 = (m−1)/2`; `q^{k/2}c/α = q^{(k−n)/2}/b_m(ϖ) = q^k/β` | holds |
| 9.3 (a), `n = 0` | `m = k`, `c` irrelevant | §3.21a (iii): segment alone, `∏_{i<k}(1 − a(ϖ)q^{k−1−i}X) = (αX; q)_k` with `α = a(ϖ)` | holds; matches §3.21a Check `n = 0` |
| 9.3, Satake input | `t_{r,j}`, §SR.4.3 | `q^{j(j−1)/2}·q^{j(r−j)/2} = q^{j(r−1)/2}`, so `Sat(𝒫_r(X)) = ∏(1 − q^{(r−1)/2}z_iX)` | holds |
| 9.3, inversion | §3.21a (ii), (iii) | `Sat(ξ(T))(β) = Sat(T)(cβ⁻¹, segment)`; `^∨` inverts again, giving `cz_i` with no inverse, as the derivation writes | holds |
| 3.1, *In standard terms* | idele of `E⁺` with finite part a unit; a norm `xx̄`; the converse | `υ = 1` on `Ô^×` (unramified), `z/|z|` at `Φ`; `υ(xx̄) = η(N x) = 1` gives `υ(x̄) = υ(x)⁻¹` | holds; §7.2 (b) at this head states the restriction |
| 3.4, new paragraph | 2.4 (b), HolomorphicDiscreteSeries §5.4 (c), §8.6 | `‖π(h)‖ ≤ c‖h‖^{|R×C|}`; `e_λ‖g‖^C` integrable for `C ≤ A + 1`; gap `500(n + n′)³` | as stated |
| 3.4, Schwartz-topology sentence | 2.3 (a) | `M_N(ω_ε(u)v) ≤ |Δ_∞(u)|(1 + ‖u‖)^N M_N(e)M_N(v)`: exponent grows with `N`, integrability bound does not | as stated (sufficient condition, not claimed to fail) |
| 3.4, last sentence | clause 3 of 7.2 | 7.2: kernels "whose real points act … through `ω_∞`"; 3.4: "every theta kernel" | qualifier missing: C01 |
| 3.4, density and properness | 10.2 (a), (e); 10.4 (a) | dense image; proper for `n` nonempty (7.2 assumes `n`, `n′` nonempty); `M_N` define the topology of `S(𝒳)` | support the sentences |
| 7.4, Origin | MetaplecticAutomorphicForms §6.15; SeesawForThetaChains §6.3 | §6.15 equates iterated theta pairings; §6.3 is totally definite spaces with a line summand | citations accurate |
| 6.10 (seeded) | `F = E_w`, `π` the projection, `A = {w}` | `π(x) ∈ O_w` iff `e_Ax ∈ Ô`; `F` a finite product of local fields as in 3.9 | consistent |
| 9.1 (b), 2.4 (b) (seeded, cited by the change) | as cited in 9.3 and 3.4 | sums over subspaces of residue spaces; norm bound `‖h‖^{|R×C|}` | support the citing sentences |

The rows of the previous reviews for untouched statements stand.

- Changed passages: 9 places in the README (overview, Conventions, 3.1, 3.4, 3.9, 6.10, 7.4, 9.3, the list of results taken from other roadmaps); `Suggested.lean` is unchanged. No heading or layer was removed, retitled or added.
- Cross-roadmap citations resolved on main or at this head: 14 (AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.4; MetaplecticAutomorphicForms §§3.3, 3.18, 6.15; ThetaKernelsForUnitaryDualPairs §§3.21a, 4.4a; SmoothRepresentationsOfLocalGroups §SR.4.3; SeesawForThetaChains §6.3; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b); HolomorphicDiscreteSeriesOfUnitaryGroups §§5.4 (c), 8.6; EndoscopicTransferAndUnitaryTraceComparison as §3.18 cites it). IdelicReciprocity changed since the previous review; its §7.2 did not.
- Internal citations of the new text checked: 1.2 (a), 2.3 (a), 2.4 (b), 6.4 (a), (b), 7.2, 9.1 (b), 10.2 (a), (e), 10.4 (a).
- Consumers of the changed sections (SiegelWeilAndRallisFormulasOnUnitaryGroups for 3.9, 6.10, 9.3; DeterminantsOfThetaLiftChains and CompositeThetaLiftsAndShortForms for 9.3) cite statements the change leaves as they were.
- Library declarations opened: none. `Suggested.lean` declares nothing (its docstring names each headline as not statable at the pins), so there was no one-tactic probe and no `#check` comparison to run.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new supplier of 3.9, AutomorphicLFunctionsAndLocalFactors, is on main.
- The automatic checks on this head all passed. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.
- The pull request's text: its table names 3.9 with AutomorphicLFunctionsAndLocalFactors as the new supplier, which is the only new `*Needs:*` edge of this folder; no section, statement or declaration is removed, as it says.

Overlap check: read ThetaKernelsForUnitaryDualPairs (§§3.21a, 4.4a), SeesawForThetaChains §6.3, MetaplecticAutomorphicForms (§§3.3, 6.15), AutomorphicLFunctionsAndLocalFactors (§§AL.1.3.1, AL.1.3.4); ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups, DeterminantsOfThetaLiftChains and ThetaLiftsForDefiniteUnitaryGroups as in previous reviews. Shared objects: the local Gauss sum, owned by AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 and cited by 3.9; the split unramified correspondence, owned by ThetaKernelsForUnitaryDualPairs §3.21a, with 9.3 keeping its operator identity on the space of data (an item on main) and comparing without depending; the seesaw identity, owned by MetaplecticAutomorphicForms §6.15 and cited by 7.4. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 5 passages (3.1, 3.4, the route of 3.9, the Origin of 7.4, the derivation of 9.3) compared with the 5 supplier sections they paraphrase; none follows their wording. No external source locator was added. The largest share of locators is [ShortProof] (the closing lines of the sections), unchanged. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: 9.3 is the split case of the unramified theta correspondence (Rallis 1982; Mínguez 2008, Théorème 1); 3.9 is Tate's local Gauss sum (Tate 1950, §2.5); Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). Rests on the README's Origin lines and References.

## Not verifiable

- The seeded targets 2.2, 3.2, 4.2, 6.7, 6.12, 6.14, 7.3, 8.2, 8.9 and 10.6 lie in untouched text that the change does not affect, so they are outside this review.
- Tate (1950), §2.5 (Origin of 3.9), Kudla (1984) (Origin of 7.4) and Rallis (1982), Mínguez (2008) (Origin of 9.3): locators kept from `main`, not re-read; no legal copy was found in earlier rounds.

Automatic checks set aside as false positives: the folder-boundary check, when run by hand on this folder alone, lists the 34 files of the family's other folders and of its index. The pull request names those files as its own, and the automatic checks on this head passed.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication. The family's scope was decided when it merged, and this pull request does not change it.
