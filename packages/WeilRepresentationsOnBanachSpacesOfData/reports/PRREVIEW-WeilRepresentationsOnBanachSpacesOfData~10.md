# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `3bbfe1e`. I read every changed passage against the statement it names and computed the degenerate cases: the retitled 7.4 and 8.8, the label of 7.4 (c), the sentences of the overview, the layer guide and the introductions to Layers 7 and 8, and the docstring of `Suggested.lean`. I also checked the family's citations of 7.4 and 8.8, the README at the merge base and the description against this head. The new names describe the statements: 7.4 (c) concludes a proportionality with one constant, and 8.8 (a) integrates over the group `R_Y` of 8.1. No statement, id or Lean declaration changed, and the build and the dependency check are clean. Accepted with no finding. There is one small correction (a sentence added to 7.4 gives a name from the formal proof where the Conventions say none occurs) and two format notes, one of them on untouched text. Two facts are left to the human reviewers.

## C01 — The sentence added to 7.4 gives the formal proof's name for (c), but the Conventions say those names occur only on a section's closing line

A reader who trusts the Conventions does not expect a name from the formal proof in the prose. Line 108 says: "The names of [ShortProof] occur only on that line". The *In standard terms* paragraph of 7.4 now says, at line 2036, "[ShortProof] calls (c) the seesaw of periods". That name comes from the declaration `New.Exchange.seesaw_periods` on line 2050, which supports the attribution.

The smallest repair is a clause in line 108, for instance "… occur only on that line and in sentences that say what [ShortProof] calls an object". DivisibilityOfThetaDerivatives has a sentence of this kind at line 71. As an option, `(New.Exchange.seesaw_periods)` could follow the sentence in 7.4. That is how this pull request writes the same kind of sentence in NormsOfThetaLiftsAndExchangeIdentities 7.3 and ThetaLiftChainsAndTheSeesawIdentity 3.20, and it is what the description's "with the declaration that the section already cited" leads a reader to expect.

## N01 — The new 8.8 heading says "over a Bessel group", but for even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi (Jacobi) group

At `s = 2`, `R` is `U(X)` times the Heisenberg radical that fixes `e₀`. The overview, at line 61, says "Bessel or Fourier–Jacobi period", and the Layer 8 introduction, at line 2124, says "Bessel and Fourier–Jacobi groups". A heading "over a Bessel or Fourier–Jacobi group" would agree with both, and so would a clause in 8.1.

## N02 — Untouched text: 10.8 (b), line 3045, uses `m(a)` and `n(0, z)`, which are 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1. This note is carried from the previous reviews and is for a separate pull request.

## Previous findings

The previous review, of the head `11fa869` of another pull request, had no finding (no R-numbered point).

- Its C01 was about the description of that pull request, which has since merged. It does not apply to this pull request's text.
- Its N01 (in 10.8 (b), `ω_V(m(a))` and `ω_V(n(0, z))` are not related to 5.1's `m(a, g₀)`, `n(c, b)`) is not repaired: line 3045 is unchanged. It lies in untouched text that the change does not affect, and is written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 7.4 (c), now titled "proportionality of periods" (lines 2000, 2024) | `J = ∅`; `J = {1}`, `c₁ = 1`; `J = {1}`, `c₁ = 0`; `J = {1, 2}`, `c = (1, 2)` | `∅`: every `p` matched, conclusion vacuous. `c₁ = 1`: (i) and conclusion hold with `β` the sum. `c₁ = 0`: lift sums `0` ⇒ transposed sums `0`. `(1, 2)`: sum₂ = 2·sum₁ passes over | The conclusion puts the vector of transposed sums in `ℂ·c`, which the name describes; no change |
| Layer 7 introduction, line 1869: "passes from lifts to transposed lifts" | direction of (i) and of the conclusion of 7.4 (c) | (i): periods of `L_{S→T}(Ψ)y`; conclusion: periods of `L^t_{T′→S′}(Ψ′)f` | agrees; no change |
| Overview (5), *In standard terms*, lines 85–88 | the constant; the two kernel families; MetaplecticAutomorphicForms §6.15 on main (line 1688) | `β` undetermined (line 2041); (ii) relates `θ^{T′,S′}[Ψ′, p]` and `θ^{S,T}[Ψ, Q]`; §6.15 equates the iterated theta pairings, an equality | agrees; no change |
| 8.8 heading, line 2381, against 8.1 and 8.8 (a) | `s = 1`; `s = 2` | `s = 1`: all grades `0`, `U = 1`, `R = Stab(e₀) = U(X)`. `s = 2`: grades `1, 0, −1`, `U` the Heisenberg radical fixing `e₀`, `R = U ⋊ U(X)` | (a) integrates over `[R_Y]`, as the heading says, in 8.1's terms; for even `s` the literature's name differs (N01) |
| 8.10 (b) (seeded; named by the retitled headline (5)) | `n₂ = ∅`; `n₁ = ∅` | `n₂ = ∅`: the conclusion becomes `Y = 0`, consistent with the stable range (definite rank `n` to split rank `2n`). `n₁ = ∅`: descent to the zero space is `∫_{[U(n)]} Y`, which equals the conclusion | consistent in both cases; statement unchanged |
| 7.4, line 2036: "[ShortProof] calls (c) the seesaw of periods" | the section's declaration list; Conventions, line 108 | line 2050 names `New.Exchange.seesaw_periods` and `New.Exchange.IsSeesawMatched`; line 108 says those names occur only on that line | the attribution is supported but contradicts line 108 (C01) |
| `Suggested.lean` docstring bullet "Periods and unfolding (7.4, 8.8, 8.9, 8.10)" | against overview (5); elaboration | same title and sections; no declaration; `lake env lean` exit 0, no output | agrees |

- Changed passages read: 9 (two headings, the label of 7.4 (c), five sentences, one docstring bullet), each against the statement it names.
- The README as a record: the merge base and the head each have 10 layers and 71 numbered sections, every id kept with its subject. The only retitled sections are 7.4 and 8.8, with the same subject. No statement, hypothesis or formula changed. No Lean declaration removed, added or restated.
- Cross-roadmap citations resolved: 3 on main (MetaplecticAutomorphicForms §6.15, line 1688; SeesawForThetaChains §6.2a, line 99, and §6.3, line 161).
- The family's citations of 7.4 and 8.8 at this head all use the new titles: DeterminantsOfThetaLiftChains lines 926, 1022 and 1392, and ThetaLiftChainsAndTheSeesawIdentity lines 1919–1920. No README in the family quotes a former title. Nothing on main or in any open pull request links to the former anchors. The citation resolver reports no unresolved cross-roadmap citation.
- The description against this head: its table rows for this roadmap, "Fifteen headings" (15 counted), "five `Suggested.lean` files" with docstrings only (5 counted, 8 lines), and the former titles still printed in `umbrellas/GRH-targets.md` (lines 4137, 4147) all agree. Every other changed file is in one of the pull request's own folders of the family or in its index.
- Library declarations opened: none. `Suggested.lean` declares no theorem, and its docstring names each headline as not statable at the pins, so no one-tactic probe applies.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: I read SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs and ThetaLiftsForDefiniteUnitaryGroups (on main; one open pull request revises them), and ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and DivisibilityOfThetaDerivatives on main. The change introduces no object. The unfolding along a flag unipotent radical for general unitary pairs stays with SeesawForThetaChains §6.2a, and 8.8 keeps the route's form. The seesaw identity stays with MetaplecticAutomorphicForms §6.15. Nothing else is shared, and no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. I compared 9 changed passages, each a name or a one-sentence description of a statement of this README, with the passages they name in MetaplecticAutomorphicForms §6.15 and SeesawForThetaChains §§6.2a and 6.3: no wording is shared. I opened no source text. No layer was added, removed or reordered, so I did not compare the arrangement. The largest share of the locators is [ShortProof], whose closing lines end 62 of the 71 sections; the diff does not change it.

Research link: 7.4 and 8.8–8.9 are the route's forms of Kudla's seesaw (1984) and of the unfolding of periods of theta lifts in Wang (2025, Theorem 4.5), Furusawa–Morimoto (2025, §3) and Rallis (1984). Layer 10 identifies the route's objects with the global Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). This rests on the README's Origin lines and References.

## Not verifiable

- [ShortProof], `src/Lib/Weil/Seesaw` (7.4): the sources service has no licence class for the raw GitHub host, and I did not look elsewhere. The attribution on line 2036 rests on the declaration names on line 2050.
- Kudla (1984), Wang (2025) and Furusawa–Morimoto (2025) on the Origin lines of 7.4 and 8.8: those lines are unchanged, and I did not open the texts.
- Seeded targets 1.1, 1.2, 2.3, 3.2, 3.9, 5.2, 5.6, 6.11, 6.14, 8.4, 10.6 and 10.8: they lie in text that the change neither touches nor affects, so they are outside a review of the change. I read 7.4, 8.1 and 8.10 where the change names them.

Automatic checks set aside as false positives: when I reran the checks without the pull request's list of its own folders, they reported fourteen files outside the folder. All fourteen are in the pull request's own roadmap folders of the family or in its index.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References, line 3138), a Lean repository rather than a refereed publication. The family's scope was decided when it merged, and this pull request does not change it.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity. This README names that roadmap at line 10.
