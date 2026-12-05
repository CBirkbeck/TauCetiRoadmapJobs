# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `c5393aa`. It checked the new *In standard terms* reading of the Poincaré map in 2.19 as a Gan–Gross–Prasad Bessel period, the new origin sentence and supplier of 3.18, the new remark under 3.20, and the rewritten 4.1 (b) and (c) with their *Needs*. Each new supplier section was resolved, and the Bessel character and the last pair of the chain were recomputed. Accepted, with no finding: the identification `ψ_U(u) = ψ(c_Y ȷ·b(u))` and the last-pair statements hold, and every cited section says what the text uses. There is one small correction (the description says nothing about this folder's change) and three format notes, none blocking. The human reviewers decide on the title's "seesaw identity" and on the scope of the main source.

## C01 — The description does not mention this roadmap's change

A reader of the description cannot tell that this folder changed, or how. The description names most of the family's roadmaps (in its tables, its list of derivations written out in comparison layers, and its paragraphs on NormsOfThetaLifts and Crystalline), but not ThetaLiftChainsAndTheSeesawIdentity. The diff for this folder:

- gives 2.19 an *In standard terms* reading through GanGrossPrasadUnitaryGroups §§1.2, 4.1;
- adds WeilRepresentationsOnBanachSpacesOfData §7.3 to the *Needs* of 3.18;
- adds a remark under 3.20 on SeesawForThetaChains §§6.2a–6.2d;
- retitles 4.1 (b) from "The degenerate seesaw" to "Adjointness" and derives it as an instance of MetaplecticAutomorphicForms §6.15 through Schwartz–Bruhat functions (new supplier sections §5.1 and §5.6);
- adds the last pair to 4.1 (c).

The smallest repair is to add "ThetaLiftChainsAndTheSeesawIdentity 4.1 (b), (c)" to the list that begins "In the other roadmaps the heavier derivations are written out, in the comparison layers". Add as well one sentence for 2.19 (the Poincaré map read as a Bessel period of GanGrossPrasadUnitaryGroups §4.1, with no new dependency) and for the retitling of 4.1 (b).

## N01 — The introduction to Layer 4 (lines 1817–1824) does not list what Layer 4 now rests on

The introduction says the layer rests on AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.4, 10.7, 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. But 4.1 (b) now also needs WeilRepresentationsOnBanachSpacesOfData §10.6 and MetaplecticAutomorphicForms §§5.1, 5.6. And §8.5, §§10.2, 10.9 and the HolomorphicDiscreteSeries sections are still cited by no *Needs* line of 4.1–4.3. The list could name what 4.1–4.3 need, or begin "The Conventions and the paragraphs *In standard terms* rest on …". This was N01 of the previous review, now partly out of date.

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 but is also cited in 4.1 (c) (line 1948). Li (1990) is listed for 2.3 and 2.17 but is also cited in the Conventions (line 219), in 2.4 (line 690) and in 2.15 (line 1064).

## N03 — In the new paragraph of 2.19 (lines 1225–1228), two identifications are left for the reader

GanGrossPrasadUnitaryGroups §1.2 embeds `H = N ⋊ U(W)` in `U(V) × U(W)` by `(u, g) ↦ (u·i(g), g)`, so `R_0` is the image of `H` under the first projection. The text says "`R_0` is the Bessel subgroup `H`", and needs that projection to match `[H]` with `[R_0]` in the period. Also, "`r = ϱ`" is that section's `r` (the number of hyperbolic planes), not this roadmap's odd rank `r`. "`R_0` is the image in `U(Y_0)` of the Bessel subgroup `H`" and "with `r = ϱ` there" would say both.

## Previous findings

The previous review (of an earlier pull request, at `59c91a9`) had no finding, one small correction and two format notes.

- C01 (the family index said the chain is applied to "the Poincaré series" of a ramified source form): repaired. That sentence is in neither the family index at this head nor on `main`. The entry now reads "the main objects of the argument, source forms, target forms and chains of theta lifts; and the chain identity".
- N01 (Layer 4 introduction): partly repaired. 4.1 now needs §§10.4, 10.7, which the introduction lists. The rest stands, written again above as N01.
- N02 (References): not repaired; untouched text, written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.19 standard terms: `R_0` = GGP `H` for the flag `v_j = e_{j−1}`, `L = ⟨z⟩` | general `ϱ`; `ϱ = 0` (`m = 2`) | `g ∈ R_0` fixes `e_0…e_ϱ` modulo higher grade, so it stabilises the flag, acts trivially on the pieces and fixes `z` modulo `X_ϱ`: `N ⋊ U(X_0)`. `ϱ = 0`: `R_0 = U(X_0)`, `N = 1` | agrees | N03 (wording) |
| 2.19: `ψ_U(u) = ψ(c_Y ȷ·b(u))` | `ϱ = 1`: `ue_1 = e_1 + xe_0`, `ue_2 = e_2 + ye_1 + we_0` | unitarity gives `y = x̄/N`; `tr(𝔢u) = c(x − N·x̄/N) = c(x − x̄)`; `b(u) = x`; `Tr(½ȷc(x − x̄)) = Tr(ȷcx)` as `ȷ̄ = −ȷ`, `c̄ = c` | agrees | none |
| same, general `ϱ` | superdiagonal `β_b = u_{b−1,b}`, `β = Σ_{b≤ϱ} β_b = b(u)` | `u_{ϱ,ϱ+1} = β̄_ϱ/N`, `u_{b−1,b} = −β̄_{2ϱ+1−b}` (`b ≥ ϱ+2`); `tr(𝔢u)/c = β − β̄` | agrees | none |
| 2.19: `⟨y, 𝒫φ⟩` = GGP §4.1 period, character `x ↦ ψ(−c_Y ȷ x)` | `P(f) = ∫ f(h)ν(h)⁻¹`, `f(h, a) = conj y(hg)·t(φ)(a)` | `ν⁻¹(u) = ψ(c_Y ȷ b(u)) = ψ_U(u)`; integrand `= 𝒲_φ(u·inc a)·conj y(u·inc(a)·g)`, the integrand of 2.19 | agrees up to Haar measure | none |
| 3.18 origin: (a) is §7.3 (c) with 2.15 (b) | `e = l_Y(j)`, `ε′ = conj l_Y(j+1)` | §7.3 (c): `∫_{[T]} z·L_φy = ∫_{[S]} y·L^t_φz`. [ShortProof] `integral_mul_liftY` uses `isArrow_datumY`, `IsArrow.integral_mul_formLift_swap`; level from `twistedPairWeil_datumY_of_mem_levelY` | agrees | none |
| 3.20 remark: §§6.2a–6.2d give Schwartz functions per outer variable; Composite for chain data | SeesawForThetaChains on `main`; Composite at head | 6.2b: `♭_BF(ω(1,h)Ψ)` for `(V_A ⊥ ⟨ζ⟩, W₀)`, integrated over `R_J(𝔸)\U(W)(𝔸)`. 4.9 (d): every chain datum; 5.4 (c): chain datum | agrees | none |
| 4.1 route (b): `θ(ω(g,h)Φ_j^ϑ) = 𝔠·θ(g,h;φ_j)`, `|𝔠| = 1`, splitting characters | `rank Y_j = r + jt ≥ 1`; level places pairwise non-conjugate (2.6) | §10.6 (b): `|𝔠_𝒳| = 1`. §10.7 (b): `χ = a_{|n|}`. §6.1: `a_k(x) = a(x/x̄)υ(x)^{−k}`. §10.4 (b) covers data modulo `𝔪` | agrees | none |
| 4.1 route (b): absolute convergence on `[U(Y_j)] × [U(Y_{j+1})]` | §6.4 (d), `U = Y_{j+1}`, `c = id`, `w = 1` | `ht(c(z)) ≤ 1·ht(z)`; `f`, `z` rapidly decreasing by 2.15 (a) | agrees | none |
| 4.1 route (b): §5.6 lift uses the conjugate | MetaplecticAutomorphicForms §5.6 | `θ_φ(f)(g) = ∫ θ(g,h;φ)·conj f(h) dh`, so `∫∫ θ·f·z` are pairings of lifts of `conj f`, `conj z` | agrees | none |
| 4.1 (b): degenerate seesaw pair | `G₁ = H₂ = U(Y_j)`, `G₂ = H₁ = U(Y_{j+1})` | `G₂ ⊂ H₁`, `G₁ ⊂ H₂` with equality; one representation, so compatible; both sides `[K°:J]·∫∫ θ·f·z` | agrees | none |
| 4.1 (c): last pair, `m = 4` | `Y_2 → Y_3 → Y_4` | strings `1, 0, 0`; grade of `z` `= s−1−2i = 0`; `Y_3` has `⌊1/2⌋ = 0` negative signs; `R(Y_2) = Stab(z) = U(X_2)`; `sh(z) = 0` | agrees | none |
| 4.1 (c): last pair, `m = 2` | `Y_0 → Y_1 → Y_2` | the only pair; strings `1, 0, 0`; `R_0 = U(X_0)`, `ψ_U = 1` | agrees | none |
| 4.1 route (c): constant term is the theta value | §8.7 (b), all grades `0` | no entry with `d(b) − grade(a) > 0`, so truncation is `0`, `CT = θ(ϱ(0)f) = θ(f)` | agrees | none |
| 4.1 (c): carried to `X_{m−2}⁻ ⊕ X_m` by `i` | `⟨z,z⟩ = N = pp̄` in `Y_{m−2}⁻` | `⟨z/p, z/p⟩ = N/(pp̄) = 1`; `Y_{m−2}⁻ ⊕ Y_m ≅ X_{m−2}⁻ ⊕ (Y_m ⊥ ⟨z/p⟩) = X_{m−2}⁻ ⊕ X_m` | agrees | none |
| Headline 3.20, size `M^{3fmn_m²}` | `m = 2`, `m = 4` | `m = 2`: `B⁴·B² = M^{6fn²} = M^{3·f·2·n²}`. `m = 4`: `B⁸·B⁴ = M^{12fn²}` | agrees | none |
| Description against this folder | diff `c5393aa..8ccf5b3` | 2.19, 3.18, 3.20, 4.1 changed; the description names none | omission | C01 |

- Folder: 102 lines changed since `c5393aa` (73 insertions, 29 deletions), README only. Headings and layers: none removed, retitled or added. Lean: no declaration added or removed.
- Source locators checked in [ShortProof]: 36 pointer declarations of 2.1, 3.14, 3.17, 3.18, 3.19 and 3.20, found in 6 cached files. Read in full: `integral_mul_liftY`, `transposedLiftY_apply`, `hasLevel_transposedLiftY` (`New/UpperBound/Seesaw/SeesawIdentity.lean`, ShortProof lines 184–261), the generic character `unipotentChar` (`Lib/Weil/Periods/Equivariant.lean` line 224) and `shift` (`Lib/Weil/Periods/Grading.lean` line 378).
- Cross-roadmap citations resolved: 20 sections that the changed text newly cites or uses.
  - GanGrossPrasadUnitaryGroups §§1.2, 4.1 (on `main`).
  - WeilRepresentationsOnBanachSpacesOfData §§6.1, 6.4 (d), 6.15 (a), (c), 7.3 (c), 8.7 (b), 10.4 (b), 10.6 (b), 10.7 (b), (e) (at head).
  - MetaplecticAutomorphicForms §§5.1, 5.6, 6.15 (on `main`).
  - SeesawForThetaChains §§6.2a–6.2d, 6.3 (a) (on `main`).
  - CompositeThetaLiftsAndShortForms §4.9 (d), §5.4 (b), (c) (at head).
  - No other roadmap cites the old title of 4.1 (b).
- Library declarations opened: none. `Suggested.lean` declares nothing and is unchanged, so there was no one-tactic probe and no `#check` comparison.
- Files changed outside the folder: only the family's own folders and the family index under `TauCetiRoadmap/ShortGRH/`; nothing outside the family.
- Dependency check: `depcheck: 50 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no message.
- Downstream use: not run (review of the change). The change adds no target and alters no stated result.

Overlap check: read SeesawForThetaChains, RowTowerAndRallisIdentities, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, ThetaChainsOnDefiniteUnitaryGroups (their scope on `main`), WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains and CompositeThetaLiftsAndShortForms. The change adds no owned object. The objects it now names have one owner each, which it cites:
- Bessel subgroups and Bessel periods: GanGrossPrasadUnitaryGroups (as RowTowerAndRallisIdentities also says).
- The theta kernel, global theta lift and seesaw identity: MetaplecticAutomorphicForms §§5.1, 5.6, 6.15.
- The transfer of Bessel and Fourier–Jacobi periods: SeesawForThetaChains §§6.2a–6.2d.

Ownership against the open revision of SeesawForThetaChains and its family was not checked at its head (no checkout was provided). The overlap report lists no id of theirs that this README cites and that they drop.

Source independence: changed passages only. 2 passages compared with 1 source ([ShortProof]): the 3.18 origin sentence against the docstrings of `integral_mul_liftY` and `hasLevel_transposedLiftY` (`SeesawIdentity.lean`, ShortProof lines 201–204, 252–254), and the 3.20 remark against the module docstring's paragraph on the literature (ShortProof lines 39–47). No run of more than three words is shared. The 2.19 paragraph and 4.1 (b), (c) are derivations from supplier roadmaps and follow no source text. Largest share of the README's locators: [ShortProof]. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 relates it to Kudla's seesaw identity (MetaplecticAutomorphicForms §6.15), Gan–Gross–Prasad Bessel periods (2.19), Wang (2025) Theorem 4.5, Li (1990) and Godement (1958). This rests on the README's summary and References and on [ShortProof]'s README.

## Not verifiable

- The pointer of 2.19 (`New/UpperBound/Objects/PoincareMap.lean`) was not reread. The file is not in the sources cache, and the sources service does not fetch a `.lean` file. The file exists (ShortProof `CONTENTS.md`, line 104), and `poincareAt` and `integral_mul_poincareAt` are used in `SeesawIdentity.lean` (ShortProof lines 362–398).
- The seeded targets 1.1, 1.5, 1.6, 1.7, 2.3, 2.5, 2.8, 2.14, 3.4, 3.9 and 4.2 are in untouched text that the change does not affect, and were not reread.

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4). The text calls 3.20 the chain identity and says it is not the literature's seesaw identity (lines 43–57, 1795–1798). The new 4.1 (b) reads only 3.18 (a) as an instance of that identity.
- Scope: the main source [ShortProof] is an unpublished Lean repository (Apache 2.0), which credits the proof to Levent Alpöge. No refereed source states 3.20.
- Not tested: the wording of the 2.19 pointer file `PoincareMap.lean` could not be read through the sources service (the file type is refused).
