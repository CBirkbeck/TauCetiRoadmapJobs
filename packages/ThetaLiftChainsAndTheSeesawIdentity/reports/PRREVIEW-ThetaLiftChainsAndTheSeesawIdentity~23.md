# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #10930 at 5dd7dc3)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `17c6c1f`. Possibly out of scope: the headline 3.20 rests only on an unrefereed Lean repository, which no maintainers' decision names; a maintainer has already put this pull request in scope. Accepted with no finding. The corrected level character `ψ_N(c) = ψ₀(−c/N)` is the one the source's Lean file defines, and it is the one the Heisenberg commutator of the supplier produces. Statements 2.11 (a)–(c) hold for either character, since the pinned Tau Ceti proves them for an arbitrary function `ψ`. The record's `editorial` kind for the other 51 sections is right, because none of them uses the level character. There are one small correction and three format notes, all on untouched text and none blocking; the human reviewers decide the scope question.

## C01 — Untouched text: README, 2.11: the pinned Tau Ceti proves (a)–(c), and the item does not name the declarations

Someone reading the record cannot tell that 2.11 is already done in the library. At the pin, `TauCeti/NumberTheory/ThetaLift/UpOperator.lean` declares the data, `TauCeti.ThetaLift.upOperator`, `TauCeti.ThetaLift.LiftLaw` and `TauCeti.ThetaLift.IsRamified`. It proves (a) as `TauCeti.ThetaLift.LiftLaw.mirrorDatum_eq_upOperator_directDatum` and `TauCeti.ThetaLift.LiftLaw.upOperator_directDatum`, (b) as `TauCeti.ThetaLift.LiftLaw.gluedLift_apply_eq_smul`, and (c) as `TauCeti.ThetaLift.gluedChain_eq_smul_directChain`. Each is stated for an arbitrary function `ψ : (P → 𝔽) → k`, so each covers the corrected `ψ_N`.

A line `*In Tau Ceti:*` after the statement of 2.11, naming these declarations, would record this. One caution: that file's module docstring still describes the character of the application with the standard additive character. The new line should name the declarations only and not repeat that description.

## N01 — Untouched text: README, introduction to Layer 4: the list of comparisons it rests on omits three that 4.1 (b) uses

The introduction (lines 1814–1826) names AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.4, 10.7, 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. But 4.1 (b) also uses WeilRepresentationsOnBanachSpacesOfData §10.6 and MetaplecticAutomorphicForms §§5.1, 5.6 (lines 1850–1856). The list could add these three.

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025) is listed for 3.13 and is also cited in 4.1 (line 1950). Li (1990) is listed for 2.3 and 2.17 and is also cited in the Conventions (line 219), 2.4 (line 690) and 2.15 (line 1066).

## N03 — Untouched text: README, 2.19, *In standard terms* (lines 1224–1229): two identifications are left to the reader

GanGrossPrasadUnitaryGroups §1.2 builds `H = N ⋊ U(W)` with the embedding `(u, g) ↦ (u·i(g), g)` into `U(V) × U(W)`. So `R_0` is the image of `H` under the first projection. Also, "`r = ϱ`" uses that section's `r` (the length of the isotropic flag), not the rank `r` of the Conventions. Writing "the image in `U(Y_0)` of the Bessel subgroup `H`" and "with `r = ϱ` there" would make both points explicit.

## Previous findings

The previous review of this folder (of another pull request, at `0773b4c`) had no finding and no small correction. It had three format notes:

- N01: not repaired. The introduction to Layer 4 is untouched by this change; the note is repeated above as N01.
- N02: not repaired. The References are untouched; repeated above as N02.
- N03: not repaired. The paragraph of 2.19 is untouched; repeated above as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.11: `ψ_N(c) := ψ₀(−c/N)`, `ψ₀(z) = ψ(ȷαᾱz)` (changed) | `N ≡ 1 mod 5040`, `w ∈ P`, `t = ȷαᾱ` with `t_w ≡ 2`, `c = e_w` | new: `exp(−4πi/N)`; old `ψ(−c/N)`: `exp(−2πi/N)`; these differ for every `N ≥ 5041` | substantive; matches source `psiN := selfDualAddChar (−residueOverN y)` | none |
| 2.11: "well defined and additive on residues because `ψ₀` is trivial on `Ô`" (changed) | `c_w ↦ c_w + N`; `c = 0`; sums `c + c′` | argument moves by `−t_w ∈ ℤ_N`, so the value is unchanged; `ψ_N(0) = 1`; additive because `ψ₀` is a character | holds | none |
| `ψ₀` trivial on `Ô` | `v ∤ N`: `t_vÔ_v = 𝔇_v⁻¹`; `w ∈ P`: `t_w ∈ ℤ_N^×` | `ψ_v` is trivial on `𝔇_v⁻¹`, and `ψ_w` is trivial on `ℤ_N`; pinned `TauCeti.WeilData.selfDualAddChar_eq_one_of_mem` | holds | none |
| Table of symbols, row `ψ_N` (changed) | 2.11 line 909; supplier §3.1 | same formula in all three: `ψ₀(−c/N)`, `ψ₀(z) = ψ(ȷαᾱz)` = `ψ_f(ȷαᾱz)` | agrees | none |
| 2.11 (a)–(c) after the change | pinned `LiftLaw.upOperator_directDatum`, `LiftLaw.gluedLift_apply_eq_smul`, `gluedChain_eq_smul_directChain` | each takes `ψ : (P → 𝔽) → k` arbitrary; factors `γ`, `#prim·γ′γ`, `∏ d_i#prim_i∏γ_l` as in 2.11 | hold for either character | none |
| 2.13 (affected): the gluing is the glued datum with no constant | `β_f(x, y) = ψ₀(½y*x)` (supplier §3.2; `finiteDatum_apply`); translate by `P_y` at `P`, by `R_y` at `P̄` | commutator `β_f(x,y)/β_f(y,x) = ψ₀(y*x)` (by `ψ₀(z̄) = ψ₀(−z)`); scalar of `ϱ_f(P_y)` is `ψ(0) = 1` | now true; source docstring states `ψ_N c = ψ₀(−c/N)` | none |
| Pull request: "nothing forces `u = 1`" | `α ↦ αβ`, `β` a unit idele with `β_w = 2`, `β_{w̄} = 1` | `ββ̄` at `w` is `2`; every `ord_w(ȷαᾱ)` is unchanged, so still Weil data (§3.1) | confirmed | none |
| Pull request: integrality and size are unaffected | values of `ψ_N` | `t_w c_w ∈ ℤ_N`, so both characters take values in `μ_N` | holds | none |
| Record: 51 units `editorial` | README search for 2.11, 2.13, `Up`, mirror, `char_y`, `lastCol`, direct datum, lift law | 0 uses outside 2.11–2.13, beyond table rows and the consumers list | kind correct | none |
| Headline 3.20 | sections citing 2.11 or 2.13 | only 2.13 cites 2.11; no section cites 2.13; Layer 3 uses neither | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.11 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes | defines `ψ₀(z) = ψ_f(ȷαᾱz)` for Weil data; cited in the body, and the Needs line's Conventions carry §3.1 |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes | `ψ₀` and the adelic Heisenberg datum, which gives `ψ₀(½y*x)` in finite coordinates (stated in §3.2) |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §6.2 | yes | yes | (d): character modulo `𝔪`, `ψ_𝔪(x mod 𝔪) = ψ₀(t⁻¹x)`, built from `ψ₀` |

- Source locators checked: [ShortProof] at commit `72fead10`: `src/New/UpperBound/Objects/LiftLawsModuloN.lean` (`psiN`, `residueOverN`, `charDatum`, `mirrorDatum`, `gluedDatum`, `upOperator`, `ramified`, `LiftLaw.upOperator_direct`, `LiftLaw.glued_eq_direct_direct_upOperator`, `compUpTo_gluedLift_eq_smul`); `Columns.lean` (two docstrings); `Lib/Weil/Construction/FiniteMultiplier.lean` (`selfDualAddChar`, `finHeisenberg`).
- Library declarations opened at the pin: `TauCeti.WeilData.selfDualAddChar`, `selfDualAddChar_apply`, `selfDualAddChar_eq_one_of_mem` (Weil/Data.lean); `TauCeti.WeilData.finiteDatum`, `finiteDatum_apply` (FiniteVacuum.lean); five declarations of `TauCeti.ThetaLift` (NumberTheory/ThetaLift/UpOperator.lean).
- Cross-roadmap citations resolved: WeilRepresentationsOnBanachSpacesOfData §§3.1, 3.2, 6.1, 6.2 (d); CompositeThetaLiftsAndShortForms §§4.4 (c), 4.6, which cite 2.11 for `Up` and restate no level character.
- Fingerprints: 53 transitions; 2.11 and 2.13 `strengthened` (definition changed; conclusion of 2.13 changed); 51 `editorial` (table row only), confirmed by reading.
- Dependency check: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against 17c6c1f0dce6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no message. The file declares nothing (the namespace only), so the one-tactic probe and the `#check` comparison do not apply. Automatic checks: all passed.
- README at the merge base against the head: no layer, section or heading removed, retitled or added. Files changed outside the folder: none (the record file aside). `core = true` in `TauCetiRoadmap/ShortGRH/metadata.toml`.
- Filed text: none found.

Downstream use: 3.20, the chain identity, has unchanged clauses. Data → OneSidedPrimeSumBoundsAndAdmissibleData §3.2; `𝒫_{g,t}` → 2.19; `Θ_ϑ` → 2.15; chain datum and `comp_ϑ` → 2.12; ramified source forms → 2.8. None rests on 2.11 or 2.13.
Downstream use: CompositeThetaLiftsAndShortForms §4.4 (c)–(d), 2 clauses. `Up` → 2.11 (corrected, by citation); lift laws → 2.11 (a)–(c), pinned `TauCeti.ThetaLift.LiftLaw.upOperator_directDatum`.

Overlap check: read WeilRepresentationsOnBanachSpacesOfData (§§3.1, 3.2, 6.1, 6.2), CompositeThetaLiftsAndShortForms (§§4.4, 4.6), DeterminantsOfThetaLiftChains, NormsOfThetaLiftsAndExchangeIdentities and DivisibilityOfThetaDerivatives (none defines a level character). Nothing shared: the character modulo `𝔪` of WeilRepresentationsOnBanachSpacesOfData §6.2 (d) is built from `ψ₀` as 2.11 now is, and `ψ_N` stays 2.11's notation. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 2 passages (the defining sentence of 2.11 and the table row) were compared with 1 source ([ShortProof]: the `psiN` docstring and the `Columns.lean` docstrings); nothing is shared beyond the formula. Largest share of the README's locators: [ShortProof]. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 relates it to the seesaw identity (MetaplecticAutomorphicForms §6.15), to Gan–Gross–Prasad Bessel periods, to Wang (2025) Theorem 4.5 and to Li (1990). This line rests on the README and [ShortProof]'s README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: headline 3.20 rests only on [ShortProof], the Lean repository lsernau/grh-lean (proof credited to Levent Alpöge, 2026), which is not refereed. A web search found preprints and announcements but no journal publication. Maintainers' decision 1 names other repositories (openai/math, AndrewVSutherland/alpoge-anon-claude), so it does not cover this one. Field: number theory. Personal mathematics: no cited author or owner matches the pull request's author. The change itself is a correction that adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- Of the seeded targets, only 2.11 lies in changed text. The other fourteen (1.1, 1.7, 2.3, 2.5, 2.10, 2.12, 2.19, 3.7, 3.8, 3.11, 3.13, 3.16, 3.19, 4.2) lie in text the change neither touches nor affects, so they were not read against the source this round.
- [ShortProof]'s Lean files are not in the sources cache. `LiftLawsModuloN.lean`, `Columns.lean` and `FiniteMultiplier.lean` were read at the repository at the pinned commit through a fetch tool that returns excerpts, not every line.

## Source issues

- none

## For the human reviewers

- Scope: the only source of headline 3.20 is [ShortProof], an unrefereed Lean repository (lsernau/grh-lean, Apache 2.0) that credits the proof to Levent Alpöge. No journal publication was found, and no maintainers' decision names this repository.
- Consumers: CompositeThetaLiftsAndShortForms §§4.4 (c)–(d) and 4.6 use `Up` by citing 2.11. They now refer to the corrected operator with no change to their own text, so their fingerprints do not move.
- Naming: the title and folder keep "the seesaw identity" (README line 1, `Suggested.lean` docstring), while 4.1 says that 3.20 is not the literature's seesaw identity.
