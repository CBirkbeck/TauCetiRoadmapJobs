# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** Accepted, with no finding. Since `803f4cc` the folder changed in two parentheticals, on the *Needs* lines of 4.1 and 4.2, which now call AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 by its subject at this head (quotient measures); both agree with that section as it now stands, and every other section of that roadmap this README cites still states what is cited. Three format notes remain from the previous review, none blocking; the human reviewers decide on the title's "seesaw identity" and on the scope of the main source.

## N01 — The introduction to Layer 4 does not list what Layer 4 now rests on

The introduction (lines 1817–1824) names AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.4, 10.7, 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. 4.1 (b) also uses WeilRepresentationsOnBanachSpacesOfData §10.6 and MetaplecticAutomorphicForms §§5.1, 5.6. The list could add these three.

## N02 — README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 and is also cited in 4.1 (c) (line 1948). Li (1990) is listed for 2.3 and 2.17 and is also cited in the Conventions (line 219), 2.4 (line 690) and 2.15 (line 1064).

## N03 — In the *In standard terms* paragraph of 2.19 (lines 1225–1228), two identifications are left to the reader

GanGrossPrasadUnitaryGroups §1.2 embeds `H = N ⋊ U(W)` in `U(V) × U(W)` by `(u, g) ↦ (u·i(g), g)`, so `R_0` is the image of `H` under the first projection, and "`r = ϱ`" is that section's `r` (the number of hyperbolic planes), not this roadmap's rank `r` of the Conventions. "`R_0` is the image in `U(Y_0)` of the Bessel subgroup `H`" and "with `r = ϱ` there" would say both.

## Previous findings

The previous review (at `803f4cc`) had no finding, no small correction and three format notes.

- N01 — not repaired: the introduction to Layer 4 is unchanged; written again above as N01.
- N02 — not repaired: the References are unchanged; written again above as N02.
- N03 — not repaired: the paragraph of 2.19 is unchanged; written again above as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| *Needs* of 4.1: AdelicUnitaryGroupsAndAlgebraicModularForms "§1.1 (quotient measures; compact quotients have finite volume)" | supplier §1.1 at this head; `ℤ ⊂ ℝ`; `{0} ⊂ ℝ` | heading "1.1 Quotient measures, and integration over quotients by cutoffs"; (d) ends "if `Γ\G` is compact then `vol(Γ\G) < ∞`"; `vol(ℤ\ℝ) = 1`; `vol({0}\ℝ) = ∞`, not compact | agrees | none |
| *Needs* of 4.2: "§1.1 (quotient measures, cutoffs and moving the quotient)" | supplier §1.1 (e), (g); `R = G = ℝ`, `Λ = ℤ`, `F(s, x) = f(x − s)`, `f ∈ L¹` | (e) is titled "Moving the quotient"; both sides of its identity are `∫_ℝ f` (`∫_0^1 ∫_ℝ f(x − s) ds dx` and `∫_0^1 ∫_ℝ f(x − s) dx ds`) | agrees | none |
| 4.2 (b), `∫_{[U(Y_0)]} Poin(𝔣_φ)·conj y = ∫_{R_0(F)\G} 𝔣_φ·conj y`, read on the supplier's quotient measures | discrete case of §1.1; §1.3 (3) with `Y = Γ_{Y_0}/R_0(F)` | `R_0(F) ⊂ Γ_{Y_0}` is discrete (§3.2 (a)), so the quotient measure of `R_0(F)\G` is defined without unimodularity of a pair; §1.3 (3) gives `∫_{Γ\G} ∑_{z∈Γy} k_z = ∫_{Γ_y\G} k_y`, stabiliser `R_0(F)` | agrees | none |
| 4.2, use of §1.1 (e) for `(s, x) ↦ 𝒲_φ(s)·𝔟(s^{−1}x)·conj y(x)` | hypotheses of the second sentence of (e) | `R = R_0(𝔸) → G` continuous injective, `Λ = R_0(F)` a subgroup of `R` discrete in `G`: all four hypotheses present; invariance under diagonal `Λ`: `𝒲_φ(γs)𝔟((γs)^{−1}γx)·conj y(γx)` equals the value at `(s, x)` | agrees | none |

The rows for the roadmap's statements stand as in the previous review, of `803f4cc`: no statement changed.

- Folder: 4 lines changed since `803f4cc` (2 insertions, 2 deletions), README only; 104 lines against `main` (74 insertions, 30 deletions); no heading, layer or Lean declaration removed, retitled or added.
- Cross-roadmap citations resolved again at this head: 20 of AdelicUnitaryGroupsAndAlgebraicModularForms (§1.1 (d), (e), §1.3 (3), §3.2 (a), §3.9, §4.2, §4.3 (c), §4.4 (b), (d), §5.1, §5.2, §5.4 (b), (d), §6.6, §8.5 (a), (b), (d), §8.6 (b)), each present with the cited content; 5 of IntegralRepresentationsOfGeneralLinearGroups (§§1.1, 2.1, 2.4, 3.2, 3.4; §1.1 and §2.1 retitled, still the polynomial model of Weyl modules and the Gram matrix).
- Suppliers changed since `803f4cc` that this README cites: AdelicUnitaryGroupsAndAlgebraicModularForms (§1.1 retitled, §8.4 retitled and not cited here), IntegralRepresentationsOfGeneralLinearGroups, OneSidedPrimeSumBoundsAndAdmissibleData (§1.1, §7.3 retitled, neither cited here), DivisibilityOfThetaDerivatives (no heading changed), WeilRepresentationsOnBanachSpacesOfData and HolomorphicDiscreteSeriesOfUnitaryGroups (wording on §1.1 of the first only).
- The README has no other occurrence of "quotient integral": the two changed parentheticals were the only ones.
- Library declarations opened: none; `Suggested.lean` declares nothing, so no one-tactic probe and no `#check` comparison applied.
- Files changed outside the family: none.
- Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no message.

Overlap check: read WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms, SeesawForThetaChains (what changed since `803f4cc` in the first three; the fourth as cited); nothing shared is newly owned. Quotient measures and cutoffs: AdelicUnitaryGroupsAndAlgebraicModularForms §1.1, cited here and not restated. No open pull request changes this roadmap or drops an id it cites; ownership against the open revisions of SeesawForThetaChains and SiegelWeilAndRallisFormulasOnUnitaryGroups was not checked at their heads.

Source independence: changed passages only; the two changed parentheticals (five words) describe a section of another roadmap and cite no source, so 0 passages compared with 0 sources this round (earlier reviews compared 2 passages with 1 source, [ShortProof], none shared). Largest share of the README's locators: [ShortProof]. No layer added, removed or reordered, so the arrangement was not compared.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 relates it to the seesaw identity (MetaplecticAutomorphicForms §6.15), Gan–Gross–Prasad Bessel periods, Wang (2025) Theorem 4.5, Li (1990) and Godement (1958). Rests on the README's summary and References and [ShortProof]'s README.

## Not verifiable

- The seeded targets (1.5, 1.6, 2.2, 2.16, 2.17, 2.18, 3.2, 3.3, 3.5, 3.7, 3.10, 3.11, 3.12, 3.17, 4.3) lie in text unchanged since `803f4cc`; none falls in a changed passage, so they were not read against their source files this round.
- The description is cut in the quoted text, in the paragraph on SecondMomentsOfPoincareSeries; what follows, including the section it announces on the six further changes, was not read, so whether it mentions the renamed citations of §1.1 was not checked.
- The pointer file of 2.19, `New/UpperBound/Objects/PoincareMap.lean` of [ShortProof], and Wang (2025), Theorem 4.5, were not reread (the citations are untouched).

## Source issues

- none

## For the human reviewers

- Decision applied (quotient integration against the quotient measure from the outset): this folder only renames its two descriptions of AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 (*Needs* of 4.1 and 4.2); no statement here changed.
- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4), while the text calls 3.20 the chain identity and says it is not the literature's seesaw identity (4.1).
- Scope: the main source [ShortProof] is an unpublished Lean repository (Apache 2.0) that credits the proof to Levent Alpöge; no refereed source states 3.20.
- Not tested: the wording of the 2.19 pointer file `PoincareMap.lean` of [ShortProof] could not be compared (the file is not in the sources cache).
