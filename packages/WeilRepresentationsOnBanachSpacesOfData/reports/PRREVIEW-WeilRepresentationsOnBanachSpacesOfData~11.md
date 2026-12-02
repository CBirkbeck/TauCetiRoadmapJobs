# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3415 at cd6473b)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `3bbfe1e`. I read every changed passage against the statement it names and computed the degenerate cases: the retitled 7.4 and 8.8, the label of 7.4 (c), the sentences of the overview, the layer guide, the introductions to Layers 7 and 8, and the docstring of `Suggested.lean`; I also checked the family's citations of 7.4 and 8.8, the README at the merge base and the description against this head. The folder is the same as at the head the previous review read, and nothing in it makes a stated result false: no statement, id or Lean declaration changed, and the build and the dependency check are clean. Accepted with no finding; one small correction (a sentence of 7.4 gives a name from the formal proof where the Conventions say none occurs) and two format notes, one on untouched text, none blocking. Two facts are left to the human reviewers.

## C01 — The sentence added to 7.4 gives the formal proof's name for (c), but the Conventions say those names occur only on a section's closing line

A reader who trusts the Conventions does not expect a name of the formal proof in the prose. Line 108 says "The names of [ShortProof] occur only on that line"; the *In standard terms* paragraph of 7.4 now says, at line 2036, "[ShortProof] calls (c) the seesaw of periods". The attribution itself is supported: the closing line of 7.4 names `New.Exchange.seesaw_periods` (line 2050).

The smallest repair is a clause in line 108, for instance "… occur only on that line and in sentences that say what [ShortProof] calls an object". As an option, `(New.Exchange.seesaw_periods)` could follow the sentence in 7.4: the same pull request writes it that way in NormsOfThetaLiftsAndExchangeIdentities 7.3 (line 1747) and ThetaLiftChainsAndTheSeesawIdentity 3.20 (line 1784), and the description's "with the declaration that the section already cited" leads a reader to expect it here.

## N01 — The new 8.8 heading says "over a Bessel group"; for even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi (Jacobi) group

The heading is correct in the roadmap's own terms (8.1 defines `R` as "the Bessel group"). At `s = 2`, however, `R` is the stabiliser of the isotropic vector `e₀`, a Heisenberg group extended by `U(X)`. The overview (line 61) says "Bessel or Fourier–Jacobi period" and the Layer 8 introduction (line 2124) "Bessel and Fourier–Jacobi groups"; a heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3045, uses `m(a)` and `n(0, z)`, which are 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1 (line 1030). Carried from the previous reviews; for a separate pull request.

## Previous findings

The previous review, of the head `06d5fff` of this pull request, had no finding. The folder has not changed since that head.

- Its C01 (line 2036 against line 108) is not repaired: both lines are unchanged. Raised again above as C01.
- Its N01 (the 8.8 heading) is not repaired: line 2381 is unchanged. Raised again as N01.
- Its N02 (10.8 (b), untouched text) is unchanged and stays a remark for a separate pull request (N02).

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 7.4 (c), titled "proportionality of periods" (seeded; lines 2000, 2024–2033) | `J = ∅`; `J = {1}`, `c₁ = 0`; `J = {1}`, `c₁ = 1`; `J = {1, 2}`, `c = (1, 2)` | `∅`: conclusion vacuous. `c₁ = 0`: (i) gives lift sums `0`, conclusion `0 = β·0`. `c₁ = 1`: `β` is the sum. `(1, 2)`: vector of sums in `ℂ·(1, 2)` on both sides | conclusion is a proportionality with one `β`, as the name says; no change |
| Layer 7 introduction, line 1869: "passes from lifts to transposed lifts" | direction of (i) and of the conclusion of 7.4 (c) | (i): periods of `L_{S→T}(Ψ)y`; conclusion: periods of `L^t_{T′→S′}(Ψ′)f` | agrees |
| Overview (5) and its *In standard terms* sentence, lines 60, 85–88 | the constant; the two kernel families; MetaplecticAutomorphicForms §6.15 on main (heading at line 1688) | `β` undetermined (line 2041); (ii) relates `θ^{T′,S′}[Ψ′, p]` to `θ^{S,T}[Ψ, Q]`, two kernels; §6.15 is an equality for one kernel | agrees |
| 8.8 heading, line 2381, against 8.1 and 8.8 (a) (seeded) | `s = 1`; `s = 2` | `s = 1`: one string vector of norm `−N`, grade `0`, `U = 1`, `R = Stab(e₀) = U(X)`. `s = 2`: grades `1, −1`, column `e₀` fixed, `R = Heis ⋊ U(X)` | (a) integrates over `[R_Y]`, the roadmap's Bessel group; literature's name differs for even `s` (N01) |
| 8.10 (b) (seeded; named by headline (5)) | `n₂ = ∅`; `n₁ = ∅` | `n₂ = ∅`: conclusion `Y = 0`, with descents to split rank `2n` (stable range). `n₁ = ∅`: `Hom = 0`, hypothesis is `∫_{[U(n)]} Y = 0`, equal to the conclusion | consistent; statement unchanged |
| 7.4, line 2036: "[ShortProof] calls (c) the seesaw of periods" | the section's closing line; Conventions line 108 | line 2050 names `New.Exchange.seesaw_periods`, `New.Exchange.IsSeesawMatched`; line 108 allows names on the closing line only | supported, but against line 108 (C01) |
| `Suggested.lean` docstring bullet "Periods and unfolding (7.4, 8.8, 8.9, 8.10)" | against overview (5); elaboration | same title and sections; no declaration; elaboration exit 0, no output | agrees |

- Changed passages read: 9 (two headings, the label of 7.4 (c), five sentences, one docstring bullet), each against the statement it names.
- The README as a record: 86 headings at the merge base and 86 at the head; the only differences are the titles of 7.4 and 8.8, same ids and subjects. No statement, hypothesis or formula changed; no Lean declaration removed, added or restated.
- Cross-roadmap citations resolved on main: 3 (MetaplecticAutomorphicForms §6.15, line 1688; SeesawForThetaChains §6.2a, line 99, and §6.3, line 161).
- The family's citations of 7.4 and 8.8 at this head use the new names (DeterminantsOfThetaLiftChains lines 1379, 1382, 1392; ThetaLiftChainsAndTheSeesawIdentity lines 1908, 1919). No README at this head or on main quotes a former title or links to a former anchor; only the generated `umbrellas/GRH-targets.md` (lines 4137, 4147) prints the former titles, as the description says.
- The description against this head: its two table rows for this roadmap agree with the diff; "Fifteen section headings" (15 added heading lines counted in the family); every changed file lies in the family's folders or its index.
- Library declarations opened: none. `Suggested.lean` declares no theorem, and its docstring names each headline as not statable at the pins, so no one-tactic probe applies.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: read SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups (on main; one open pull request revises them), ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and DivisibilityOfThetaDerivatives; the change introduces no object. The unfolding along a flag unipotent radical for general unitary pairs stays with SeesawForThetaChains §6.2a (8.8 keeps the route's form and says so), and the seesaw identity with MetaplecticAutomorphicForms §6.15. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 9 changed passages (each a name or a one-sentence description of a statement of this README) compared with the passages they name in MetaplecticAutomorphicForms §6.15 and SeesawForThetaChains §§6.2a, 6.3, none shared; no source text could be opened; largest share [ShortProof], whose closing lines end the sections, unchanged by the diff; arrangement not compared (no layer added, removed or reordered).

Research link: 7.4 and 8.8–8.9 are the route's forms of Kudla's seesaw (1984) and of the unfolding of periods of theta lifts in Wang (2025, Theorem 4.5), Furusawa–Morimoto (2025, §3) and Rallis (1984); Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). Rests on the README's Origin lines and References.

## Not verifiable

- Wang (2025), Theorem 4.5 (Origin line of 8.8): the sources service resolves it only to the publisher's paywalled page (and its arXiv search failed); cited by its locator, text not read. The line is unchanged by this pull request.
- Kudla (1984), pp. 244–268 (Origin line of 7.4): the sources service found no legal copy; not read. The line is unchanged.
- Furusawa–Morimoto (2025), §3 (8.8): not opened; the line is unchanged.
- [ShortProof], `src/Lib/Weil/Seesaw` (7.4): not opened; the attribution on line 2036 rests on the declaration names on line 2050.
- Seeded targets 1.2, 3.2, 3.4, 5.7, 6.7, 6.9, 6.10, 6.12, 6.15, 7.3, 10.1 and 10.3: in text the change neither touches nor affects, so outside a review of the change. 7.4, 8.8 and 8.10 were read where the change names them.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References, line 3138), a Lean repository rather than a refereed publication. The family's scope was decided when it merged; this pull request does not change it.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity; this README names that roadmap at line 10.
