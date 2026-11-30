# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3298 at 1baa1ad)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 78 lines changed since `7660caf`. Accepted with no finding, no small correction and no format note. The three small corrections of the previous review are repaired: 2.2 now names the supplier the Conventions name for the comparison of class sums with Petersson products, and the description states the supplier this roadmap gains and no longer says that every comparison rests on a general roadmap. The one mathematical change, the hypothesis of 8.1 (d) (the complex span of `ℋ`, not `ℋ`, is stable under adjoints), was recomputed with its proof route and its example and is correct. For the humans there remain the standing facts about the unpublished formal proof the roadmap follows.

## Previous findings

The previous review, of `7660caf`, had no finding (no R01); its three small corrections are accounted for here.

- C01 — repaired: the *Needs:* line of 2.2 (line 435) now cites AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (c), "which DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a gives for the trivial character"; it agrees with the Conventions (line 111) and with §6.4 at this head.
- C02 — repaired: the description now reads "where the comparison uses a standard object that the family's own roadmaps do not define, the route rests on the general roadmaps that own that object", which 8.2 does not contradict.
- C03 — repaired: the description now has the line "NormsOfThetaLiftsAndExchangeIdentities gains one supplier, on main: PadicFamilies (§1.7), on the *Needs:* line of its 8.1 and in its 1.4", with the sections named and not used.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 8.1 (d), statement with the new hypothesis | `ℋ = 𝔬_ι[T]`, `T` the swap on `𝔬_ι²`, `aug(T) = 1`, `ℓ = 2` | `T` self-adjoint, span stable; `𝔭 = (T−1)`, `Ann 𝔭 = (1+T)`; `M[𝔭] = 𝔬(1,1)`, `M[Ann 𝔭] = 𝔬(1,−1)`; `Cong = 𝔬/2𝔬`, both sides | holds |
| 8.1 (d), the old hypothesis against the new | `ℋ = 𝔬_ι·1` on `𝔬_ι`, `aug = id` | span `ℂ·1` stable; `ℋ` not (below). `Z = 𝒜`, `𝔭 = 0`, `Ann 𝔭 = ℋ`: `M[𝔭] = M`, `M[Ann 𝔭] = 0 = M ∩ Z^⊥`, `Cong = 0` both sides | new hypothesis holds here; old one never did |
| 8.1 (d), the hypothesis is needed | `ℋ = 𝔬_ι[N]`, `N = e₁₂` on `𝔬_ι²`, `aug(N) = 0` | span not stable (`N* = e₂₁`); `Z = ℂe₁`, `Ann 𝔭 = (N)`, `M[Ann 𝔭] = 𝔬e₁`, but `M ∩ Z^⊥ = 𝔬e₂` | conclusion fails without it; statement excludes it |
| 8.1, example after (d) | `ℓ = 5`, `a = (2+i)/(2−i)` | `ι(2+i)·ι(2−i) = 5`, sum `4` a unit: valuations `1, 0`; `|ι(a)| = 5⁻¹`, `|a| = 1` so `conj a = a⁻¹`, `|ι(a⁻¹)| = 5 > 1` | holds |
| 8.1, example: `𝒜(O)_ι ≠ 0` when `aug` exists | `𝒜(O) = 0` | `End = 0`, `ℋ = 0`, no unital map `0 → 𝔬_ι` | holds |
| 8.1 (d), route: the span is `ℂ ⊗ ℋ`, `aug` occurs | `ℋ ⊆ End_𝔬(𝒜_ι)`, `𝒜_ι` free with `ℂ ⊗ 𝒜_ι = 𝒜` | `ℂ = Frac 𝔬_ι` flat: `ℂ ⊗ ℋ ↪ ℂ ⊗ End_𝔬(𝒜_ι) = End_ℂ(𝒜)`; span `≅ ∏_χ ℂ`, every character a factor, so `Z_aug ≠ 0` | holds |
| 8.1 (d), route: `c·pr_Z ∈ Ann 𝔭` | swap instance | `pr_Z = (1+T)/2`, `c = 2`, `(1+T)(T−1) = T² − 1 = 0` | holds |
| 2.2, *Needs:* line | AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (c) at this head | `S_{Γ_f,K} = d·[K₀:K]·⟨φ♮, φ′♮⟩` for one unitary character of finite order; README: `[K°:J]·dim ρ`; §6.4 says §7.5a gives the trivial character | same statement |
| 1.4, *In standard terms*; Layer 8 introduction | 8.1 (d) | both now say "whose complex span is stable under adjoints", as (d) | consistent |

The rows for the statements the change does not touch stand as in the previous review, of `7660caf`.

- Source locators: none falls in the changed passages; the seeded sample's sections are unchanged and cite only [ShortProof], which could not be read (below).
- Cross-roadmap citations resolved (4): AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (c) (line 1276 of its README at this head); DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a (heading on `main`); PadicFamilies §§1.7, 1.8 (headings on `main`, `Ψ_λ(M) = M/(M[𝔭_λ] + M[I_λ])`).
- Record: the change removes no heading and no layer; the other 20 changed lines are code spans rejoined across line breaks (Conventions, 4.6) and reflowed prose.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Nothing changes outside the pull request's roadmap folders; the family's index files are unchanged against `main`.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no output. The file declares nothing and is unchanged, so the `#check` pass and the one-tactic probe were empty; the headline 7.5 (d) remains named in the docstring as not statable.
- Automatic checks: all passed.
- The pull request's description was read in full against this head: the line on this roadmap's suppliers matches the *Needs:* lines of 8.1 and 8.2 and the supplier contracts.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open revision), DeterminantsOfThetaLiftChains, ShortGRH, ThetaLiftChainsAndTheSeesawIdentity (main). Two objects are shared, as in the previous review. The squared norm of a lift from `U(1)` as a Hecke L-value: owned here (2.3); ThetaLiftsForDefiniteUnitaryGroups §§3.2, 5.2 own the general-rank formula and are named, not used. The congruence module of an augmentation: owned by PadicFamilies §1.7; 8.1 owns only its reading for a subspace over `𝔬_ι` and cites §1.7. Nothing else shared; the change adds no object.

Source independence: changed passages only. 5 passages compared (the *Needs:* line of 2.2, the paragraph of 1.4, the Layer 8 introduction, 8.1 (d) with its route, the example after it) with the roadmap sections they paraphrase (AdelicUnitaryGroupsAndAlgebraicModularForms §6.4, PadicFamilies §1.7), none shared; no readable source is cited in them; largest share [ShortProof], 48 of about 110 locators, its text not readable here; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 8 places the route's objects in the standard theory: 2.3 as a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992), 8.1 through congruence modules (Hida 1981; Iyengar–Khare–Manning, via PadicFamilies §1.7), 8.2 beside Shimura–Katz algebraicity (Katz 1978). Rests on the README and Rallis 1984, read.

## Not verifiable

- [ShortProof] (the repository named in the References, at its pinned commit): the pointer on the changed *Needs:* line of 2.2 (the comparison of the class-set inner product with the Petersson product in its normalisation) and every pointer line of the seeded sample. The sources service finds no legal class for its host.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (References of the README), accounts for 48 of about 110 source citations and every pointer line.
- Not tested: [ShortProof], the source with the largest share, could not be read through the sources service (its host is in no licence class); wording and arrangement were not compared with it.
